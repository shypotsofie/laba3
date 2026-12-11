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
-- Current Database: `restaurant_variant11`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `restaurant_variant11` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `restaurant_variant11`;

--
-- Table structure for table `customer_order`
--

DROP TABLE IF EXISTS `customer_order`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customer_order` (
  `order_id` int NOT NULL AUTO_INCREMENT,
  `table_id` int NOT NULL,
  `waiter_id` int NOT NULL,
  `event_type_id` int NOT NULL,
  `order_date` date NOT NULL,
  PRIMARY KEY (`order_id`),
  KEY `table_id` (`table_id`),
  KEY `waiter_id` (`waiter_id`),
  KEY `event_type_id` (`event_type_id`),
  CONSTRAINT `customer_order_ibfk_1` FOREIGN KEY (`table_id`) REFERENCES `dining_table` (`table_id`),
  CONSTRAINT `customer_order_ibfk_2` FOREIGN KEY (`waiter_id`) REFERENCES `employee` (`employee_id`),
  CONSTRAINT `customer_order_ibfk_3` FOREIGN KEY (`event_type_id`) REFERENCES `event_type` (`event_type_id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customer_order`
--

LOCK TABLES `customer_order` WRITE;
/*!40000 ALTER TABLE `customer_order` DISABLE KEYS */;
INSERT INTO `customer_order` VALUES (1,1,1,1,'2026-11-25'),(2,2,1,1,'2026-11-25'),(3,5,3,3,'2026-11-25'),(4,3,2,2,'2026-11-26'),(5,6,4,4,'2026-11-26'),(6,1,1,1,'2026-11-27'),(7,4,2,1,'2026-11-28'),(8,2,1,5,'2026-12-01'),(9,5,3,4,'2026-12-01');
/*!40000 ALTER TABLE `customer_order` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dining_table`
--

DROP TABLE IF EXISTS `dining_table`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dining_table` (
  `table_id` int NOT NULL AUTO_INCREMENT,
  `table_number` int NOT NULL,
  `waiter_id` int NOT NULL,
  PRIMARY KEY (`table_id`),
  UNIQUE KEY `table_number` (`table_number`),
  KEY `waiter_id` (`waiter_id`),
  CONSTRAINT `dining_table_ibfk_1` FOREIGN KEY (`waiter_id`) REFERENCES `employee` (`employee_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dining_table`
--

LOCK TABLES `dining_table` WRITE;
/*!40000 ALTER TABLE `dining_table` DISABLE KEYS */;
INSERT INTO `dining_table` VALUES (1,1,1),(2,2,1),(3,3,2),(4,4,2),(5,5,3),(6,6,4);
/*!40000 ALTER TABLE `dining_table` ENABLE KEYS */;
UNLOCK TABLES;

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
-- Table structure for table `dish_backup`
--

DROP TABLE IF EXISTS `dish_backup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dish_backup` (
  `dish_id` int NOT NULL AUTO_INCREMENT,
  `category_id` int NOT NULL,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `price` decimal(10,2) NOT NULL,
  PRIMARY KEY (`dish_id`),
  KEY `category_id` (`category_id`),
  CONSTRAINT `dish_backup_chk_1` CHECK ((`price` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dish_backup`
--

LOCK TABLES `dish_backup` WRITE;
/*!40000 ALTER TABLE `dish_backup` DISABLE KEYS */;
INSERT INTO `dish_backup` VALUES (1,1,'Ð¡Ð¸Ñ€Ð½Ð° Ñ‚Ð°Ñ€Ñ–Ð»ÐºÐ°',140.00),(2,1,'Ð‘Ñ€ÑƒÑÐºÐµÑ‚Ð° Ð· Ñ‚Ð¾Ð¼Ð°Ñ‚Ð°Ð¼Ð¸',85.00),(3,2,'Ð¦ÐµÐ·Ð°Ñ€ Ð· ÐºÑƒÑ€ÐºÐ¾ÑŽ',175.00),(4,2,'Ð“Ñ€ÐµÑ†ÑŒÐºÐ¸Ð¹ ÑÐ°Ð»Ð°Ñ‚',120.00),(5,3,'Ð‘Ð¾Ñ€Ñ‰ ÑƒÐºÑ€Ð°Ñ—Ð½ÑÑŒÐºÐ¸Ð¹',42.00),(6,3,'ÐšÐ¾Ñ‚Ð»ÐµÑ‚Ð° Ð¿Ð¾-ÐºÐ¸Ñ—Ð²ÑÑŒÐºÐ¸',155.00),(7,3,'Ð”ÐµÑ€ÑƒÐ½Ð¸ Ð·Ñ– ÑÐ¼ÐµÑ‚Ð°Ð½Ð¾ÑŽ',45.00),(8,4,'ÐšÐ°Ñ€Ñ‚Ð¾Ð¿Ð»Ñ Ñ„Ñ€Ñ–',60.00),(9,4,'Ð Ð¸Ñ Ð· Ð¾Ð²Ð¾Ñ‡Ð°Ð¼Ð¸',50.00),(10,5,'ÐÐ°Ð¿Ð¾Ð»ÐµÐ¾Ð½',105.00),(11,5,'Ð¢Ñ–Ñ€Ð°Ð¼Ñ–ÑÑƒ',120.00),(12,6,'ÐšÐ°Ñ‡ÐºÐ° Ð· ÑÐ±Ð»ÑƒÐºÐ°Ð¼Ð¸',320.00),(13,7,'Ð›Ð¸Ð¼Ð¾Ð½Ð°Ð´',45.00),(14,7,'ÐšÐ¾Ð¼Ð¿Ð¾Ñ‚',30.00);
/*!40000 ALTER TABLE `dish_backup` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dish_category`
--

DROP TABLE IF EXISTS `dish_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dish_category` (
  `category_id` int NOT NULL AUTO_INCREMENT,
  `restaurant_id` int NOT NULL,
  `name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`category_id`),
  KEY `restaurant_id` (`restaurant_id`),
  CONSTRAINT `dish_category_ibfk_1` FOREIGN KEY (`restaurant_id`) REFERENCES `restaurant` (`restaurant_id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dish_category`
--

LOCK TABLES `dish_category` WRITE;
/*!40000 ALTER TABLE `dish_category` DISABLE KEYS */;
INSERT INTO `dish_category` VALUES (1,1,'Ð—Ð°ÐºÑƒÑÐºÐ¸'),(2,1,'Ð¡Ð°Ð»Ð°Ñ‚Ð¸'),(3,1,'Ð“Ð°Ñ€ÑÑ‡Ñ– ÑÑ‚Ñ€Ð°Ð²Ð¸'),(4,1,'Ð“Ð°Ñ€Ð½Ñ–Ñ€Ð¸'),(5,1,'Ð”ÐµÑÐµÑ€Ñ‚Ð¸'),(6,1,'Ð‘ÐµÐ½ÐºÐµÑ‚Ð½Ñ– ÑÑ‚Ñ€Ð°Ð²Ð¸'),(7,1,'ÐÐ°Ð¿Ð¾Ñ—');
/*!40000 ALTER TABLE `dish_category` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dish_price_log`
--

DROP TABLE IF EXISTS `dish_price_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `dish_price_log` (
  `log_id` int NOT NULL AUTO_INCREMENT,
  `dish_id` int NOT NULL,
  `old_price` decimal(10,2) NOT NULL,
  `new_price` decimal(10,2) NOT NULL,
  `changed_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `changed_by` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`log_id`),
  KEY `dish_id` (`dish_id`),
  CONSTRAINT `dish_price_log_ibfk_1` FOREIGN KEY (`dish_id`) REFERENCES `dish` (`dish_id`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dish_price_log`
--

LOCK TABLES `dish_price_log` WRITE;
/*!40000 ALTER TABLE `dish_price_log` DISABLE KEYS */;
INSERT INTO `dish_price_log` VALUES (1,3,175.00,190.00,'2026-12-03 19:20:40','root@localhost'),(2,3,190.00,175.00,'2026-12-03 19:20:40','root@localhost');
/*!40000 ALTER TABLE `dish_price_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `employee`
--

DROP TABLE IF EXISTS `employee`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `employee` (
  `employee_id` int NOT NULL AUTO_INCREMENT,
  `position_id` int NOT NULL,
  `full_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`employee_id`),
  KEY `position_id` (`position_id`),
  CONSTRAINT `employee_ibfk_1` FOREIGN KEY (`position_id`) REFERENCES `job_position` (`position_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `employee`
--

LOCK TABLES `employee` WRITE;
/*!40000 ALTER TABLE `employee` DISABLE KEYS */;
INSERT INTO `employee` VALUES (1,1,'ÐšÐ¾Ð²Ð°Ð»ÐµÐ½ÐºÐ¾ Ðž.Ð’.'),(2,1,'ÐœÐµÐ»ÑŒÐ½Ð¸Ðº Ð†.ÐŸ.'),(3,1,'Ð¨ÐµÐ²Ñ‡ÑƒÐº Ð”.Ðœ.'),(4,1,'Ð‘Ð¾Ð½Ð´Ð°Ñ€ÐµÐ½ÐºÐ¾ Ð¡.Ð›.'),(5,2,'Ð¢ÐºÐ°Ñ‡ÑƒÐº Ð’.Ð.'),(6,3,'Ð›Ð¸ÑÐµÐ½ÐºÐ¾ Ð¢.Ð“.');
/*!40000 ALTER TABLE `employee` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `event_type`
--

DROP TABLE IF EXISTS `event_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `event_type` (
  `event_type_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`event_type_id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `event_type`
--

LOCK TABLES `event_type` WRITE;
/*!40000 ALTER TABLE `event_type` DISABLE KEYS */;
INSERT INTO `event_type` VALUES (2,'Ð’ÐµÑÑ–Ð»Ð»Ñ'),(4,'Ð”ÐµÐ½ÑŒ Ð½Ð°Ñ€Ð¾Ð´Ð¶ÐµÐ½Ð½Ñ'),(5,'Ð®Ð²Ñ–Ð»ÐµÐ¹'),(1,'Ð†Ð½Ð´Ð¸Ð²Ñ–Ð´ÑƒÐ°Ð»ÑŒÐ½Ðµ Ð·Ð°Ð¼Ð¾Ð²Ð»ÐµÐ½Ð½Ñ'),(3,'ÐšÐ¾Ñ€Ð¿Ð¾Ñ€Ð°Ñ‚Ð¸Ð²');
/*!40000 ALTER TABLE `event_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `job_position`
--

DROP TABLE IF EXISTS `job_position`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `job_position` (
  `position_id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`position_id`),
  UNIQUE KEY `title` (`title`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `job_position`
--

LOCK TABLES `job_position` WRITE;
/*!40000 ALTER TABLE `job_position` DISABLE KEYS */;
INSERT INTO `job_position` VALUES (2,'ÐÐ´Ð¼Ñ–Ð½Ñ–ÑÑ‚Ñ€Ð°Ñ‚Ð¾Ñ€'),(3,'ÐšÑƒÑ…Ð°Ñ€'),(1,'ÐžÑ„Ñ–Ñ†Ñ–Ð°Ð½Ñ‚');
/*!40000 ALTER TABLE `job_position` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_item`
--

DROP TABLE IF EXISTS `order_item`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_item` (
  `item_id` int NOT NULL AUTO_INCREMENT,
  `order_id` int NOT NULL,
  `dish_id` int NOT NULL,
  `quantity` int NOT NULL,
  `price` decimal(10,2) NOT NULL,
  PRIMARY KEY (`item_id`),
  KEY `order_id` (`order_id`),
  KEY `dish_id` (`dish_id`),
  CONSTRAINT `order_item_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `customer_order` (`order_id`),
  CONSTRAINT `order_item_ibfk_2` FOREIGN KEY (`dish_id`) REFERENCES `dish` (`dish_id`),
  CONSTRAINT `order_item_chk_1` CHECK ((`quantity` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_item`
--

LOCK TABLES `order_item` WRITE;
/*!40000 ALTER TABLE `order_item` DISABLE KEYS */;
INSERT INTO `order_item` VALUES (1,1,3,3,165.00),(2,1,13,2,45.00),(3,2,5,2,42.00),(4,2,6,2,155.00),(5,2,10,1,95.00),(6,3,4,4,120.00),(7,3,8,4,60.00),(8,3,13,4,45.00),(9,3,11,4,110.00),(10,4,12,8,320.00),(11,4,1,4,140.00),(12,4,10,6,95.00),(13,5,3,2,165.00),(14,5,6,2,155.00),(15,5,11,2,110.00),(16,6,5,1,42.00),(17,6,7,1,45.00),(18,6,14,2,30.00),(19,7,5,3,42.00),(20,9,6,3,155.00),(21,9,13,3,45.00);
/*!40000 ALTER TABLE `order_item` ENABLE KEYS */;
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_order_item_set_price` BEFORE INSERT ON `order_item` FOR EACH ROW BEGIN
    SET NEW.price = (SELECT price FROM dish WHERE dish_id = NEW.dish_id);
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `receipt`
--

DROP TABLE IF EXISTS `receipt`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `receipt` (
  `receipt_id` int NOT NULL AUTO_INCREMENT,
  `order_id` int NOT NULL,
  `total` decimal(10,2) NOT NULL,
  `discount_percent` tinyint NOT NULL DEFAULT '0',
  PRIMARY KEY (`receipt_id`),
  UNIQUE KEY `order_id` (`order_id`),
  CONSTRAINT `receipt_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `customer_order` (`order_id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `receipt`
--

LOCK TABLES `receipt` WRITE;
/*!40000 ALTER TABLE `receipt` DISABLE KEYS */;
INSERT INTO `receipt` VALUES (1,1,497.25,15),(2,2,489.00,0),(3,3,1139.00,15),(4,4,3136.50,15),(5,5,731.00,15),(6,6,147.00,0),(7,7,126.00,0),(8,9,600.00,0);
/*!40000 ALTER TABLE `receipt` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `restaurant`
--

DROP TABLE IF EXISTS `restaurant`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `restaurant` (
  `restaurant_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `address` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  PRIMARY KEY (`restaurant_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `restaurant`
--

LOCK TABLES `restaurant` WRITE;
/*!40000 ALTER TABLE `restaurant` DISABLE KEYS */;
INSERT INTO `restaurant` VALUES (1,'Ð¦ÐµÐ½Ñ‚Ñ€Ð°Ð»ÑŒÐ½Ð¸Ð¹','Ð¼. Ð§ÐµÑ€Ð½Ñ–Ð²Ñ†Ñ–, Ð²ÑƒÐ». Ð“Ð¾Ð»Ð¾Ð²Ð½Ð°, 42');
/*!40000 ALTER TABLE `restaurant` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `v_active_waiters`
--

DROP TABLE IF EXISTS `v_active_waiters`;
/*!50001 DROP VIEW IF EXISTS `v_active_waiters`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_active_waiters` AS SELECT 
 1 AS `employee_id`,
 1 AS `full_name`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_expensive_dishes`
--

DROP TABLE IF EXISTS `v_expensive_dishes`;
/*!50001 DROP VIEW IF EXISTS `v_expensive_dishes`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_expensive_dishes` AS SELECT 
 1 AS `dish_id`,
 1 AS `category_id`,
 1 AS `name`,
 1 AS `price`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_mid_price_dishes`
--

DROP TABLE IF EXISTS `v_mid_price_dishes`;
/*!50001 DROP VIEW IF EXISTS `v_mid_price_dishes`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_mid_price_dishes` AS SELECT 
 1 AS `name`,
 1 AS `price`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_salads_and_desserts`
--

DROP TABLE IF EXISTS `v_salads_and_desserts`;
/*!50001 DROP VIEW IF EXISTS `v_salads_and_desserts`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_salads_and_desserts` AS SELECT 
 1 AS `name`,
 1 AS `price`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `work_schedule`
--

DROP TABLE IF EXISTS `work_schedule`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `work_schedule` (
  `schedule_id` int NOT NULL AUTO_INCREMENT,
  `employee_id` int NOT NULL,
  `work_date` date NOT NULL,
  PRIMARY KEY (`schedule_id`),
  UNIQUE KEY `employee_id` (`employee_id`,`work_date`),
  CONSTRAINT `work_schedule_ibfk_1` FOREIGN KEY (`employee_id`) REFERENCES `employee` (`employee_id`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `work_schedule`
--

LOCK TABLES `work_schedule` WRITE;
/*!40000 ALTER TABLE `work_schedule` DISABLE KEYS */;
INSERT INTO `work_schedule` VALUES (1,1,'2026-11-25'),(5,1,'2026-11-27'),(9,1,'2026-11-29'),(13,1,'2026-12-01'),(3,2,'2026-11-26'),(7,2,'2026-11-28'),(11,2,'2026-11-30'),(2,3,'2026-11-25'),(6,3,'2026-11-27'),(10,3,'2026-11-29'),(14,3,'2026-12-01'),(4,4,'2026-11-26'),(12,4,'2026-11-30');
/*!40000 ALTER TABLE `work_schedule` ENABLE KEYS */;
UNLOCK TABLES;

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

--
-- Current Database: `restaurant_variant11`
--

USE `restaurant_variant11`;

--
-- Final view structure for view `v_active_waiters`
--

/*!50001 DROP VIEW IF EXISTS `v_active_waiters`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = latin1 */;
/*!50001 SET character_set_results     = latin1 */;
/*!50001 SET collation_connection      = latin1_swedish_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_active_waiters` AS select `e`.`employee_id` AS `employee_id`,`e`.`full_name` AS `full_name` from (`employee` `e` join `job_position` `p` on((`p`.`position_id` = `e`.`position_id`))) where ((`p`.`title` = 'Офіціант') and exists(select 1 from `customer_order` `o` where (`o`.`waiter_id` = `e`.`employee_id`))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_expensive_dishes`
--

/*!50001 DROP VIEW IF EXISTS `v_expensive_dishes`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = latin1 */;
/*!50001 SET character_set_results     = latin1 */;
/*!50001 SET collation_connection      = latin1_swedish_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_expensive_dishes` AS select `dish`.`dish_id` AS `dish_id`,`dish`.`category_id` AS `category_id`,`dish`.`name` AS `name`,`dish`.`price` AS `price` from `dish` where (`dish`.`price` >= 100) */
/*!50002 WITH CASCADED CHECK OPTION */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_mid_price_dishes`
--

/*!50001 DROP VIEW IF EXISTS `v_mid_price_dishes`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = latin1 */;
/*!50001 SET character_set_results     = latin1 */;
/*!50001 SET collation_connection      = latin1_swedish_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_mid_price_dishes` AS select `d`.`name` AS `name`,`d`.`price` AS `price` from `dish` `d` where (`d`.`price` > any (select `d2`.`price` from (`dish` `d2` join `dish_category` `c` on((`c`.`category_id` = `d2`.`category_id`))) where (`c`.`name` = 'Напої')) and `d`.`price` <= all (select `d3`.`price` from (`dish` `d3` join `dish_category` `c` on((`c`.`category_id` = `d3`.`category_id`))) where (`c`.`name` = 'Салати'))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_salads_and_desserts`
--

/*!50001 DROP VIEW IF EXISTS `v_salads_and_desserts`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = latin1 */;
/*!50001 SET character_set_results     = latin1 */;
/*!50001 SET collation_connection      = latin1_swedish_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_salads_and_desserts` AS select `d`.`name` AS `name`,`d`.`price` AS `price` from `dish` `d` where `d`.`category_id` in (select `dish_category`.`category_id` from `dish_category` where (`dish_category`.`name` in ('Салати','Десерти'))) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-03 19:20:40
