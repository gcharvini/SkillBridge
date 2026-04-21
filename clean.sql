-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: localhost    Database: skillbridge
-- ------------------------------------------------------
-- Server version	8.0.45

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
-- Table structure for table `branch_skill`
--

DROP TABLE IF EXISTS `branch_skill`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `branch_skill` (
  `branch` varchar(50) DEFAULT NULL,
  `skill_id` int DEFAULT NULL,
  KEY `skill_id` (`skill_id`),
  CONSTRAINT `branch_skill_ibfk_1` FOREIGN KEY (`skill_id`) REFERENCES `skill` (`skill_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `branch_skill`
--

LOCK TABLES `branch_skill` WRITE;
/*!40000 ALTER TABLE `branch_skill` DISABLE KEYS */;
INSERT INTO `branch_skill` VALUES ('CSE',1),('CSE',2),('CSE',4),('CSE',8),('CSE',10),('CSE',11),('CSE',12),('CSE',28),('CSE',34),('CSE',35),('CSE',51),('CSE',52),('CSE',54),('CSE',58),('CSE',60),('CSE',61),('CSE',62),('CSE',78),('CSE',84),('CSE',85),('IT',1),('IT',5),('IT',6),('IT',7),('IT',8),('IT',13),('IT',30),('IT',33),('IT',34),('IT',43),('IT',51),('IT',55),('IT',56),('IT',57),('IT',58),('IT',63),('IT',80),('IT',83),('IT',84),('IT',93),('ECE',1),('ECE',3),('ECE',4),('ECE',12),('ECE',33),('ECE',48),('ECE',49),('ECE',50),('ECE',51),('ECE',53),('ECE',54),('ECE',62),('ECE',83),('ECE',98),('ECE',99),('ECE',100),('EEE',1),('EEE',3),('EEE',4),('EEE',12),('EEE',48),('EEE',49),('EEE',51),('EEE',53),('EEE',54),('EEE',62),('EEE',98),('EEE',99),('CSM',1),('CSM',8),('CSM',14),('CSM',15),('CSM',16),('CSM',17),('CSM',18),('CSM',19),('CSM',20),('CSM',21),('CSM',51),('CSM',58),('CSM',64),('CSM',65),('CSM',66),('CSM',67),('CSM',68),('CSM',69),('CSM',70),('CSM',71),('CSD',1),('CSD',8),('CSD',16),('CSD',17),('CSD',20),('CSD',21),('CSD',37),('CSD',38),('CSD',40),('CSD',41),('CSD',51),('CSD',58),('CSD',66),('CSD',67),('CSD',70),('CSD',71),('CSD',87),('CSD',88),('CSD',90),('CSD',91);
/*!40000 ALTER TABLE `branch_skill` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `role`
--

DROP TABLE IF EXISTS `role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `role` (
  `role_id` int NOT NULL AUTO_INCREMENT,
  `role_name` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`role_id`)
) ENGINE=InnoDB AUTO_INCREMENT=101 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `role`
--

LOCK TABLES `role` WRITE;
/*!40000 ALTER TABLE `role` DISABLE KEYS */;
INSERT INTO `role` VALUES (1,'Software Developer'),(2,'Frontend Developer'),(3,'Backend Developer'),(4,'Full Stack Developer'),(5,'Data Analyst'),(6,'Data Scientist'),(7,'Machine Learning Engineer'),(8,'AI Engineer'),(9,'DevOps Engineer'),(10,'Cloud Engineer'),(11,'Cybersecurity Analyst'),(12,'Network Engineer'),(13,'Database Administrator'),(14,'System Administrator'),(15,'Mobile App Developer'),(16,'Android Developer'),(17,'iOS Developer'),(18,'Game Developer'),(19,'Embedded Systems Engineer'),(20,'IoT Engineer'),(21,'Blockchain Developer'),(22,'AR/VR Developer'),(23,'QA Engineer'),(24,'Test Automation Engineer'),(25,'UI Developer'),(26,'Web Developer'),(27,'Big Data Engineer'),(28,'Data Engineer'),(29,'Business Intelligence Developer'),(30,'ETL Developer'),(31,'Site Reliability Engineer'),(32,'Technical Support Engineer'),(33,'Software Tester'),(34,'Product Engineer'),(35,'Research Engineer'),(36,'Computer Vision Engineer'),(37,'NLP Engineer'),(38,'Robotics Engineer'),(39,'Firmware Engineer'),(40,'Platform Engineer'),(41,'API Developer'),(42,'Microservices Engineer'),(43,'Security Engineer'),(44,'Penetration Tester'),(45,'Cloud Architect'),(46,'Solutions Architect'),(47,'IT Consultant'),(48,'Digital Signal Processing Engineer'),(49,'Bioinformatics Engineer'),(50,'Quantum Computing Researcher'),(51,'Software Developer'),(52,'Frontend Developer'),(53,'Backend Developer'),(54,'Full Stack Developer'),(55,'Data Analyst'),(56,'Data Scientist'),(57,'Machine Learning Engineer'),(58,'AI Engineer'),(59,'DevOps Engineer'),(60,'Cloud Engineer'),(61,'Cybersecurity Analyst'),(62,'Network Engineer'),(63,'Database Administrator'),(64,'System Administrator'),(65,'Mobile App Developer'),(66,'Android Developer'),(67,'iOS Developer'),(68,'Game Developer'),(69,'Embedded Systems Engineer'),(70,'IoT Engineer'),(71,'Blockchain Developer'),(72,'AR/VR Developer'),(73,'QA Engineer'),(74,'Test Automation Engineer'),(75,'UI Developer'),(76,'Web Developer'),(77,'Big Data Engineer'),(78,'Data Engineer'),(79,'Business Intelligence Developer'),(80,'ETL Developer'),(81,'Site Reliability Engineer'),(82,'Technical Support Engineer'),(83,'Software Tester'),(84,'Product Engineer'),(85,'Research Engineer'),(86,'Computer Vision Engineer'),(87,'NLP Engineer'),(88,'Robotics Engineer'),(89,'Firmware Engineer'),(90,'Platform Engineer'),(91,'API Developer'),(92,'Microservices Engineer'),(93,'Security Engineer'),(94,'Penetration Tester'),(95,'Cloud Architect'),(96,'Solutions Architect'),(97,'IT Consultant'),(98,'Digital Signal Processing Engineer'),(99,'Bioinformatics Engineer'),(100,'Quantum Computing Researcher');
/*!40000 ALTER TABLE `role` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `role_skill`
--

DROP TABLE IF EXISTS `role_skill`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `role_skill` (
  `role_id` int NOT NULL,
  `skill_id` int NOT NULL,
  PRIMARY KEY (`role_id`,`skill_id`),
  KEY `skill_id` (`skill_id`),
  CONSTRAINT `role_skill_ibfk_1` FOREIGN KEY (`role_id`) REFERENCES `role` (`role_id`),
  CONSTRAINT `role_skill_ibfk_2` FOREIGN KEY (`skill_id`) REFERENCES `skill` (`skill_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `role_skill`
--

LOCK TABLES `role_skill` WRITE;
/*!40000 ALTER TABLE `role_skill` DISABLE KEYS */;
INSERT INTO `role_skill` VALUES (1,1),(3,1),(4,1),(5,1),(6,1),(7,1),(8,1),(13,1),(15,1),(17,1),(18,1),(20,1),(21,1),(22,1),(23,1),(24,1),(27,1),(28,1),(29,1),(30,1),(33,1),(34,1),(35,1),(36,1),(37,1),(38,1),(41,1),(42,1),(44,1),(48,1),(49,1),(50,1),(1,2),(3,2),(15,2),(16,2),(23,2),(24,2),(33,2),(34,2),(41,2),(42,2),(11,3),(12,3),(18,3),(19,3),(20,3),(22,3),(38,3),(39,3),(43,3),(44,3),(48,3),(18,4),(19,4),(22,4),(36,4),(38,4),(39,4),(48,4),(50,4),(2,5),(4,5),(15,5),(25,5),(26,5),(2,6),(4,6),(25,6),(26,6),(2,7),(4,7),(25,7),(26,7),(1,8),(3,8),(4,8),(5,8),(6,8),(13,8),(16,8),(23,8),(24,8),(26,8),(27,8),(28,8),(29,8),(30,8),(33,8),(34,8),(41,8),(46,8),(47,8),(49,8),(3,9),(4,9),(13,9),(15,9),(17,9),(41,9),(1,10),(16,10),(17,10),(18,10),(22,10),(34,10),(50,10),(1,11),(16,11),(17,11),(18,11),(22,11),(34,11),(50,11),(1,12),(9,12),(10,12),(11,12),(12,12),(13,12),(14,12),(19,12),(20,12),(23,12),(24,12),(31,12),(32,12),(38,12),(39,12),(40,12),(46,12),(47,12),(48,12),(9,13),(11,13),(12,13),(14,13),(20,13),(31,13),(32,13),(43,13),(44,13),(45,13),(46,13),(47,13),(6,14),(7,14),(8,14),(35,14),(36,14),(37,14),(49,14),(6,15),(7,15),(8,15),(35,15),(36,15),(37,15),(5,16),(6,16),(8,16),(29,16),(49,16),(5,17),(6,17),(7,17),(8,17),(29,17),(35,17),(37,17),(49,17),(50,17),(6,18),(7,18),(8,18),(35,18),(36,18),(37,18),(6,19),(7,19),(8,19),(35,19),(36,19),(37,19),(5,20),(6,20),(7,20),(28,20),(35,20),(36,20),(37,20),(49,20),(5,21),(6,21),(7,21),(35,21),(36,21),(37,21),(48,21),(49,21),(50,21),(2,22),(4,22),(25,22),(26,22),(2,23),(25,23),(4,24),(26,24),(3,25),(3,26),(3,27),(42,27),(1,28),(3,28),(4,28),(7,28),(8,28),(9,28),(10,28),(31,28),(34,28),(40,28),(41,28),(42,28),(45,28),(46,28),(9,29),(10,29),(31,29),(40,29),(42,29),(45,29),(9,30),(10,30),(14,30),(27,30),(31,30),(40,30),(45,30),(46,30),(47,30),(9,31),(10,31),(45,31),(46,31),(10,32),(45,32),(1,33),(9,33),(10,33),(11,33),(12,33),(13,33),(14,33),(19,33),(31,33),(32,33),(39,33),(40,33),(43,33),(44,33),(45,33),(1,34),(2,34),(3,34),(4,34),(7,34),(8,34),(9,34),(10,34),(12,34),(13,34),(14,34),(15,34),(16,34),(17,34),(18,34),(19,34),(20,34),(21,34),(22,34),(23,34),(24,34),(25,34),(26,34),(27,34),(28,34),(30,34),(31,34),(32,34),(33,34),(34,34),(35,34),(36,34),(37,34),(38,34),(39,34),(40,34),(41,34),(42,34),(43,34),(45,34),(46,34),(47,34),(48,34),(49,34),(50,34),(1,35),(2,35),(3,35),(4,35),(8,35),(15,35),(16,35),(17,35),(21,35),(23,35),(24,35),(26,35),(33,35),(34,35),(40,35),(41,35),(42,35),(46,35),(2,36),(41,36),(27,37),(28,37),(30,37),(27,38),(28,38),(30,38),(9,39),(27,39),(28,39),(31,39),(40,39),(42,39),(5,40),(29,40),(5,41),(29,41),(28,42),(29,42),(30,42),(11,43),(12,43),(14,43),(32,43),(43,43),(44,43),(47,43),(11,44),(21,44),(43,44),(44,44),(50,44),(11,45),(43,45),(44,45),(21,46),(21,47),(19,48),(20,48),(38,48),(39,48),(48,48),(19,49),(20,49),(38,49),(39,49),(48,49),(38,50);
/*!40000 ALTER TABLE `role_skill` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `skill`
--

DROP TABLE IF EXISTS `skill`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `skill` (
  `skill_id` int NOT NULL AUTO_INCREMENT,
  `skill_name` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`skill_id`)
) ENGINE=InnoDB AUTO_INCREMENT=101 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `skill`
--

LOCK TABLES `skill` WRITE;
/*!40000 ALTER TABLE `skill` DISABLE KEYS */;
INSERT INTO `skill` VALUES (1,'Python'),(2,'Java'),(3,'C'),(4,'C++'),(5,'JavaScript'),(6,'HTML'),(7,'CSS'),(8,'SQL'),(9,'NoSQL'),(10,'Data Structures'),(11,'Algorithms'),(12,'Operating Systems'),(13,'Computer Networks'),(14,'Machine Learning'),(15,'Deep Learning'),(16,'Data Analysis'),(17,'Statistics'),(18,'TensorFlow'),(19,'PyTorch'),(20,'Pandas'),(21,'NumPy'),(22,'React'),(23,'Angular'),(24,'Node.js'),(25,'Django'),(26,'Flask'),(27,'Spring Boot'),(28,'Docker'),(29,'Kubernetes'),(30,'AWS'),(31,'Azure'),(32,'GCP'),(33,'Linux'),(34,'Git'),(35,'REST API'),(36,'GraphQL'),(37,'Hadoop'),(38,'Spark'),(39,'Kafka'),(40,'Tableau'),(41,'Power BI'),(42,'ETL Tools'),(43,'Cybersecurity'),(44,'Cryptography'),(45,'Penetration Testing'),(46,'Blockchain'),(47,'Solidity'),(48,'Embedded C'),(49,'Microcontrollers'),(50,'ROS'),(51,'Python'),(52,'Java'),(53,'C'),(54,'C++'),(55,'JavaScript'),(56,'HTML'),(57,'CSS'),(58,'SQL'),(59,'NoSQL'),(60,'Data Structures'),(61,'Algorithms'),(62,'Operating Systems'),(63,'Computer Networks'),(64,'Machine Learning'),(65,'Deep Learning'),(66,'Data Analysis'),(67,'Statistics'),(68,'TensorFlow'),(69,'PyTorch'),(70,'Pandas'),(71,'NumPy'),(72,'React'),(73,'Angular'),(74,'Node.js'),(75,'Django'),(76,'Flask'),(77,'Spring Boot'),(78,'Docker'),(79,'Kubernetes'),(80,'AWS'),(81,'Azure'),(82,'GCP'),(83,'Linux'),(84,'Git'),(85,'REST API'),(86,'GraphQL'),(87,'Hadoop'),(88,'Spark'),(89,'Kafka'),(90,'Tableau'),(91,'Power BI'),(92,'ETL Tools'),(93,'Cybersecurity'),(94,'Cryptography'),(95,'Penetration Testing'),(96,'Blockchain'),(97,'Solidity'),(98,'Embedded C'),(99,'Microcontrollers'),(100,'ROS');
/*!40000 ALTER TABLE `skill` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `user_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `password_hash` text,
  `branch` varchar(50) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`user_id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Charvini Gunda','gcharvini1310@gmail.com','scrypt:32768:8:1$1UTFZPVVj8SlwihK$79dbcdb53a62dbb4c6205f980fef2c20e93923fb85d7ec3e06f9d52453e9aafccd62769ed79552d3650990c3d527cf90721726c4fb2f670dcf496400832c9ee9','IT','2026-04-18 09:29:04');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-04-21 22:54:16
