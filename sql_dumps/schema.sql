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
-- Table structure for table `application`
--

DROP TABLE IF EXISTS `application`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `application` (
  `ticket_id` int unsigned NOT NULL,
  `date` date DEFAULT NULL,
  `book_id` int unsigned NOT NULL,
  KEY `fr_ticket` (`ticket_id`),
  KEY `fr_book` (`book_id`),
  CONSTRAINT `fr_book` FOREIGN KEY (`book_id`) REFERENCES `book` (`book_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fr_ticket` FOREIGN KEY (`ticket_id`) REFERENCES `ticket` (`ticket_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `application`
--

LOCK TABLES `application` WRITE;
/*!40000 ALTER TABLE `application` DISABLE KEYS */;
INSERT INTO `application` VALUES (101,'2025-09-25',1),(102,'2025-09-05',2),(103,'2025-10-07',3),(104,'2025-08-08',4),(105,'2025-07-29',5),(106,'2025-07-10',6),(107,'2025-09-01',7),(108,'2025-10-04',8),(109,'2025-08-24',9),(110,'2025-07-19',10),(101,'2025-09-15',11),(102,'2025-10-06',12),(103,'2025-09-01',13),(104,'2025-10-18',14),(105,'2025-10-06',15),(106,'2025-07-30',16),(107,'2025-08-21',17),(108,'2025-10-02',18),(109,'2025-09-23',19),(110,'2025-08-24',20),(111,'2025-07-01',21),(112,'2025-08-22',22),(113,'2025-09-03',23),(114,'2025-10-04',24),(115,'2025-10-05',25);
/*!40000 ALTER TABLE `application` ENABLE KEYS */;
UNLOCK TABLES;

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
  `udc` varchar(64) NOT NULL,
  PRIMARY KEY (`book_id`),
  KEY `fk_book_genre` (`genre`),
  CONSTRAINT `fk_book_genre` FOREIGN KEY (`genre`) REFERENCES `genre` (`genre_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `ck_book_language` CHECK (((`language` is null) or (replace(lower(`language`),_utf8mb4' ',_utf8mb4'') <> _utf8mb4'russian'))),
  CONSTRAINT `ck_book_language_no_ru` CHECK (((`language` is null) or (replace(lower(`language`),_utf8mb4' ',_utf8mb4'') <> _utf8mb4'russian')))
) ENGINE=InnoDB AUTO_INCREMENT=247 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `book`
--

LOCK TABLES `book` WRITE;
/*!40000 ALTER TABLE `book` DISABLE KEYS */;
INSERT INTO `book` VALUES (1,'Calculus',NULL,'KPI','HALL',1990,'Ukrainian',3,'82.1'),(3,'Book 01','1991-01-15','Press A','HALL',1991,'English',5,'74.7(031)'),(4,'Book 02','1992-02-15','Press B','STORAGE',1992,'Ukrainian',6,'72.4.6'),(5,'Book 03','1993-03-15','Press C','ISSUED',1993,'Polish',10,'33.5(477)(031)'),(6,'Book 04','1994-04-15','Press D','HALL',1994,'English',12,'004.6'),(7,'Book 05','1995-05-15','Press E','STORAGE',1995,'Ukrainian',1,'821.9'),(8,'Book 06','1996-06-15','Press F','ISSUED',1996,'English',3,'34\"21\"'),(9,'Book 07','1997-07-15','Press G','HALL',1997,'Polish',5,'82.8'),(10,'Book 08','1998-08-15','Press H','STORAGE',1998,'English',6,'004.1(410)'),(11,'Book 09','1999-09-15','Press I','ISSUED',1999,'Ukrainian',10,'004.1(084.3)'),(12,'Book 10','2000-10-15','Press J','HALL',2000,'English',12,'72(075.8)'),(13,'Book 11','2001-01-10','Press K','STORAGE',2001,'Ukrainian',1,'94.9(430)\"20\"'),(14,'Book 12','2002-02-10','Press L','ISSUED',2002,'English',3,'02.4\"18\"'),(15,'Book 13','2003-03-10','Press M','HALL',2003,'Polish',5,'821.2.8(44)'),(16,'Book 14','2004-04-10','Press N','STORAGE',2004,'English',6,'33.3(031)\"17\"'),(17,'Book 15','2005-05-10','Press O','ISSUED',2005,'Ukrainian',10,'34(430)'),(18,'Book 16','2006-06-10','Press P','HALL',2006,'English',12,'004(44)\"19\"'),(19,'Book 17','2007-07-10','Press Q','STORAGE',2007,'Polish',1,'82'),(20,'Book 18','2008-08-10','Press R','ISSUED',2008,'English',3,'02.3(084.3)'),(21,'Book 19','2009-09-10','Press S','HALL',2009,'Ukrainian',5,'94.4(410)\"17\"'),(22,'Book 20','2010-10-10','Press T','STORAGE',2010,'English',6,'02.2.1(477)(075.8)'),(23,'Book 21','1991-11-01','Press U','ISSUED',1991,'English',10,'61.9(430)'),(24,'Book 22','1992-12-01','Press V','HALL',1992,'Ukrainian',12,'34.7\"19\"'),(25,'Book 23','1993-01-20','Press W','STORAGE',1993,'English',1,'51.1'),(26,'Book 24','1994-02-20','Press X','ISSUED',1994,'Polish',3,'81.8.2(410)\"18\"'),(27,'Book 25','1995-03-20','Press Y','HALL',1995,'English',5,'61.8.7(73)'),(28,'Book 26','1996-04-20','Press Z','STORAGE',1996,'Ukrainian',6,'51.2'),(29,'Book 27','1997-05-20','Press AA','ISSUED',1997,'English',10,'61.3'),(30,'Book 28','1998-06-20','Press AB','HALL',1998,'Polish',12,'51(477)(075.7)\"17\"'),(31,'Book 29','1999-07-20','Press AC','STORAGE',1999,'English',1,'81.9'),(32,'Book 30','2000-08-20','Press AD','ISSUED',2000,'Ukrainian',3,'72(430)'),(36,'Generated Book 001','1950-01-01','Publisher 01','STORAGE',1950,'English',1,'02.9'),(37,'Generated Book 002','1951-01-02','Publisher 02','HALL',1951,'Ukrainian',2,'94'),(38,'Generated Book 003','1952-01-03','Publisher 03','ISSUED',1952,'Polish',3,'82.2(477)(031)'),(39,'Generated Book 004','1953-01-04','Publisher 04','STORAGE',1953,'German',4,'33(477)'),(40,'Generated Book 005','1954-01-05','Publisher 05','HALL',1954,'French',5,'81.1(477)'),(41,'Generated Book 006','1955-01-06','Publisher 06','ISSUED',1955,'Spanish',6,'61.1(084.3)'),(42,'Generated Book 007','1956-01-07','Publisher 07','STORAGE',1956,'Italian',7,'51.7(73)'),(43,'Generated Book 008','1957-01-08','Publisher 08','HALL',1957,'Portuguese',8,'02.3.4'),(44,'Generated Book 009','1958-01-09','Publisher 09','ISSUED',1958,'Dutch',9,'82.5(084.3)'),(45,'Generated Book 010','1959-01-10','Publisher 10','STORAGE',1959,'Czech',10,'74.5(73)\"20\"'),(46,'Generated Book 011','1960-01-11','Publisher 11','HALL',1960,'English',11,'74.9'),(47,'Generated Book 012','1961-01-12','Publisher 12','ISSUED',1961,'Ukrainian',12,'82.8.9(44)\"19\"'),(48,'Generated Book 013','1962-01-13','Publisher 13','STORAGE',1962,'Polish',13,'02.6(410)\"18\"'),(49,'Generated Book 014','1963-01-14','Publisher 14','HALL',1963,'German',14,'82.1.5(430)'),(50,'Generated Book 015','1964-01-15','Publisher 15','ISSUED',1964,'French',15,'34.3(44)(075.7)'),(51,'Generated Book 016','1965-01-16','Publisher 16','STORAGE',1965,'Spanish',16,'82.1.4\"18\"'),(52,'Generated Book 017','1966-01-17','Publisher 17','HALL',1966,'Italian',17,'33.5.9(410)(075.7)'),(53,'Generated Book 018','1967-01-18','Publisher 18','ISSUED',1967,'Portuguese',18,'94.2(430)'),(54,'Generated Book 019','1968-01-19','Publisher 19','STORAGE',1968,'Dutch',19,'34(410)'),(55,'Generated Book 020','1969-01-20','Publisher 20','HALL',1969,'Czech',20,'82.3(477)'),(56,'Generated Book 021','1970-01-21','Publisher 01','ISSUED',1970,'English',21,'02.6'),(57,'Generated Book 022','1971-01-22','Publisher 02','STORAGE',1971,'Ukrainian',22,'72.4'),(58,'Generated Book 023','1972-01-23','Publisher 03','HALL',1972,'Polish',23,'81.1'),(59,'Generated Book 024','1973-01-24','Publisher 04','ISSUED',1973,'German',24,'821.9(430)(031)'),(60,'Generated Book 025','1974-01-25','Publisher 05','STORAGE',1974,'French',25,'61.8(031)\"18\"'),(61,'Generated Book 026','1975-01-26','Publisher 06','HALL',1975,'Spanish',26,'02.9(430)\"20\"'),(62,'Generated Book 027','1976-01-27','Publisher 07','ISSUED',1976,'Italian',27,'81.3.4(73)'),(63,'Generated Book 028','1977-01-28','Publisher 08','STORAGE',1977,'Portuguese',28,'81.8\"18\"'),(64,'Generated Book 029','1978-01-29','Publisher 09','HALL',1978,'Dutch',29,'94.7(44)'),(65,'Generated Book 030','1979-01-30','Publisher 10','ISSUED',1979,'Czech',30,'81.2(410)'),(66,'Generated Book 031','1980-01-31','Publisher 11','STORAGE',1980,'English',1,'004.7(73)(031)'),(67,'Generated Book 032','1981-02-01','Publisher 12','HALL',1981,'Ukrainian',2,'74.8(73)\"21\"'),(68,'Generated Book 033','1982-02-02','Publisher 13','ISSUED',1982,'Polish',3,'004.6.2(44)'),(69,'Generated Book 034','1983-02-03','Publisher 14','STORAGE',1983,'German',4,'821.4.7(430)(031)'),(70,'Generated Book 035','1984-02-04','Publisher 15','HALL',1984,'French',5,'51.8(477)(075.7)\"18\"'),(71,'Generated Book 036','1985-02-05','Publisher 16','ISSUED',1985,'Spanish',6,'34.6\"18\"'),(72,'Generated Book 037','1986-02-06','Publisher 17','STORAGE',1986,'Italian',7,'02.5(44)'),(73,'Generated Book 038','1987-02-07','Publisher 18','HALL',1987,'Portuguese',8,'33.5'),(74,'Generated Book 039','1988-02-08','Publisher 19','ISSUED',1988,'Dutch',9,'61(73)(075.7)\"18\"'),(75,'Generated Book 040','1989-02-09','Publisher 20','STORAGE',1989,'Czech',10,'61.2(73)\"19\"'),(76,'Generated Book 041','1990-02-10','Publisher 01','HALL',1990,'English',11,'81.5'),(77,'Generated Book 042','1991-02-11','Publisher 02','ISSUED',1991,'Ukrainian',12,'51.8(73)'),(78,'Generated Book 043','1992-02-12','Publisher 03','STORAGE',1992,'Polish',13,'81.6.6(410)'),(79,'Generated Book 044','1993-02-13','Publisher 04','HALL',1993,'German',14,'74.7(410)\"17\"'),(80,'Generated Book 045','1994-02-14','Publisher 05','ISSUED',1994,'French',15,'821.3(430)\"20\"'),(81,'Generated Book 046','1995-02-15','Publisher 06','STORAGE',1995,'Spanish',16,'51.1'),(82,'Generated Book 047','1996-02-16','Publisher 07','HALL',1996,'Italian',17,'02.4.2'),(83,'Generated Book 048','1997-02-17','Publisher 08','ISSUED',1997,'Portuguese',18,'81.9(084.3)'),(84,'Generated Book 049','1998-02-18','Publisher 09','STORAGE',1998,'Dutch',19,'34.4(410)'),(85,'Generated Book 050','1999-02-19','Publisher 10','HALL',1999,'Czech',20,'94(430)'),(86,'Generated Book 051','2000-02-20','Publisher 11','ISSUED',2000,'English',21,'02.9(44)'),(87,'Generated Book 052','2001-02-21','Publisher 12','STORAGE',2001,'Ukrainian',22,'94\"21\"'),(88,'Generated Book 053','2002-02-22','Publisher 13','HALL',2002,'Polish',23,'61.1(430)(084.3)'),(89,'Generated Book 054','2003-02-23','Publisher 14','ISSUED',2003,'German',24,'004.7.4(031)\"18\"'),(90,'Generated Book 055','2004-02-24','Publisher 15','STORAGE',2004,'French',25,'94.1\"18\"'),(91,'Generated Book 056','2005-02-25','Publisher 16','HALL',2005,'Spanish',26,'821.2'),(92,'Generated Book 057','2006-02-26','Publisher 17','ISSUED',2006,'Italian',27,'33.5(410)'),(93,'Generated Book 058','2007-02-27','Publisher 18','STORAGE',2007,'Portuguese',28,'94.6.1(075.8)'),(94,'Generated Book 059','2008-02-28','Publisher 19','HALL',2008,'Dutch',29,'94.7'),(95,'Generated Book 060','2009-03-01','Publisher 20','ISSUED',2009,'Czech',30,'821.2(410)(031)'),(96,'Generated Book 061','2010-03-02','Publisher 01','STORAGE',2010,'English',1,'81(075.7)'),(97,'Generated Book 062','2011-03-03','Publisher 02','HALL',2011,'Ukrainian',2,'34.5.4'),(98,'Generated Book 063','2012-03-03','Publisher 03','ISSUED',2012,'Polish',3,'94.6(031)'),(99,'Generated Book 064','2013-03-05','Publisher 04','STORAGE',2013,'German',4,'74.1.5(73)\"18\"'),(100,'Generated Book 065','2014-03-06','Publisher 05','HALL',2014,'French',5,'74.2.1(73)(031)\"19\"'),(101,'Generated Book 066','2015-03-07','Publisher 06','ISSUED',2015,'Spanish',6,'51.6(430)'),(102,'Generated Book 067','2016-03-07','Publisher 07','STORAGE',2016,'Italian',7,'81.9(075.8)\"17\"'),(103,'Generated Book 068','2017-03-09','Publisher 08','HALL',2017,'Portuguese',8,'51.7\"19\"'),(104,'Generated Book 069','2018-03-10','Publisher 09','ISSUED',2018,'Dutch',9,'74.4(44)'),(105,'Generated Book 070','2019-03-11','Publisher 10','STORAGE',2019,'Czech',10,'33.8.6(084.3)'),(106,'Generated Book 071','2020-03-11','Publisher 11','HALL',2020,'English',11,'74.2.8(73)(084.3)'),(107,'Generated Book 072','2021-03-13','Publisher 12','ISSUED',2021,'Ukrainian',12,'004.4'),(108,'Generated Book 073','2022-03-14','Publisher 13','STORAGE',2022,'Polish',13,'61.9(075.7)'),(109,'Generated Book 074','2023-03-15','Publisher 14','HALL',2023,'German',14,'02.9.6(075.7)'),(110,'Generated Book 075','2024-03-15','Publisher 15','ISSUED',2024,'French',15,'51'),(111,'Generated Book 076','2025-03-17','Publisher 16','STORAGE',2025,'Spanish',16,'74(430)'),(112,'Generated Book 077','1950-03-18','Publisher 17','HALL',1950,'Italian',17,'004(477)(075.8)'),(113,'Generated Book 078','1951-03-19','Publisher 18','ISSUED',1951,'Portuguese',18,'82.1.3(477)'),(114,'Generated Book 079','1952-03-19','Publisher 19','STORAGE',1952,'Dutch',19,'51(075.8)\"18\"'),(115,'Generated Book 080','1953-03-21','Publisher 20','HALL',1953,'Czech',20,'61.8.3(477)'),(116,'Generated Book 081','1954-03-22','Publisher 01','ISSUED',1954,'English',21,'821.1'),(117,'Generated Book 082','1955-03-23','Publisher 02','STORAGE',1955,'Ukrainian',22,'02.7(075.8)'),(118,'Generated Book 083','1956-03-23','Publisher 03','HALL',1956,'Polish',23,'34.6.4(031)'),(119,'Generated Book 084','1957-03-25','Publisher 04','ISSUED',1957,'German',24,'02.2'),(120,'Generated Book 085','1958-03-26','Publisher 05','STORAGE',1958,'French',25,'94.6(410)'),(121,'Generated Book 086','1959-03-27','Publisher 06','HALL',1959,'Spanish',26,'004.3(44)(075.7)'),(122,'Generated Book 087','1960-03-27','Publisher 07','ISSUED',1960,'Italian',27,'81.3'),(123,'Generated Book 088','1961-03-29','Publisher 08','STORAGE',1961,'Portuguese',28,'82.1(73)(075.8)'),(124,'Generated Book 089','1962-03-30','Publisher 09','HALL',1962,'Dutch',29,'74(73)'),(125,'Generated Book 090','1963-03-31','Publisher 10','ISSUED',1963,'Czech',30,'81.2(44)'),(126,'Generated Book 091','1964-03-31','Publisher 11','STORAGE',1964,'English',1,'81.7(075.7)'),(127,'Generated Book 092','1965-04-02','Publisher 12','HALL',1965,'Ukrainian',2,'51.9(73)'),(128,'Generated Book 093','1966-04-03','Publisher 13','ISSUED',1966,'Polish',3,'02.2(477)'),(129,'Generated Book 094','1967-04-04','Publisher 14','STORAGE',1967,'German',4,'33.3(031)'),(130,'Generated Book 095','1968-04-04','Publisher 15','HALL',1968,'French',5,'61.6.2(430)(031)'),(131,'Generated Book 096','1969-04-06','Publisher 16','ISSUED',1969,'Spanish',6,'821.3(031)'),(132,'Generated Book 097','1970-04-07','Publisher 17','STORAGE',1970,'Italian',7,'61(430)(084.3)'),(133,'Generated Book 098','1971-04-08','Publisher 18','HALL',1971,'Portuguese',8,'004.4(477)'),(134,'Generated Book 099','1972-04-08','Publisher 19','ISSUED',1972,'Dutch',9,'34.6(430)\"19\"'),(135,'Generated Book 100','1973-04-10','Publisher 20','STORAGE',1973,'Czech',10,'72.9.1'),(136,'Generated Book 101','1974-04-11','Publisher 01','HALL',1974,'English',11,'51.5.6(410)(075.7)'),(137,'Generated Book 102','1975-04-12','Publisher 02','ISSUED',1975,'Ukrainian',12,'61.6(73)\"19\"'),(138,'Generated Book 103','1976-04-12','Publisher 03','STORAGE',1976,'Polish',13,'004.5'),(139,'Generated Book 104','1977-04-14','Publisher 04','HALL',1977,'German',14,'82.1(075.8)'),(140,'Generated Book 105','1978-04-15','Publisher 05','ISSUED',1978,'French',15,'51(477)'),(141,'Generated Book 106','1979-04-16','Publisher 06','STORAGE',1979,'Spanish',16,'821.4(73)'),(142,'Generated Book 107','1980-04-16','Publisher 07','HALL',1980,'Italian',17,'34'),(143,'Generated Book 108','1981-04-18','Publisher 08','ISSUED',1981,'Portuguese',18,'004(075.7)'),(144,'Generated Book 109','1982-04-19','Publisher 09','STORAGE',1982,'Dutch',19,'34.1'),(145,'Generated Book 110','1983-04-20','Publisher 10','HALL',1983,'Czech',20,'34.9.5(73)(031)'),(146,'Generated Book 111','1984-04-20','Publisher 11','ISSUED',1984,'English',21,'82.6(73)'),(147,'Generated Book 112','1985-04-22','Publisher 12','STORAGE',1985,'Ukrainian',22,'33.9(430)'),(148,'Generated Book 113','1986-04-23','Publisher 13','HALL',1986,'Polish',23,'72.7(477)(075.7)\"19\"'),(149,'Generated Book 114','1987-04-24','Publisher 14','ISSUED',1987,'German',24,'74.9(031)'),(150,'Generated Book 115','1988-04-24','Publisher 15','STORAGE',1988,'French',25,'72(410)(075.8)'),(151,'Generated Book 116','1989-04-26','Publisher 16','HALL',1989,'Spanish',26,'61(44)'),(152,'Generated Book 117','1990-04-27','Publisher 17','ISSUED',1990,'Italian',27,'51(477)'),(153,'Generated Book 118','1991-04-28','Publisher 18','STORAGE',1991,'Portuguese',28,'02.2(084.3)'),(154,'Generated Book 119','1992-04-28','Publisher 19','HALL',1992,'Dutch',29,'61.1.2(075.7)'),(155,'Generated Book 120','1993-04-30','Publisher 20','ISSUED',1993,'Czech',30,'33.4.1(410)'),(156,'Generated Book 121','1994-05-01','Publisher 01','STORAGE',1994,'English',1,'004.3.1'),(157,'Generated Book 122','1995-05-02','Publisher 02','HALL',1995,'Ukrainian',2,'81.5(410)(031)\"18\"'),(158,'Generated Book 123','1996-05-02','Publisher 03','ISSUED',1996,'Polish',3,'82.4(075.7)'),(159,'Generated Book 124','1997-05-04','Publisher 04','STORAGE',1997,'German',4,'821.5'),(160,'Generated Book 125','1998-05-05','Publisher 05','HALL',1998,'French',5,'004.6(73)(084.3)'),(161,'Generated Book 126','1999-05-06','Publisher 06','ISSUED',1999,'Spanish',6,'82.9(031)'),(162,'Generated Book 127','2000-05-06','Publisher 07','STORAGE',2000,'Italian',7,'74.6'),(163,'Generated Book 128','2001-05-08','Publisher 08','HALL',2001,'Portuguese',8,'74'),(164,'Generated Book 129','2002-05-09','Publisher 09','ISSUED',2002,'Dutch',9,'61.1'),(165,'Generated Book 130','2003-05-10','Publisher 10','STORAGE',2003,'Czech',10,'004.3.6(410)'),(166,'Generated Book 131','2004-05-10','Publisher 11','HALL',2004,'English',11,'94.2'),(167,'Generated Book 132','2005-05-12','Publisher 12','ISSUED',2005,'Ukrainian',12,'82.1.3(73)'),(168,'Generated Book 133','2006-05-13','Publisher 13','STORAGE',2006,'Polish',13,'82.7.4(430)'),(169,'Generated Book 134','2007-05-14','Publisher 14','HALL',2007,'German',14,'61(084.3)'),(170,'Generated Book 135','2008-05-14','Publisher 15','ISSUED',2008,'French',15,'51.4(73)(031)'),(171,'Generated Book 136','2009-05-16','Publisher 16','STORAGE',2009,'Spanish',16,'94(031)\"20\"'),(172,'Generated Book 137','2010-05-17','Publisher 17','HALL',2010,'Italian',17,'34.9(44)(075.7)'),(173,'Generated Book 138','2011-05-18','Publisher 18','ISSUED',2011,'Portuguese',18,'82.4(73)\"20\"'),(174,'Generated Book 139','2012-05-18','Publisher 19','STORAGE',2012,'Dutch',19,'34.2.3(075.8)'),(175,'Generated Book 140','2013-05-20','Publisher 20','HALL',2013,'Czech',20,'94.1.3(075.7)'),(176,'Generated Book 141','2014-05-21','Publisher 01','ISSUED',2014,'English',21,'33.4.5'),(177,'Generated Book 142','2015-05-22','Publisher 02','STORAGE',2015,'Ukrainian',22,'004.8.2(031)'),(178,'Generated Book 143','2016-05-22','Publisher 03','HALL',2016,'Polish',23,'94(410)\"18\"'),(179,'Generated Book 144','2017-05-24','Publisher 04','ISSUED',2017,'German',24,'82.2.9(477)'),(180,'Generated Book 145','2018-05-25','Publisher 05','STORAGE',2018,'French',25,'94\"18\"'),(181,'Generated Book 146','2019-05-26','Publisher 06','HALL',2019,'Spanish',26,'82.6(410)'),(182,'Generated Book 147','2020-05-26','Publisher 07','ISSUED',2020,'Italian',27,'51.8.1'),(183,'Generated Book 148','2021-05-28','Publisher 08','STORAGE',2021,'Portuguese',28,'72.6.9(430)(031)'),(184,'Generated Book 149','2022-05-29','Publisher 09','HALL',2022,'Dutch',29,'004.4(031)'),(185,'Generated Book 150','2023-05-30','Publisher 10','ISSUED',2023,'Czech',30,'81.4.8'),(186,'Generated Book 151','2024-05-30','Publisher 11','STORAGE',2024,'English',1,'81.2(477)'),(187,'Generated Book 152','2025-06-01','Publisher 12','HALL',2025,'Ukrainian',2,'74.3(075.8)'),(188,'Generated Book 153','1950-06-02','Publisher 13','ISSUED',1950,'Polish',3,'61.7(73)'),(189,'Generated Book 154','1951-06-03','Publisher 14','STORAGE',1951,'German',4,'33.8(430)'),(190,'Generated Book 155','1952-06-03','Publisher 15','HALL',1952,'French',5,'33.9(430)(031)'),(191,'Generated Book 156','1953-06-05','Publisher 16','ISSUED',1953,'Spanish',6,'61.8(075.8)\"21\"'),(192,'Generated Book 157','1954-06-06','Publisher 17','STORAGE',1954,'Italian',7,'821(44)'),(193,'Generated Book 158','1955-06-07','Publisher 18','HALL',1955,'Portuguese',8,'02.7(73)\"21\"'),(194,'Generated Book 159','1956-06-07','Publisher 19','ISSUED',1956,'Dutch',9,'61.5.7(075.7)'),(195,'Generated Book 160','1957-06-09','Publisher 20','STORAGE',1957,'Czech',10,'94.6(075.8)'),(196,'Generated Book 161','1958-06-10','Publisher 01','HALL',1958,'English',11,'61.1(477)'),(197,'Generated Book 162','1959-06-11','Publisher 02','ISSUED',1959,'Ukrainian',12,'004.2'),(198,'Generated Book 163','1960-06-11','Publisher 03','STORAGE',1960,'Polish',13,'33.2.1(430)\"17\"'),(199,'Generated Book 164','1961-06-13','Publisher 04','HALL',1961,'German',14,'72.2(73)(075.7)'),(200,'Generated Book 165','1962-06-14','Publisher 05','ISSUED',1962,'French',15,'51.9'),(201,'Generated Book 166','1963-06-15','Publisher 06','STORAGE',1963,'Spanish',16,'004.6\"20\"'),(202,'Generated Book 167','1964-06-15','Publisher 07','HALL',1964,'Italian',17,'74.1(430)'),(203,'Generated Book 168','1965-06-17','Publisher 08','ISSUED',1965,'Portuguese',18,'82.4.5'),(204,'Generated Book 169','1966-06-18','Publisher 09','STORAGE',1966,'Dutch',19,'94.2.1(44)'),(205,'Generated Book 170','1967-06-19','Publisher 10','HALL',1967,'Czech',20,'34.6(44)'),(206,'Generated Book 171','1968-06-19','Publisher 11','ISSUED',1968,'English',21,'004'),(207,'Generated Book 172','1969-06-21','Publisher 12','STORAGE',1969,'Ukrainian',22,'81.2\"17\"'),(208,'Generated Book 173','1970-06-22','Publisher 13','HALL',1970,'Polish',23,'004'),(209,'Generated Book 174','1971-06-23','Publisher 14','ISSUED',1971,'German',24,'61.6(430)(084.3)'),(210,'Generated Book 175','1972-06-23','Publisher 15','STORAGE',1972,'French',25,'94\"21\"'),(211,'Generated Book 176','1973-06-25','Publisher 16','HALL',1973,'Spanish',26,'02.4(430)\"19\"'),(212,'Generated Book 177','1974-06-26','Publisher 17','ISSUED',1974,'Italian',27,'33\"17\"'),(213,'Generated Book 178','1975-06-27','Publisher 18','STORAGE',1975,'Portuguese',28,'72.3(477)'),(214,'Generated Book 179','1976-06-27','Publisher 19','HALL',1976,'Dutch',29,'82.6.9(73)'),(215,'Generated Book 180','1977-06-29','Publisher 20','ISSUED',1977,'Czech',30,'74.9(410)(075.7)'),(216,'Generated Book 181','1978-06-30','Publisher 01','STORAGE',1978,'English',1,'61.9.6(430)(075.7)'),(217,'Generated Book 182','1979-07-01','Publisher 02','HALL',1979,'Ukrainian',2,'72.1(44)'),(218,'Generated Book 183','1980-07-01','Publisher 03','ISSUED',1980,'Polish',3,'004.1(73)'),(219,'Generated Book 184','1981-07-03','Publisher 04','STORAGE',1981,'German',4,'81.1.4(410)(075.7)'),(220,'Generated Book 185','1982-07-04','Publisher 05','HALL',1982,'French',5,'51.7\"19\"'),(221,'Generated Book 186','1983-07-05','Publisher 06','ISSUED',1983,'Spanish',6,'33'),(222,'Generated Book 187','1984-07-05','Publisher 07','STORAGE',1984,'Italian',7,'02(031)'),(223,'Generated Book 188','1985-07-07','Publisher 08','HALL',1985,'Portuguese',8,'02.6'),(224,'Generated Book 189','1986-07-08','Publisher 09','ISSUED',1986,'Dutch',9,'51.7'),(225,'Generated Book 190','1987-07-09','Publisher 10','STORAGE',1987,'Czech',10,'61.5(410)\"17\"'),(226,'Generated Book 191','1988-07-09','Publisher 11','HALL',1988,'English',11,'51.6(075.8)'),(227,'Generated Book 192','1989-07-11','Publisher 12','ISSUED',1989,'Ukrainian',12,'33.4(430)\"19\"'),(228,'Generated Book 193','1990-07-12','Publisher 13','STORAGE',1990,'Polish',13,'74.3(44)'),(229,'Generated Book 194','1991-07-13','Publisher 14','HALL',1991,'German',14,'821.6(430)(075.7)\"18\"'),(230,'Generated Book 195','1992-07-13','Publisher 15','ISSUED',1992,'French',15,'72(410)(031)'),(231,'Generated Book 196','1993-07-15','Publisher 16','STORAGE',1993,'Spanish',16,'82.1.9(075.7)'),(232,'Generated Book 197','1994-07-16','Publisher 17','HALL',1994,'Italian',17,'004.6(031)\"21\"'),(233,'Generated Book 198','1995-07-17','Publisher 18','ISSUED',1995,'Portuguese',18,'02(430)\"19\"'),(234,'Generated Book 199','1996-07-17','Publisher 19','STORAGE',1996,'Dutch',19,'33.1(410)'),(235,'Generated Book 200','1997-07-19','Publisher 20','HALL',1997,'Czech',20,'61(430)\"20\"'),(236,'Hell',NULL,NULL,'HALL',NULL,NULL,11,'821.7(73)(075.7)\"17\"'),(237,'Hell',NULL,NULL,'HALL',NULL,NULL,16,'94.8.8(031)'),(238,'ewqfwqfefwqwfqwf',NULL,NULL,'ISSUED',NULL,NULL,18,'51.4.4(44)(075.8)'),(239,'ewqfwqfefwqwfqwf',NULL,NULL,'ISSUED',NULL,NULL,18,'72.5(44)'),(240,'ewqfwqfefwqwfqwf',NULL,NULL,'ISSUED',NULL,NULL,18,'34.7(477)'),(241,'wefgvewfgwerg',NULL,NULL,'STORAGE',NULL,NULL,16,'02.6.8(477)'),(242,'Vladimirov',NULL,NULL,'ISSUED',NULL,NULL,30,'02(44)'),(243,'wfieqowiefh',NULL,NULL,'HALL',NULL,NULL,16,'33.2'),(245,'QQQ','1920-01-01','QQQ','STORAGE',2025,'QQQ',16,'02.5(075.8)\"21\"'),(246,'TTT','1000-10-10','TTT','STORAGE',1990,'TTT',16,'TTT');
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
INSERT INTO `book_author` VALUES (1,1),(236,1),(237,1),(1,2),(236,2),(237,2),(242,2),(3,3),(4,4),(243,4),(245,4),(5,5),(241,5),(245,5),(6,6),(238,6),(239,6),(240,6),(245,6),(7,7),(245,7),(8,8),(245,8),(246,8),(9,9),(245,9),(246,9),(10,10),(246,10),(11,11),(245,11),(12,12),(245,12),(13,13),(14,14),(15,15),(16,16),(17,17),(18,18),(19,19),(20,20),(21,21),(22,22),(23,23),(24,24),(25,25),(26,26),(27,27),(28,28),(29,29),(30,30),(31,31),(32,32);
/*!40000 ALTER TABLE `book_author` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `delivery_desk`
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
  KEY `fr_ticket` (`ticket_id`),
  KEY `fr_inv_number` (`inv_number`),
  CONSTRAINT `fr_dticket` FOREIGN KEY (`ticket_id`) REFERENCES `ticket` (`ticket_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fr_inv_number` FOREIGN KEY (`inv_number`) REFERENCES `inventory_number` (`inv_number`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `delivery_desk`
--

LOCK TABLES `delivery_desk` WRITE;
/*!40000 ALTER TABLE `delivery_desk` DISABLE KEYS */;
INSERT INTO `delivery_desk` VALUES (101,32,'2025-09-25','2026-03-25','2025-12-28'),(102,4,'2025-09-05','2026-03-05','2025-10-20'),(103,1,'2025-10-07','2026-04-07','2025-10-30'),(104,14,'2025-08-08','2026-02-08','2026-01-09'),(105,10,'2025-07-29','2026-01-29','2025-10-01'),(106,2,'2025-07-30','2026-01-03','2025-08-23'),(107,8,'2025-08-21','2026-02-21','2025-08-30'),(108,3,'2025-10-02','2026-04-02','2025-11-09'),(109,6,'2025-09-23','2026-03-23','2025-10-01'),(110,5,'2025-08-24','2026-02-24','2026-02-24'),(111,13,'2025-07-01','2026-01-03','2025-08-29'),(112,5,'2025-08-22','2026-02-22','2026-01-31'),(113,9,'2025-09-03','2026-03-03','2025-12-04'),(114,7,'2025-10-04','2026-04-04','2025-11-09'),(115,11,'2025-10-05','2026-04-05','2026-04-05');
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_delivery_desk` AFTER INSERT ON `delivery_desk` FOR EACH ROW UPDATE book
  SET location = 'ISSUED'
  WHERE book_id = (
    SELECT book_id FROM inventory_number WHERE inv_number = NEW.inv_number
  ) */;;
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_delivery_desk_update` AFTER UPDATE ON `delivery_desk` FOR EACH ROW UPDATE book
  SET location = 'STORAGE'
  WHERE (OLD.promissed_date IS NULL AND NEW.promissed_date IS NOT NULL)
    AND book_id = (
      SELECT book_id FROM inventory_number WHERE inv_number = NEW.inv_number
    ) */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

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
INSERT INTO `genre` VALUES (1,'Speculative'),(2,'Fantasy'),(3,'Mystery/Crime'),(4,'Thriller'),(5,'Romance'),(6,'Horror'),(7,'Historical'),(8,'Biography'),(9,'Autobiography'),(10,'Kids/YA & Literature'),(11,'Children'),(12,'Non-Fiction'),(13,'Poetry'),(14,'Drama'),(15,'Classic'),(16,'Adventure'),(17,'Crime'),(18,'Detective'),(19,'Dystopian'),(20,'Post-Apocalyptic'),(21,'Cyberpunk'),(22,'Steampunk'),(23,'Space Opera'),(24,'High Fantasy'),(25,'Urban Fantasy'),(26,'Magical Realism'),(27,'Philosophy'),(28,'Self-Help'),(29,'Travel'),(30,'Humor');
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
) ENGINE=InnoDB AUTO_INCREMENT=62 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inventory_number`
--

LOCK TABLES `inventory_number` WRITE;
/*!40000 ALTER TABLE `inventory_number` DISABLE KEYS */;
INSERT INTO `inventory_number` VALUES (1,1),(1,32),(3,2),(4,3),(5,4),(6,5),(7,6),(8,7),(9,8),(10,9),(11,10),(12,11),(13,12),(14,13),(15,14),(16,15),(17,16),(18,17),(19,18),(20,19),(21,20),(22,21),(23,22),(24,23),(25,24),(26,25),(27,26),(28,27),(29,28),(30,29),(31,30),(32,31),(245,33),(245,34),(245,35),(245,36),(245,37),(245,38),(245,39),(245,40),(245,41),(245,42),(245,43),(245,44),(246,45),(246,46),(246,47),(246,48),(246,49),(246,50),(246,51),(246,52),(246,53),(246,54),(246,55),(246,56),(246,57),(246,58),(246,59),(246,60),(246,61);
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
  `name_patronimic` varchar(255) NOT NULL,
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
INSERT INTO `ticket` VALUES (101,'Makarovich','Andriy Petrovich','10 Oak Ave, Kyiv','+380501112233','2000-01-15','2023-01-10'),(102,'Lava','Yana Andriyvna','25 Pine St, Kyiv','+380674445566','1985-03-20','2023-01-12'),(103,'Qistova','Yana Muhaylivna','5 Elm Rd, Kyiv','+380937778899','2002-07-01','2024-01-15'),(104,'Korolenko','Vadum Ivanovuch','30 Maple Ln, Kyiv','+380661234567','1988-11-10','2024-01-18'),(105,'Babenko','Sofi Henadiyvna','1 Birch Pl, Kyiv','+380979876543','1995-04-05','2024-01-20'),(106,'Skot','Petro Olexiovich','15 Cedar Blvd, Kyiv','+380632345678','1980-09-22','2024-01-22'),(107,'Samoilov','David Alexandrovich','8 Poplar Way, Kyiv','+380958765432','1993-02-28','2024-01-25'),(108,'Symonenko','Helen Antonivna','2 Walnut Dr, Kyiv','+380683456789','2005-06-12','2025-01-28'),(109,'Tsarenko','Valeria Valeriyvna','50 Spruce Ct, Kyiv','+380991122334','1998-10-03','2025-01-30'),(110,'Kinets','Svitlana Vitaliyvna','7 Willow Ave, Kyiv','+380509988776','2003-12-18','2025-02-01'),(111,'Dyuck','Andriy Ivanovich','33 Elm St, Kyiv','+380671231234','2003-05-11','2025-02-03'),(112,'Shevchenko','Marya Anatoliyvna','42 Pine Ave, Kyiv','+380934564567','1994-08-25','2025-02-05'),(113,'Borisova','Hanna Vadimovna','12 Oak Rd, Kyiv','+380667897890','2006-01-30','2025-02-07'),(114,'Hlib','Yelizaveta Vitaliyvna','18 Maple St, Kyiv','+380971231234','1979-07-07','2025-02-09'),(115,'Karpenko','Sergiy Simonovych','29 Cedar Ln, Kyiv','+380634564567','1996-03-14','2025-02-11');
/*!40000 ALTER TABLE `ticket` ENABLE KEYS */;
UNLOCK TABLES;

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

-- Dump completed on 2025-11-10 13:09:32
