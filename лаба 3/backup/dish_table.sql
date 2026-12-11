-- MySQL dump 10.13  Distrib 8.0.46, for Linux (x86_64)
--
-- Host: localhost    Database: restaurant_variant11
-- ------------------------------------------------------
-- Server version	8.0.46-0ubuntu0.24.04.5

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `dish`
--

DROP TABLE IF EXISTS `dish`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dish` (
  `dish_id` int NOT NULL AUTO_INCREMENT,
  `category_id` int NOT NULL,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `price` decimal(10,2) NOT NULL,
  PRIMARY KEY (`dish_id`),
  KEY `category_id` (`category_id`),
  CONSTRAINT `dish_ibfk_1` FOREIGN KEY (`category_id`) REFERENCES `dish_category` (`category_id`),
  CONSTRAINT `dish_chk_1` CHECK ((`price` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dish`
--

LOCK TABLES `dish` WRITE;
/*!40000 ALTER TABLE `dish` DISABLE KEYS */;
INSERT INTO `dish` VALUES (1,1,'Ð¡Ð¸Ñ€Ð½Ð° Ñ‚Ð°Ñ€Ñ–Ð»ÐºÐ°',140.00),(2,1,'Ð‘Ñ€ÑƒÑÐºÐµÑ‚Ð° Ð· Ñ‚Ð¾Ð¼Ð°Ñ‚Ð°Ð¼Ð¸',85.00),(3,2,'Ð¦ÐµÐ·Ð°Ñ€ Ð· ÐºÑƒÑ€ÐºÐ¾ÑŽ',175.00),(4,2,'Ð“Ñ€ÐµÑ†ÑŒÐºÐ¸Ð¹ ÑÐ°Ð»Ð°Ñ‚',120.00),(5,3,'Ð‘Ð¾Ñ€Ñ‰ ÑƒÐºÑ€Ð°Ñ—Ð½ÑÑŒÐºÐ¸Ð¹',42.00),(6,3,'ÐšÐ¾Ñ‚Ð»ÐµÑ‚Ð° Ð¿Ð¾-ÐºÐ¸Ñ—Ð²ÑÑŒÐºÐ¸',155.00),(7,3,'Ð”ÐµÑ€ÑƒÐ½Ð¸ Ð·Ñ– ÑÐ¼ÐµÑ‚Ð°Ð½Ð¾ÑŽ',45.00),(8,4,'ÐšÐ°Ñ€Ñ‚Ð¾Ð¿Ð»Ñ Ñ„Ñ€Ñ–',60.00),(9,4,'Ð Ð¸Ñ Ð· Ð¾Ð²Ð¾Ñ‡Ð°Ð¼Ð¸',50.00),(10,5,'ÐÐ°Ð¿Ð¾Ð»ÐµÐ¾Ð½',105.00),(11,5,'Ð¢Ñ–Ñ€Ð°Ð¼Ñ–ÑÑƒ',120.00),(12,6,'ÐšÐ°Ñ‡ÐºÐ° Ð· ÑÐ±Ð»ÑƒÐºÐ°Ð¼Ð¸',320.00),(13,7,'Ð›Ð¸Ð¼Ð¾Ð½Ð°Ð´',45.00),(14,7,'ÐšÐ¾Ð¼Ð¿Ð¾Ñ‚',30.00);
/*!40000 ALTER TABLE `dish` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_dish_price_log` AFTER UPDATE ON `dish` FOR EACH ROW BEGIN
    IF OLD.price <> NEW.price THEN
        INSERT INTO dish_price_log (dish_id, old_price, new_price, changed_by)
        VALUES (OLD.dish_id, OLD.price, NEW.price, USER());
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Dumping routines for database 'restaurant_variant11'
--
/*!50003 DROP PROCEDURE IF EXISTS `sp_create_missing_receipts` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_create_missing_receipts`(OUT p_created INT)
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
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_open_order` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_open_order`(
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
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_waiter_revenue_report` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = latin1 */ ;
/*!50003 SET character_set_results = latin1 */ ;
/*!50003 SET collation_connection  = latin1_swedish_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_waiter_revenue_report`()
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
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-03 19:20:40
