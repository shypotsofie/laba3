/* =====================================================================
   Лабораторна робота №3
   Тригери, курсори, транзакції, резервне копіювання, користувачі,
   збережені процедури
   Варіант 11 — ІС «Ресторан»
   СУБД: MySQL 8.0. Виконується після lab1.sql (lab2.sql — за бажанням).
   Команди для терміналу (mysqldump, вхід під користувачами) — у файлі
   lab3_terminal.txt.
   ===================================================================== */

USE restaurant_variant11;


/* ---------------------------------------------------------------------
   1. ДОВІЛЬНА ПРОЦЕДУРА
   sp_open_order — відкриває нове замовлення для столика за його номером.
   Офіціант підставляється той, що закріплений за столиком.
   Повертає номер створеного замовлення через вихідний параметр.
   --------------------------------------------------------------------- */

DROP PROCEDURE IF EXISTS sp_open_order;

DELIMITER $$

CREATE PROCEDURE sp_open_order(
    IN  p_table_number INT,
    IN  p_event_name   VARCHAR(50),
    IN  p_order_date   DATE,
    OUT p_order_id     INT
)
BEGIN
    DECLARE v_table_id INT DEFAULT NULL;
    DECLARE v_waiter   INT DEFAULT NULL;
    DECLARE v_event_id INT DEFAULT NULL;

    SELECT table_id, waiter_id
      INTO v_table_id, v_waiter
      FROM dining_table
     WHERE table_number = p_table_number;

    SELECT event_type_id
      INTO v_event_id
      FROM event_type
     WHERE name = p_event_name;

    IF v_table_id IS NULL OR v_event_id IS NULL THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Невірний номер столика або тип події';
    END IF;

    INSERT INTO customer_order (table_id, waiter_id, event_type_id, order_date)
    VALUES (v_table_id, v_waiter, v_event_id, p_order_date);

    SET p_order_id = LAST_INSERT_ID();
END$$

DELIMITER ;


/* ---------------------------------------------------------------------
   2. ТРИГЕРИ (2 шт.)
   --------------------------------------------------------------------- */

-- Журнал змін цін на страви (для другого тригера)
CREATE TABLE IF NOT EXISTS dish_price_log (
    log_id     INT AUTO_INCREMENT PRIMARY KEY,
    dish_id    INT NOT NULL,
    old_price  DECIMAL(10, 2) NOT NULL,
    new_price  DECIMAL(10, 2) NOT NULL,
    changed_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    changed_by VARCHAR(100) NOT NULL,
    FOREIGN KEY (dish_id) REFERENCES dish (dish_id)
);

-- Тригер 1 (BEFORE INSERT): під час додавання страви до замовлення
-- ціна завжди береться з меню на цей момент, а не вводиться вручну.
DROP TRIGGER IF EXISTS trg_order_item_set_price;

DELIMITER $$

CREATE TRIGGER trg_order_item_set_price
BEFORE INSERT ON order_item
FOR EACH ROW
BEGIN
    SET NEW.price = (SELECT price FROM dish WHERE dish_id = NEW.dish_id);
END$$

DELIMITER ;

-- Тригер 2 (AFTER UPDATE): кожну зміну ціни страви записуємо в журнал
DROP TRIGGER IF EXISTS trg_dish_price_log;

DELIMITER $$

CREATE TRIGGER trg_dish_price_log
AFTER UPDATE ON dish
FOR EACH ROW
BEGIN
    IF OLD.price <> NEW.price THEN
        INSERT INTO dish_price_log (dish_id, old_price, new_price, changed_by)
        VALUES (OLD.dish_id, OLD.price, NEW.price, USER());
    END IF;
END$$

DELIMITER ;

-- Перевірка тригера 2: змінюємо ціну — у журналі з'являється запис
UPDATE dish SET price = 190 WHERE name = 'Цезар з куркою';
SELECT * FROM dish_price_log;

-- Повертаємо ціну (це теж потрапить у журнал)
UPDATE dish SET price = 175 WHERE name = 'Цезар з куркою';


/* ---------------------------------------------------------------------
   3. КУРСОРИ (2 шт.)
   --------------------------------------------------------------------- */

-- Курсор 1: звіт по офіціантах — кількість замовлень і виручка.
-- Курсор перебирає офіціантів, для кожного рахуємо підсумки.
DROP PROCEDURE IF EXISTS sp_waiter_revenue_report;

DELIMITER $$

CREATE PROCEDURE sp_waiter_revenue_report()
BEGIN
    DECLARE done      INT DEFAULT 0;
    DECLARE v_id      INT;
    DECLARE v_name    VARCHAR(100);
    DECLARE v_orders  INT;
    DECLARE v_revenue DECIMAL(10, 2);

    DECLARE cur_waiters CURSOR FOR
        SELECT e.employee_id, e.full_name
        FROM employee e
        JOIN job_position p ON p.position_id = e.position_id
        WHERE p.title = 'Офіціант';

    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;

    DROP TEMPORARY TABLE IF EXISTS tmp_waiter_report;
    CREATE TEMPORARY TABLE tmp_waiter_report (
        waiter       VARCHAR(100),
        orders_count INT,
        revenue      DECIMAL(10, 2)
    );

    OPEN cur_waiters;

    waiter_loop: LOOP
        FETCH cur_waiters INTO v_id, v_name;
        IF done = 1 THEN
            LEAVE waiter_loop;
        END IF;

        SELECT COUNT(DISTINCT o.order_id), COALESCE(SUM(r.total), 0)
          INTO v_orders, v_revenue
          FROM customer_order o
          LEFT JOIN receipt r ON r.order_id = o.order_id
         WHERE o.waiter_id = v_id;

        INSERT INTO tmp_waiter_report VALUES (v_name, v_orders, v_revenue);
    END LOOP;

    CLOSE cur_waiters;

    SELECT * FROM tmp_waiter_report ORDER BY revenue DESC;
    DROP TEMPORARY TABLE tmp_waiter_report;
END$$

DELIMITER ;

-- Курсор 2: формує чеки для замовлень, у яких є страви, але ще немає чека.
-- Через вихідний параметр повертає кількість створених чеків.
DROP PROCEDURE IF EXISTS sp_create_missing_receipts;

DELIMITER $$

CREATE PROCEDURE sp_create_missing_receipts(OUT p_created INT)
BEGIN
    DECLARE done     INT DEFAULT 0;
    DECLARE v_order  INT;
    DECLARE v_total  DECIMAL(10, 2);

    DECLARE cur_orders CURSOR FOR
        SELECT o.order_id
        FROM customer_order o
        WHERE EXISTS     (SELECT 1 FROM order_item oi WHERE oi.order_id = o.order_id)
          AND NOT EXISTS (SELECT 1 FROM receipt r     WHERE r.order_id  = o.order_id);

    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;

    SET p_created = 0;

    OPEN cur_orders;

    order_loop: LOOP
        FETCH cur_orders INTO v_order;
        IF done = 1 THEN
            LEAVE order_loop;
        END IF;

        SELECT SUM(quantity * price) INTO v_total
          FROM order_item
         WHERE order_id = v_order;

        INSERT INTO receipt (order_id, total) VALUES (v_order, v_total);
        SET p_created = p_created + 1;
    END LOOP;

    CLOSE cur_orders;
END$$

DELIMITER ;

-- Демонстрація курсора 1
CALL sp_waiter_revenue_report();


/* ---------------------------------------------------------------------
   4. ТРАНЗАКЦІЇ ТА ТОЧКА ЗБЕРЕЖЕННЯ
   --------------------------------------------------------------------- */

-- Транзакція 1 (COMMIT, з точкою збереження).
-- Приймаємо замовлення на день народження за столиком №5. Спочатку гості
-- замовили гаряче й напої, потім додали десерти, але передумали:
-- відкочуємось до точки збереження і фіксуємо те, що було до неї.
START TRANSACTION;

CALL sp_open_order(5, 'День народження', '2026-12-01', @new_order);

INSERT INTO order_item (order_id, dish_id, quantity, price)
VALUES (@new_order, 6, 3, 0),     -- Котлета по-київськи
       (@new_order, 13, 3, 0);    -- Лимонад (price підставить тригер)

SAVEPOINT after_main_course;

INSERT INTO order_item (order_id, dish_id, quantity, price)
VALUES (@new_order, 11, 3, 0);    -- Тірамісу

SELECT 'Перед відкатом до точки збереження' AS step, d.name, oi.quantity, oi.price
FROM order_item oi JOIN dish d ON d.dish_id = oi.dish_id
WHERE oi.order_id = @new_order;

ROLLBACK TO SAVEPOINT after_main_course;

SELECT 'Після відкату до точки збереження' AS step, d.name, oi.quantity, oi.price
FROM order_item oi JOIN dish d ON d.dish_id = oi.dish_id
WHERE oi.order_id = @new_order;

COMMIT;

-- Формуємо чек для щойно закритого замовлення (курсор 2)
CALL sp_create_missing_receipts(@receipts_created);
SELECT @receipts_created AS receipts_created;
SELECT * FROM receipt WHERE order_id = @new_order;


-- Транзакція 2 (ROLLBACK).
-- Помилка: хотіли змінити ціну однієї страви, а підняли ціни на все меню
-- (WHERE dish_id > 0 зачіпає всі рядки). Бачимо це й відкочуємо.
START TRANSACTION;

UPDATE dish SET price = price * 2 WHERE dish_id > 0;

SELECT 'Усередині транзакції' AS step, name, price FROM dish LIMIT 4;

ROLLBACK;

SELECT 'Після ROLLBACK' AS step, name, price FROM dish LIMIT 4;


/* ---------------------------------------------------------------------
   5. РЕЗЕРВНЕ КОПІЮВАННЯ
   Повну копію БД і копію однієї таблиці роблять утилітою mysqldump
   з терміналу (команди — у lab3_terminal.txt).
   Тут — копія таблиці dish усередині самої БД.
   --------------------------------------------------------------------- */

DROP TABLE IF EXISTS dish_backup;
CREATE TABLE dish_backup LIKE dish;
INSERT INTO dish_backup SELECT * FROM dish;

SELECT COUNT(*) AS rows_in_backup FROM dish_backup;


/* ---------------------------------------------------------------------
   6. КОРИСТУВАЧІ З РІЗНИМИ ПРАВАМИ ДОСТУПУ
   waiter_user  — офіціант: бачить меню й замовлення, може відкривати
                  замовлення та додавати до них страви; змінювати меню
                  й видаляти дані не може.
   manager_user — керівник: повний доступ до БД ресторану.
   --------------------------------------------------------------------- */

DROP USER IF EXISTS 'waiter_user'@'localhost';
DROP USER IF EXISTS 'manager_user'@'localhost';

CREATE USER 'waiter_user'@'localhost'  IDENTIFIED BY 'Waiter#2026';
CREATE USER 'manager_user'@'localhost' IDENTIFIED BY 'Manager#2026';

-- Офіціант
GRANT SELECT ON restaurant_variant11.dish          TO 'waiter_user'@'localhost';
GRANT SELECT ON restaurant_variant11.dish_category TO 'waiter_user'@'localhost';
GRANT SELECT ON restaurant_variant11.dining_table  TO 'waiter_user'@'localhost';
GRANT SELECT ON restaurant_variant11.event_type    TO 'waiter_user'@'localhost';
GRANT SELECT, INSERT ON restaurant_variant11.customer_order TO 'waiter_user'@'localhost';
GRANT SELECT, INSERT ON restaurant_variant11.order_item     TO 'waiter_user'@'localhost';
GRANT EXECUTE ON PROCEDURE restaurant_variant11.sp_open_order TO 'waiter_user'@'localhost';

-- Керівник
GRANT ALL PRIVILEGES ON restaurant_variant11.* TO 'manager_user'@'localhost';

FLUSH PRIVILEGES;

SHOW GRANTS FOR 'waiter_user'@'localhost';
SHOW GRANTS FOR 'manager_user'@'localhost';
