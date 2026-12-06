CREATE DATABASE  IF NOT EXISTS `chess_tournaments` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `chess_tournaments`;
-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: chess_tournaments
-- ------------------------------------------------------
-- Server version	8.0.46

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `matches`
--

DROP TABLE IF EXISTS `matches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `matches` (
  `Id` int unsigned NOT NULL AUTO_INCREMENT,
  `TournamentId` int unsigned NOT NULL,
  `Player1Id` int unsigned NOT NULL,
  `Player2Id` int unsigned NOT NULL,
  `Player1Score` decimal(2,1) DEFAULT NULL,
  `MatchDate` datetime NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `Player2Id` (`Player2Id`),
  KEY `IDX_Tournament` (`TournamentId`),
  KEY `IDX_Players` (`Player1Id`,`Player2Id`),
  CONSTRAINT `matches_ibfk_1` FOREIGN KEY (`TournamentId`) REFERENCES `tournaments` (`Id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `matches_ibfk_2` FOREIGN KEY (`Player1Id`) REFERENCES `players` (`Id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `matches_ibfk_3` FOREIGN KEY (`Player2Id`) REFERENCES `players` (`Id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=57 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `matches`
--

LOCK TABLES `matches` WRITE;
/*!40000 ALTER TABLE `matches` DISABLE KEYS */;
INSERT INTO `matches` VALUES (1,1,1,2,1.0,'2024-05-02 15:00:00'),(2,3,1,4,NULL,'2026-12-15 10:00:00'),(3,3,1,9,NULL,'2026-12-15 11:00:00'),(4,3,1,5,NULL,'2026-12-15 12:00:00'),(5,3,1,7,NULL,'2026-12-15 13:00:00'),(6,3,1,21,NULL,'2026-12-15 14:00:00'),(7,3,1,11,NULL,'2026-12-15 15:00:00'),(8,3,1,29,NULL,'2026-12-15 16:00:00'),(9,3,1,2,NULL,'2026-12-15 17:00:00'),(10,3,1,12,NULL,'2026-12-15 18:00:00'),(11,3,1,13,NULL,'2026-12-15 19:00:00'),(12,3,4,9,NULL,'2026-12-15 20:00:00'),(13,3,4,5,NULL,'2026-12-15 21:00:00'),(14,3,4,7,NULL,'2026-12-15 22:00:00'),(15,3,4,21,NULL,'2026-12-15 23:00:00'),(16,3,4,11,NULL,'2026-12-16 00:00:00'),(17,3,4,29,NULL,'2026-12-16 01:00:00'),(18,3,4,2,NULL,'2026-12-16 02:00:00'),(19,3,4,12,NULL,'2026-12-16 03:00:00'),(20,3,4,13,NULL,'2026-12-16 04:00:00'),(21,3,9,5,NULL,'2026-12-16 05:00:00'),(22,3,9,7,NULL,'2026-12-16 06:00:00'),(23,3,9,21,NULL,'2026-12-16 07:00:00'),(24,3,9,11,NULL,'2026-12-16 08:00:00'),(25,3,9,29,NULL,'2026-12-16 09:00:00'),(26,3,9,2,NULL,'2026-12-16 10:00:00'),(27,3,9,12,NULL,'2026-12-16 11:00:00'),(28,3,9,13,NULL,'2026-12-16 12:00:00'),(29,3,5,7,NULL,'2026-12-16 13:00:00'),(30,3,5,21,NULL,'2026-12-16 14:00:00'),(31,3,5,11,NULL,'2026-12-16 15:00:00'),(32,3,5,29,NULL,'2026-12-16 16:00:00'),(33,3,5,2,NULL,'2026-12-16 17:00:00'),(34,3,5,12,NULL,'2026-12-16 18:00:00'),(35,3,5,13,NULL,'2026-12-16 19:00:00'),(36,3,7,21,NULL,'2026-12-16 20:00:00'),(37,3,7,11,NULL,'2026-12-16 21:00:00'),(38,3,7,29,NULL,'2026-12-16 22:00:00'),(39,3,7,2,NULL,'2026-12-16 23:00:00'),(40,3,7,12,NULL,'2026-12-17 00:00:00'),(41,3,7,13,NULL,'2026-12-17 01:00:00'),(42,3,21,11,NULL,'2026-12-17 02:00:00'),(43,3,21,29,NULL,'2026-12-17 03:00:00'),(44,3,21,2,NULL,'2026-12-17 04:00:00'),(45,3,21,12,NULL,'2026-12-17 05:00:00'),(46,3,21,13,NULL,'2026-12-17 06:00:00'),(47,3,11,29,NULL,'2026-12-17 07:00:00'),(48,3,11,2,NULL,'2026-12-17 08:00:00'),(49,3,11,12,NULL,'2026-12-17 09:00:00'),(50,3,11,13,NULL,'2026-12-17 10:00:00'),(51,3,29,2,NULL,'2026-12-17 11:00:00'),(52,3,29,12,NULL,'2026-12-17 12:00:00'),(53,3,29,13,NULL,'2026-12-17 13:00:00'),(54,3,2,12,NULL,'2026-12-17 14:00:00'),(55,3,2,13,NULL,'2026-12-17 15:00:00'),(56,3,12,13,NULL,'2026-12-17 16:00:00');
/*!40000 ALTER TABLE `matches` ENABLE KEYS */;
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
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_AfterMatchUpdate` AFTER UPDATE ON `matches` FOR EACH ROW BEGIN
    -- Check if result has been added
    IF NEW.Player1Score IS NOT NULL THEN
        
        -- Add points to player 1
        UPDATE TournamentParticipants
        SET TournamentScore = TournamentScore + NEW.Player1Score
        WHERE TournamentId = NEW.TournamentId AND PlayerId = NEW.Player1Id;

        -- Add points to player 2 (1.0 - result of player 1)
        UPDATE TournamentParticipants
        SET TournamentScore = TournamentScore + (1.0 - NEW.Player1Score)
        WHERE TournamentId = NEW.TournamentId AND PlayerId = NEW.Player2Id;
        
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `players`
--

DROP TABLE IF EXISTS `players`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `players` (
  `Id` int unsigned NOT NULL AUTO_INCREMENT,
  `UserId` int unsigned NOT NULL,
  `Address` varchar(200) DEFAULT NULL,
  `CurrentRating` decimal(6,2) unsigned NOT NULL DEFAULT '1200.00',
  PRIMARY KEY (`Id`),
  UNIQUE KEY `UserId` (`UserId`),
  CONSTRAINT `players_ibfk_1` FOREIGN KEY (`UserId`) REFERENCES `useraccounts` (`Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=35 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ENCRYPTION='Y';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `players`
--

LOCK TABLES `players` WRITE;
/*!40000 ALTER TABLE `players` DISABLE KEYS */;
INSERT INTO `players` VALUES (1,1,NULL,2856.13),(2,2,NULL,2773.87),(3,3,NULL,2785.00),(4,4,NULL,2783.00),(5,5,NULL,2780.00),(6,6,NULL,2795.00),(7,7,NULL,2765.00),(8,8,NULL,2770.00),(9,9,NULL,2735.00),(10,10,NULL,2750.00),(11,11,NULL,2650.00),(12,12,NULL,2645.00),(13,13,NULL,2755.00),(14,14,NULL,2750.00),(20,15,NULL,2760.00),(21,16,NULL,2740.00),(22,17,NULL,2740.00),(23,18,NULL,2735.00),(24,19,NULL,2730.00),(25,20,NULL,2735.00),(26,21,NULL,2725.00),(27,22,NULL,2730.00),(28,23,NULL,2735.00),(29,24,NULL,2535.00);
/*!40000 ALTER TABLE `players` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ratinghistories`
--

DROP TABLE IF EXISTS `ratinghistories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ratinghistories` (
  `Id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `PlayerId` int unsigned NOT NULL,
  `MatchId` int unsigned NOT NULL,
  `RatingBefore` decimal(6,2) unsigned NOT NULL,
  `ExpectedScore` decimal(5,4) unsigned NOT NULL,
  `RatingAfter` decimal(6,2) unsigned NOT NULL,
  PRIMARY KEY (`Id`),
  KEY `MatchId` (`MatchId`),
  KEY `IDX_PlayerHistory` (`PlayerId`,`Id` DESC),
  CONSTRAINT `ratinghistories_ibfk_1` FOREIGN KEY (`PlayerId`) REFERENCES `players` (`Id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `ratinghistories_ibfk_2` FOREIGN KEY (`MatchId`) REFERENCES `matches` (`Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ratinghistories`
--

LOCK TABLES `ratinghistories` WRITE;
/*!40000 ALTER TABLE `ratinghistories` DISABLE KEYS */;
INSERT INTO `ratinghistories` VALUES (1,1,1,2850.00,0.5994,2848.01),(2,2,1,2780.00,0.4006,2781.99),(3,1,1,2848.01,0.5939,2856.13),(4,2,1,2781.99,0.4061,2773.87);
/*!40000 ALTER TABLE `ratinghistories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `roles`
--

DROP TABLE IF EXISTS `roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `roles` (
  `Id` tinyint unsigned NOT NULL AUTO_INCREMENT,
  `Name` varchar(20) NOT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `roles`
--

LOCK TABLES `roles` WRITE;
/*!40000 ALTER TABLE `roles` DISABLE KEYS */;
INSERT INTO `roles` VALUES (1,'Admin'),(2,'Arbiter'),(3,'Player'),(4,'Guest');
/*!40000 ALTER TABLE `roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tournamentparticipants`
--

DROP TABLE IF EXISTS `tournamentparticipants`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tournamentparticipants` (
  `TournamentId` int unsigned NOT NULL,
  `PlayerId` int unsigned NOT NULL,
  `RegistrationDate` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `TournamentScore` decimal(4,1) unsigned NOT NULL DEFAULT '0.0',
  PRIMARY KEY (`TournamentId`,`PlayerId`),
  KEY `PlayerId` (`PlayerId`),
  CONSTRAINT `tournamentparticipants_ibfk_1` FOREIGN KEY (`TournamentId`) REFERENCES `tournaments` (`Id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `tournamentparticipants_ibfk_2` FOREIGN KEY (`PlayerId`) REFERENCES `players` (`Id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tournamentparticipants`
--

LOCK TABLES `tournamentparticipants` WRITE;
/*!40000 ALTER TABLE `tournamentparticipants` DISABLE KEYS */;
INSERT INTO `tournamentparticipants` VALUES (1,1,'2026-11-04 21:05:53',2.5),(1,2,'2026-11-04 21:05:53',0.5),(2,2,'2026-12-03 19:49:56',0.0),(2,3,'2026-12-03 19:49:37',0.0),(3,1,'2026-12-05 18:08:17',0.0),(3,2,'2026-12-05 18:08:58',0.0),(3,4,'2026-12-05 18:08:13',0.0),(3,5,'2026-12-05 18:08:41',0.0),(3,7,'2026-12-05 18:09:12',0.0),(3,9,'2026-12-05 18:08:37',0.0),(3,11,'2026-12-05 18:08:49',0.0),(3,12,'2026-12-05 18:08:55',0.0),(3,13,'2026-12-05 18:09:03',0.0),(3,21,'2026-12-05 18:08:24',0.0),(3,29,'2026-12-05 18:08:52',0.0);
/*!40000 ALTER TABLE `tournamentparticipants` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tournaments`
--

DROP TABLE IF EXISTS `tournaments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tournaments` (
  `Id` int unsigned NOT NULL AUTO_INCREMENT,
  `Name` varchar(100) NOT NULL,
  `Level` enum('District','Local','Regional','National','International') NOT NULL,
  `Periodicity` enum('Monthly','Quarterly','Yearly','One-time') NOT NULL,
  `StartDate` date NOT NULL,
  `EndDate` date NOT NULL,
  PRIMARY KEY (`Id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tournaments`
--

LOCK TABLES `tournaments` WRITE;
/*!40000 ALTER TABLE `tournaments` DISABLE KEYS */;
INSERT INTO `tournaments` VALUES (1,'Spring Open 2024','International','Yearly','2024-05-01','2024-05-10'),(2,'Ukrainian Open 2026','National','One-time','2026-12-10','2026-12-14'),(3,'Europe Elite 2026','International','Yearly','2026-12-15','2026-12-30');
/*!40000 ALTER TABLE `tournaments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `useraccounts`
--

DROP TABLE IF EXISTS `useraccounts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `useraccounts` (
  `Id` int unsigned NOT NULL AUTO_INCREMENT,
  `RoleId` tinyint unsigned NOT NULL,
  `Email` varchar(255) NOT NULL,
  `PasswordHash` varchar(128) NOT NULL,
  `FirstName` varchar(50) NOT NULL,
  `LastName` varchar(50) NOT NULL,
  `PhoneNumber` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Id`),
  UNIQUE KEY `Email` (`Email`),
  KEY `RoleId` (`RoleId`),
  CONSTRAINT `useraccounts_ibfk_1` FOREIGN KEY (`RoleId`) REFERENCES `roles` (`Id`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci ENCRYPTION='Y';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `useraccounts`
--

LOCK TABLES `useraccounts` WRITE;
/*!40000 ALTER TABLE `useraccounts` DISABLE KEYS */;
INSERT INTO `useraccounts` VALUES (1,3,'carlsen@chess.com','$2a$11$V7WWM2jeul2eER7ufqKHoulaoeQyR/SPz6BOvNwf.v6swgMhm3la2','Magnus','Carlsen',NULL),(2,2,'nakamura@chess.com','$2a$11$V7WWM2jeul2eER7ufqKHoulaoeQyR/SPz6BOvNwf.v6swgMhm3la2','Hikaru','Nakamura',''),(3,1,'y.o.samoilenko@student.khai.edu','$2a$11$V7WWM2jeul2eER7ufqKHoulaoeQyR/SPz6BOvNwf.v6swgMhm3la2','Boby','Fisher',NULL),(4,4,'samoylenko.yuriy@gmail.com','$2a$11$VvXFkhyBM8m7Fvn5YjLiJ.j5isD6oUUgerI3F5fseYNXOSnCFHcpG','Fabiano','Caruana',NULL),(5,3,'gukesh.dommaraju@chess.com','$2a$11$V7WWM2jeul2eER7ufqKHoulaoeQyR/SPz6BOvNwf.v6swgMhm3la2','Gukesh','Dommaraju','+919876543210'),(6,3,'arjun.erigaisi@chess.com','$2a$11$V7WWM2jeul2eER7ufqKHoulaoeQyR/SPz6BOvNwf.v6swgMhm3la2','Arjun','Erigaisi','+919876543211'),(7,3,'alireza.firouzja@chess.com','$2a$11$V7WWM2jeul2eER7ufqKHoulaoeQyR/SPz6BOvNwf.v6swgMhm3la2','Alireza','Firouzja','+33612345678'),(8,3,'nodirbek.abdusattorov@chess.com','$2a$11$V7WWM2jeul2eER7ufqKHoulaoeQyR/SPz6BOvNwf.v6swgMhm3la2','Nodirbek','Abdusattorov','+998901234567'),(9,3,'ding.liren@chess.com','$2a$11$V7WWM2jeul2eER7ufqKHoulaoeQyR/SPz6BOvNwf.v6swgMhm3la2','Liren','Ding','+8613800138000'),(10,3,'viswanathan.anand@chess.com','$2a$11$V7WWM2jeul2eER7ufqKHoulaoeQyR/SPz6BOvNwf.v6swgMhm3la2','Viswanathan','Anand','+919876543212'),(11,3,'vasyl.ivanchuk@chess.com','$2a$11$V7WWM2jeul2eER7ufqKHoulaoeQyR/SPz6BOvNwf.v6swgMhm3la2','Vasyl','Ivanchuk','+380671234567'),(12,3,'ruslan.ponomariov@chess.com','$2a$11$V7WWM2jeul2eER7ufqKHoulaoeQyR/SPz6BOvNwf.v6swgMhm3la2','Ruslan','Ponomariov','+380671234568'),(13,3,'praggnanandhaa.r@chess.com','$2a$11$V7WWM2jeul2eER7ufqKHoulaoeQyR/SPz6BOvNwf.v6swgMhm3la2','Praggnanandhaa','Rameshbabu','+919876543213'),(14,3,'wesley.so@chess.com','$2a$11$V7WWM2jeul2eER7ufqKHoulaoeQyR/SPz6BOvNwf.v6swgMhm3la2','Wesley','So','+13125550199'),(15,3,'wei.yi@chess.com','$2a$11$V7WWM2jeul2eER7ufqKHoulaoeQyR/SPz6BOvNwf.v6swgMhm3la2','Yi','Wei','+8613800138001'),(16,3,'anish.giri@chess.com','$2a$11$V7WWM2jeul2eER7ufqKHoulaoeQyR/SPz6BOvNwf.v6swgMhm3la2','Anish','Giri','+31612345678'),(17,3,'levon.aronian@chess.com','$2a$11$V7WWM2jeul2eER7ufqKHoulaoeQyR/SPz6BOvNwf.v6swgMhm3la2','Levon','Aronian','+13145550191'),(18,3,'shakhriyar.mamedyarov@chess.com','$2a$11$V7WWM2jeul2eER7ufqKHoulaoeQyR/SPz6BOvNwf.v6swgMhm3la2','Shakhriyar','Mamedyarov','+994501234567'),(19,3,'jan.duda@chess.com','$2a$11$V7WWM2jeul2eER7ufqKHoulaoeQyR/SPz6BOvNwf.v6swgMhm3la2','Jan-Krzysztof','Duda','+48601234567'),(20,3,'maxime.mvl@chess.com','$2a$11$V7WWM2jeul2eER7ufqKHoulaoeQyR/SPz6BOvNwf.v6swgMhm3la2','Maxime','Vachier-Lagrave','+33612345679'),(21,3,'richard.rapport@chess.com','$2a$11$V7WWM2jeul2eER7ufqKHoulaoeQyR/SPz6BOvNwf.v6swgMhm3la2','Richard','Rapport','+36301234567'),(22,3,'vincent.keymer@chess.com','$2a$11$V7WWM2jeul2eER7ufqKHoulaoeQyR/SPz6BOvNwf.v6swgMhm3la2','Vincent','Keymer','+491701234567'),(23,3,'judit.polgar@chess.com','$2a$11$V7WWM2jeul2eER7ufqKHoulaoeQyR/SPz6BOvNwf.v6swgMhm3la2','Judit','Polgar','+36301234568'),(24,3,'anna.muzychuk@chess.com','$2a$11$V7WWM2jeul2eER7ufqKHoulaoeQyR/SPz6BOvNwf.v6swgMhm3la2','Anna','Muzychuk','+380671234569');
/*!40000 ALTER TABLE `useraccounts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `vw_tournamentmatches_results`
--

DROP TABLE IF EXISTS `vw_tournamentmatches_results`;
/*!50001 DROP VIEW IF EXISTS `vw_tournamentmatches_results`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_tournamentmatches_results` AS SELECT 
 1 AS `TournamentName`,
 1 AS `Player1Name`,
 1 AS `Player2Name`,
 1 AS `ResultScore`*/;
SET character_set_client = @saved_cs_client;

--
-- Dumping events for database 'chess_tournaments'
--

--
-- Dumping routines for database 'chess_tournaments'
--
/*!50003 DROP FUNCTION IF EXISTS `fn_GetExpectedScore` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `fn_GetExpectedScore`(RatingA DECIMAL(6,2), RatingB DECIMAL(6,2)) RETURNS decimal(5,4)
    DETERMINISTIC
BEGIN
    DECLARE expected DECIMAL(5,4);
    -- Formula ELO: E_a = 1 / (1 + 10^((R_b - R_a)/400))
    SET expected = 1.0 / (1.0 + POW(10, (RatingB - RatingA) / 400.0));
    RETURN expected;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_backup_to_file` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_backup_to_file`()
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE t_name VARCHAR(255);
    DECLARE f_path1 VARCHAR(512);
    DECLARE f_path2 VARCHAR(512);
    DECLARE ts VARCHAR(50);
    
    -- Отримуємо список таблиць
    DECLARE cur CURSOR FOR 
        SELECT table_name 
        FROM information_schema.tables 
        WHERE table_schema = DATABASE();
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;

    -- Мітка часу для унікальності файлів
    SET ts = DATE_FORMAT(NOW(), '%Y%m%d_%H%i%s');

    OPEN cur;
    read_loop: LOOP
        FETCH cur INTO t_name;
        IF done THEN LEAVE read_loop; END IF;

        -- Формуємо шляхи для ДВОХ копій згідно з варіантом
        SET f_path1 = CONCAT('C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/', t_name, '_', ts, '_copy1.sql');
        SET f_path2 = CONCAT('C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/', t_name, '_', ts, '_copy2.sql');

        -- Виконуємо експорт через динамічний SQL (Prepared Statements)
        SET @sql_text1 = CONCAT('SELECT * FROM ', t_name, ' INTO OUTFILE \'', f_path1, '\'');
        PREPARE stmt1 FROM @sql_text1;
        EXECUTE stmt1;
        DEALLOCATE PREPARE stmt1;

        SET @sql_text2 = CONCAT('SELECT * FROM ', t_name, ' INTO OUTFILE \'', f_path2, '\'');
        PREPARE stmt2 FROM @sql_text2;
        EXECUTE stmt2;
        DEALLOCATE PREPARE stmt2;
        
    END LOOP;
    CLOSE cur;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_ProcessMatchResult` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_ProcessMatchResult`(
    IN p_MatchId INT UNSIGNED,
    IN p_Player1Score DECIMAL(2,1)
)
BEGIN
    DECLARE v_Player1Id INT UNSIGNED;
    DECLARE v_Player2Id INT UNSIGNED;
    DECLARE v_Rating1 DECIMAL(6,2);
    DECLARE v_Rating2 DECIMAL(6,2);
    DECLARE v_Expected1 DECIMAL(5,4);
    DECLARE v_Expected2 DECIMAL(5,4);
    DECLARE v_NewRating1 DECIMAL(6,2);
    DECLARE v_NewRating2 DECIMAL(6,2);

    START TRANSACTION;

    -- Get match info and current players score
    SELECT m.Player1Id, m.Player2Id, p1.CurrentRating, p2.CurrentRating
    INTO v_Player1Id, v_Player2Id, v_Rating1, v_Rating2
    FROM Matches m
    JOIN Players p1 ON m.Player1Id = p1.Id
    JOIN Players p2 ON m.Player2Id = p2.Id
    WHERE m.Id = p_MatchId FOR UPDATE;

    -- Calculate expected score
    SET v_Expected1 = fn_GetExpectedScore(v_Rating1, v_Rating2);
    SET v_Expected2 = fn_GetExpectedScore(v_Rating2, v_Rating1);

    -- Calculate new ratings (K = 20)
    SET v_NewRating1 = v_Rating1 + 20 * (p_Player1Score - v_Expected1);
    SET v_NewRating2 = v_Rating2 + 20 * ((1.0 - p_Player1Score) - v_Expected2);

    -- 1. Update match result (call trigger trg_AfterMatchUpdate)
    UPDATE Matches SET Player1Score = p_Player1Score WHERE Id = p_MatchId;

    -- 2. Update current rating in player profile
    UPDATE Players SET CurrentRating = v_NewRating1 WHERE Id = v_Player1Id;
    UPDATE Players SET CurrentRating = v_NewRating2 WHERE Id = v_Player2Id;

    -- 3. Save rating history for both players
    INSERT INTO RatingHistories (PlayerId, MatchId, RatingBefore, ExpectedScore, RatingAfter)
    VALUES (v_Player1Id, p_MatchId, v_Rating1, v_Expected1, v_NewRating1),
           (v_Player2Id, p_MatchId, v_Rating2, v_Expected2, v_NewRating2);

    COMMIT;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Final view structure for view `vw_tournamentmatches_results`
--

/*!50001 DROP VIEW IF EXISTS `vw_tournamentmatches_results`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_tournamentmatches_results` AS select `t`.`Name` AS `TournamentName`,concat(`ua1`.`FirstName`,' ',`ua1`.`LastName`) AS `Player1Name`,concat(`ua2`.`FirstName`,' ',`ua2`.`LastName`) AS `Player2Name`,`m`.`Player1Score` AS `ResultScore` from (((((`matches` `m` join `tournaments` `t` on((`m`.`TournamentId` = `t`.`Id`))) join `players` `p1` on((`m`.`Player1Id` = `p1`.`Id`))) join `useraccounts` `ua1` on((`p1`.`UserId` = `ua1`.`Id`))) join `players` `p2` on((`m`.`Player2Id` = `p2`.`Id`))) join `useraccounts` `ua2` on((`p2`.`UserId` = `ua2`.`Id`))) */;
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

-- Dump completed on 2026-12-06 21:14:00
