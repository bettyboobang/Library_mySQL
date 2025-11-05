-- MySQL dump 10.13  Distrib 9.4.0, for macos14.7 (x86_64)
--
-- Host: localhost    Database: Library
-- ------------------------------------------------------
-- Server version	9.4.0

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
-- Current Database: `Library`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `Library` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `Library`;

--
-- Table structure for table `author`
--

DROP TABLE IF EXISTS `author`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `author` (
  `author_id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  PRIMARY KEY (`author_id`)
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `author`
--

LOCK TABLES `author` WRITE;
/*!40000 ALTER TABLE `author` DISABLE KEYS */;
INSERT INTO `author` VALUES (1,'Vladimirov Volodumyr'),(2,'Naziev'),(3,'Author 01'),(4,'Author 02'),(5,'Author 03'),(6,'Author 04'),(7,'Author 05'),(8,'Author 06'),(9,'Author 07'),(10,'Author 08'),(11,'Author 09'),(12,'Author 10'),(13,'Author 11'),(14,'Author 12'),(15,'Author 13'),(16,'Author 14'),(17,'Author 15'),(18,'Author 16'),(19,'Author 17'),(20,'Author 18'),(21,'Author 19'),(22,'Author 20'),(23,'Author 21'),(24,'Author 22'),(25,'Author 23'),(26,'Author 24'),(27,'Author 25'),(28,'Author 26'),(29,'Author 27'),(30,'Author 28'),(31,'Author 29'),(32,'Author 30');
/*!40000 ALTER TABLE `author` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `book`
--

DROP TABLE IF EXISTS `book`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `book` (
  `book_id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `release_date` date DEFAULT NULL,
  `publisher` varchar(255) DEFAULT NULL,
  `location` enum('STORAGE','HALL','ISSUED') NOT NULL DEFAULT 'STORAGE',
  `production_year` year DEFAULT NULL,
  `language` varchar(40) DEFAULT NULL,
  `genre` smallint unsigned DEFAULT NULL,
  PRIMARY KEY (`book_id`),
  KEY `fk_book_genre` (`genre`),
  CONSTRAINT `fk_book_genre` FOREIGN KEY (`genre`) REFERENCES `genre` (`genre_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `ck_book_language` CHECK (((`language` is null) or (replace(lower(`language`),_utf8mb4' ',_utf8mb4'') <> _utf8mb4'russian'))),
  CONSTRAINT `ck_book_language_no_ru` CHECK (((`language` is null) or (replace(lower(`language`),_utf8mb4' ',_utf8mb4'') <> _utf8mb4'russian')))
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `book`
--

LOCK TABLES `book` WRITE;
/*!40000 ALTER TABLE `book` DISABLE KEYS */;
INSERT INTO `book` VALUES (1,'Calculus',NULL,'KPI','HALL',1990,'Ukrainian',17),(3,'Book 01','1991-01-15','Press A','HALL',1991,'English',NULL),(4,'Book 02','1992-02-15','Press B','STORAGE',1992,'Ukrainian',NULL),(5,'Book 03','1993-03-15','Press C','ISSUED',1993,'Polish',NULL),(6,'Book 04','1994-04-15','Press D','HALL',1994,'English',NULL),(7,'Book 05','1995-05-15','Press E','STORAGE',1995,'Ukrainian',NULL),(8,'Book 06','1996-06-15','Press F','ISSUED',1996,'English',NULL),(9,'Book 07','1997-07-15','Press G','HALL',1997,'Polish',NULL),(10,'Book 08','1998-08-15','Press H','STORAGE',1998,'English',NULL),(11,'Book 09','1999-09-15','Press I','ISSUED',1999,'Ukrainian',NULL),(12,'Book 10','2000-10-15','Press J','HALL',2000,'English',NULL),(13,'Book 11','2001-01-10','Press K','STORAGE',2001,'Ukrainian',NULL),(14,'Book 12','2002-02-10','Press L','ISSUED',2002,'English',NULL),(15,'Book 13','2003-03-10','Press M','HALL',2003,'Polish',NULL),(16,'Book 14','2004-04-10','Press N','STORAGE',2004,'English',NULL),(17,'Book 15','2005-05-10','Press O','ISSUED',2005,'Ukrainian',NULL),(18,'Book 16','2006-06-10','Press P','HALL',2006,'English',NULL),(19,'Book 17','2007-07-10','Press Q','STORAGE',2007,'Polish',NULL),(20,'Book 18','2008-08-10','Press R','ISSUED',2008,'English',NULL),(21,'Book 19','2009-09-10','Press S','HALL',2009,'Ukrainian',NULL),(22,'Book 20','2010-10-10','Press T','STORAGE',2010,'English',NULL),(23,'Book 21','1991-11-01','Press U','ISSUED',1991,'English',NULL),(24,'Book 22','1992-12-01','Press V','HALL',1992,'Ukrainian',NULL),(25,'Book 23','1993-01-20','Press W','STORAGE',1993,'English',NULL),(26,'Book 24','1994-02-20','Press X','ISSUED',1994,'Polish',NULL),(27,'Book 25','1995-03-20','Press Y','HALL',1995,'English',NULL),(28,'Book 26','1996-04-20','Press Z','STORAGE',1996,'Ukrainian',NULL),(29,'Book 27','1997-05-20','Press AA','ISSUED',1997,'English',NULL),(30,'Book 28','1998-06-20','Press AB','HALL',1998,'Polish',NULL),(31,'Book 29','1999-07-20','Press AC','STORAGE',1999,'English',NULL),(32,'Book 30','2000-08-20','Press AD','ISSUED',2000,'Ukrainian',NULL);

INSERT INTO `book` VALUES (1,'Calculus',NULL,'KPI','HALL',1990,'Ukrainian',17),(3,'Book 01','1991-01-15','Press A','HALL',1991,'English',1),(4,'Book 02','1992-02-15','Press B','STORAGE',1992,'Ukrainian',3),(5,'Book 03','1993-03-15','Press C','ISSUED',1993,'Polish',2),(6,'Book 04','1994-04-15','Press D','HALL',1994,'English',6),(7,'Book 05','1995-05-15','Press E','STORAGE',1995,'Ukrainian',20),(8,'Book 06','1996-06-15','Press F','ISSUED',1996,'English',24),(9,'Book 07','1997-07-15','Press G','HALL',1997,'Polish',4),(10,'Book 08','1998-08-15','Press H','STORAGE',1998,'English',8),(11,'Book 09','1999-09-15','Press I','ISSUED',1999,'Ukrainian',22),(12,'Book 10','2000-10-15','Press J','HALL',2000,'English',5),(13,'Book 11','2001-01-10','Press K','STORAGE',2001,'Ukrainian',3),(14,'Book 12','2002-02-10','Press L','ISSUED',2002,'English',4),(15,'Book 13','2003-03-10','Press M','HALL',2003,'Polish',21),(16,'Book 14','2004-04-10','Press N','STORAGE',2004,'English',6),(17,'Book 15','2005-05-10','Press O','ISSUED',2005,'Ukrainian',28),(18,'Book 16','2006-06-10','Press P','HALL',2006,'English',26),(19,'Book 17','2007-07-10','Press Q','STORAGE',2007,'Polish',12),(20,'Book 18','2008-08-10','Press R','ISSUED',2008,'English',4),(21,'Book 19','2009-09-10','Press S','HALL',2009,'Ukrainian',26),(22,'Book 20','2010-10-10','Press T','STORAGE',2010,'English',30),(23,'Book 21','1991-11-01','Press U','ISSUED',1991,'English',3),(24,'Book 22','1992-12-01','Press V','HALL',1992,'Ukrainian',7),(25,'Book 23','1993-01-20','Press W','STORAGE',1993,'English',27),(26,'Book 24','1994-02-20','Press X','ISSUED',1994,'Polish',5),(27,'Book 25','1995-03-20','Press Y','HALL',1995,'English',26),(28,'Book 26','1996-04-20','Press Z','STORAGE',1996,'Ukrainian',3),(29,'Book 27','1997-05-20','Press AA','ISSUED',1997,'English',8),(30,'Book 28','1998-06-20','Press AB','HALL',1998,'Polish',10),(31,'Book 29','1999-07-20','Press AC','STORAGE',1999,'English',1),(32,'Book 30','2000-08-20','Press AD','ISSUED',2000,'Ukrainian',22);

/*!40000 ALTER TABLE `book` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_book_release_date_bi` BEFORE INSERT ON `book` FOR EACH ROW BEGIN
  IF NEW.release_date IS NOT NULL AND NEW.release_date > CURRENT_DATE() THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'release_date cannot be in the future';
  END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_book_release_date_bu` BEFORE UPDATE ON `book` FOR EACH ROW BEGIN
  IF NEW.release_date IS NOT NULL AND NEW.release_date > CURRENT_DATE() THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'release_date cannot be in the future';
  END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `book_author`
--

DROP TABLE IF EXISTS `book_author`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `book_author` (
  `book_id` int unsigned NOT NULL,
  `author_id` int unsigned NOT NULL,
  PRIMARY KEY (`book_id`,`author_id`),
  KEY `fk_author` (`author_id`),
  CONSTRAINT `fk_author` FOREIGN KEY (`author_id`) REFERENCES `author` (`author_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_book` FOREIGN KEY (`book_id`) REFERENCES `book` (`book_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `book_author`
--

LOCK TABLES `book_author` WRITE;
/*!40000 ALTER TABLE `book_author` DISABLE KEYS */;
INSERT INTO `book_author` VALUES (1,1),(1,2),(3,3),(4,4),(5,5),(6,6),(7,7),(8,8),(9,9),(10,10),(11,11),(12,12),(13,13),(14,14),(15,15),(16,16),(17,17),(18,18),(19,19),(20,20),(21,21),(22,22),(23,23),(24,24),(25,25),(26,26),(27,27),(28,28),(29,29),(30,30),(31,31),(32,32);
/*!40000 ALTER TABLE `book_author` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `genre`
--

DROP TABLE IF EXISTS `genre`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `genre` (
  `genre_id` smallint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  PRIMARY KEY (`genre_id`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `genre`
--

LOCK TABLES `genre` WRITE;
/*!40000 ALTER TABLE `genre` DISABLE KEYS */;
INSERT INTO `genre` VALUES (1,'Science Fiction'),(2,'Fantasy'),(3,'Mystery'),(4,'Thriller'),(5,'Romance'),(6,'Horror'),(7,'Historical'),(8,'Biography'),(9,'Autobiography'),(10,'Young Adult'),(11,'Children'),(12,'Non-Fiction'),(13,'Poetry'),(14,'Drama'),(15,'Classic'),(16,'Adventure'),(17,'Crime'),(18,'Detective'),(19,'Dystopian'),(20,'Post-Apocalyptic'),(21,'Cyberpunk'),(22,'Steampunk'),(23,'Space Opera'),(24,'High Fantasy'),(25,'Urban Fantasy'),(26,'Magical Realism'),(27,'Philosophy'),(28,'Self-Help'),(29,'Travel'),(30,'Humor');
/*!40000 ALTER TABLE `genre` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inventory_number`
--

DROP TABLE IF EXISTS `inventory_number`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `inventory_number` (
  `book_id` int unsigned NOT NULL,
  `inv_number` int unsigned NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`inv_number`),
  KEY `fk_book_inv_num` (`book_id`),
  CONSTRAINT `fk_book_inv_num` FOREIGN KEY (`book_id`) REFERENCES `book` (`book_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inventory_number`
--

LOCK TABLES `inventory_number` WRITE;
/*!40000 ALTER TABLE `inventory_number` DISABLE KEYS */;
INSERT INTO `inventory_number` VALUES (1,1),(1,32),(3,2),(4,3),(5,4),(6,5),(7,6),(8,7),(9,8),(10,9),(11,10),(12,11),(13,12),(14,13),(15,14),(16,15),(17,16),(18,17),(19,18),(20,19),(21,20),(22,21),(23,22),(24,23),(25,24),(26,25),(27,26),(28,27),(29,28),(30,29),(31,30),(32,31);
/*!40000 ALTER TABLE `inventory_number` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ticket`
--

DROP TABLE IF EXISTS `ticket`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ticket` (
  `ticket_id` int unsigned NOT NULL,
  `surname` varchar(255) NOT NULL,
  `home_address` varchar(255) NOT NULL,
  `phone_number` varchar(255) NOT NULL,
  `birthday` date DEFAULT NULL,
  `creation_date` date DEFAULT NULL,
  PRIMARY KEY (`ticket_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ticket`
--

LOCK TABLES `ticket` WRITE;
/*!40000 ALTER TABLE `ticket` DISABLE KEYS */;
INSERT INTO `ticket` VALUES
(101, 'Makarovich', '10 Oak Ave, Kyiv', '+380501112233', '2000-01-15', '2023-01-10'),
(102, 'Lava', '25 Pine St, Kyiv', '+380674445566', '1985-03-20', '2023-01-12'),
(103, 'Qistova', '5 Elm Rd, Kyiv', '+380937778899', '2002-07-01', '2024-01-15'),
(104, 'Korolenko', '30 Maple Ln, Kyiv', '+380661234567', '1988-11-10', '2024-01-18'),
(105, 'Babenko', '1 Birch Pl, Kyiv', '+380979876543', '1995-04-05', '2024-01-20'),
(106, 'Skot', '15 Cedar Blvd, Kyiv', '+380632345678', '1980-09-22', '2024-01-22'),
(107, 'Samoilov', '8 Poplar Way, Kyiv', '+380958765432', '1993-02-28', '2024-01-25'),
(108, 'Symonenko', '2 Walnut Dr, Kyiv', '+380683456789', '2005-06-12', '2025-01-28'),
(109, 'Tsarenko', '50 Spruce Ct, Kyiv', '+380991122334', '1998-10-03', '2025-01-30'),
(110, 'Kinets', '7 Willow Ave, Kyiv', '+380509988776', '2003-12-18', '2025-02-01'),
(111, 'Dyuck', '33 Elm St, Kyiv', '+380671231234', '2003-05-11', '2025-02-03'),
(112, 'Shevchenko', '42 Pine Ave, Kyiv', '+380934564567', '1994-08-25', '2025-02-05'),
(113, 'Borisova', '12 Oak Rd, Kyiv', '+380667897890', '2006-01-30', '2025-02-07'),
(114, 'Hlib', '18 Maple St, Kyiv', '+380971231234', '1979-07-07', '2025-02-09'),
(115, 'Karpenko', '29 Cedar Ln, Kyiv', '+380634564567', '1996-03-14', '2025-02-11');
(101, 'Smith', '10 Oak Ave, Kyiv', '+380501112233', '1990-01-15', '2023-01-10'),
(102, 'Johnson', '25 Pine St, Kyiv', '+380674445566', '1985-03-20', '2023-01-12'),
(103, 'Williams', '5 Elm Rd, Kyiv', '+380937778899', '1992-07-01', '2023-01-15'),
(104, 'Jones', '30 Maple Ln, Kyiv', '+380661234567', '1988-11-10', '2023-01-18'),
(105, 'Brown', '1 Birch Pl, Kyiv', '+380979876543', '1995-04-05', '2023-01-20'),
(106, 'Davis', '15 Cedar Blvd, Kyiv', '+380632345678', '1980-09-22', '2023-01-22'),
(107, 'Miller', '8 Poplar Way, Kyiv', '+380958765432', '1993-02-28', '2023-01-25'),
(108, 'Wilson', '2 Walnut Dr, Kyiv', '+380683456789', '1975-06-12', '2023-01-28'),
(109, 'Moore', '50 Spruce Ct, Kyiv', '+380991122334', '1998-10-03', '2023-01-30'),
(110, 'Taylor', '7 Willow Ave, Kyiv', '+380509988776', '1991-12-18', '2023-02-01'),
(111, 'Anderson', '33 Elm St, Kyiv', '+380671231234', '1987-05-11', '2023-02-03'),
(112, 'Thomas', '42 Pine Ave, Kyiv', '+380934564567', '1994-08-25', '2023-02-05'),
(113, 'Jackson', '12 Oak Rd, Kyiv', '+380667897890', '1982-01-30', '2023-02-07'),
(114, 'White', '18 Maple St, Kyiv', '+380971231234', '1979-07-07', '2023-02-09'),
(115, 'Harris', '29 Cedar Ln, Kyiv', '+380634564567', '1996-03-14', '2023-02-11');
/*!40000 ALTER TABLE `ticket` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for `application`
--

DROP TABLE IF EXISTS `application`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `application` (
 `ticket_id` int unsigned NOT NULL,
 `date` date DEFAULT NULL,
 `book_id` int unsigned NOT NULL,
 KEY `fr_ticket`(`ticket_id`),
 CONSTRAINT `fr_ticket` FOREIGN KEY(`ticket_id`) REFERENCES `ticket` (`ticket_id`) ON DELETE CASCADE ON UPDATE CASCADE,
 KEY `fr_book` (`book_id`),
 CONSTRAINT `fr_book` FOREIGN KEY (`book_id`) REFERENCES `book` (`book_id`)  ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `aplication`
--

LOCK TABLES `application` WRITE;
/*!40000 ALTER TABLE `application` DISABLE KEYS */;
INSERT INTO `application` VALUES
(101, '2025-09-25', 1),
(102, '2025-09-05', 2),
(103, '2025-10-07', 3),
(104, '2025-08-08', 4),
(105, '2025-07-29', 5),
(106, '2025-07-10', 6),
(107, '2025-09-01', 7),
(108, '2025-10-04', 8),
(109, '2025-08-24', 9),
(110, '2025-07-19', 10),
(101, '2025-09-15', 11),
(102, '2025-10-06', 12),
(103, '2025-09-01', 13),
(104, '2025-10-18', 14),
(105, '2025-10-06', 15),
(106, '2025-07-30', 16),
(107, '2025-08-21', 17),
(108, '2025-10-02', 18),
(109, '2025-09-23', 19),
(110, '2025-08-24', 20),
(111, '2025-07-01', 21),
(112, '2025-08-22', 22),
(113, '2025-09-03', 23),
(114, '2025-10-04', 24),
(115, '2025-10-05', 25);
/*!40000 ALTER TABLE `application` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for `delivery_desk`
--
DROP TABLE IF EXISTS `delivery_desk`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `delivery_desk` (
 `ticket_id` int unsigned NOT NULL,
 `inv_number` int unsigned NOT NULL,
 `given_date` date DEFAULT NULL,
 `final_date` date DEFAULT NULL,
 `promissed_date` date DEFAULT NULL,
 KEY `fr_ticket`(`ticket_id`),
 CONSTRAINT `fr_ticket` FOREIGN KEY(`ticket_id`) REFERENCES `ticket` (`ticket_id`) ON DELETE CASCADE ON UPDATE CASCADE,
 KEY `fr_inv_number`(`inv_number`),
 CONSTRAINT `fr_inv_number` FOREIGN KEY (`inv_number`) REFERENCES `inventory_number` (`inv_number`)  ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for `delivery_desk`
--

LOCK TABLES `delivery_desk` WRITE;
/*!40000 ALTER TABLE `delivery_desk` DISABLE KEYS */;
INSERT INTO `delivery_desk` VALUES
(101, 32, '2025-09-25', '2026-03-25', '2025-12-28'),
(102, 4, '2025-09-05', '2026-03-05', '2025-10-20'),
(103, 1, '2025-10-07', '2026-04-07', '2025-10-30'),
(104, 14, '2025-08-08', '2026-02-08', '2026-01-09'),
(105, 10, '2025-07-29', '2026-01-29', '2025-10-01'),
(106, 2, '2025-07-30', '2026-01-03', '2025-08-23'),
(107, 8, '2025-08-21', '2026-02-21', '2025-08-30'),
(108, 3, '2025-10-02', '2026-04-02', '2025-11-09'), 
(109, 6, '2025-09-23', '2026-03-23', '2025-10-01'),
(110, 5, '2025-08-24', '2026-02-24', '2026-02-24'),
(111, 13, '2025-07-01', '2026-01-03', '2025-08-29'),
(112, 5, '2025-08-22', '2026-02-22', '2026-01-31'),
(113, 9, '2025-09-03', '2026-03-03', '2025-12-04'),
(114, 7, '2025-10-04', '2026-04-04', '2025-11-09'),
(115, 11, '2025-10-05', '2026-04-05', '2026-04-05')
/*!40000 ALTER TABLE `delivery_desk` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
-- trigger when book is given to client
CREATE TRIGGER `trg_delivery_desk` AFTER INSERT ON `delivery_desk` 
FOR EACH ROW BEGIN
UPDATE `book`
SET `location` = `ISSUED`
WHERE `book_id` = (
	SELECT `book_id`
    FROM `inventory_number`
    WHERE `inv_number` = NEW.inv_number
);
END  ;;

DELIMITER ;;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
-- trigger when record is updated
CREATE TRIGGER `trg_delivery_desk_update` AFTER UPDATE ON `delivery_desk` 
FOR EACH ROW BEGIN
IF OLD.promissed_date IS NULL AND NEW.promissed_date IS NOT NULL THEN
UPDATE `book`
SET `location` = `STORAGE`
WHERE `book_id` = (
	SELECT `book_id`
    FROM `inventory_number`
    WHERE `inv_number` = NEW.inv_number
 );
 END IF;
 END;;
 
 DELIMITER ;;
--
-- Dumping events for database 'Library'
--

--
-- Dumping routines for database 'Library'
--

/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;
/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-10-05 18:39:55
-- Dump completed on 2025-10-05 18:47:33
