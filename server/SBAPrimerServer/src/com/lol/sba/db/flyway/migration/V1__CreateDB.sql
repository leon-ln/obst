-- MySQL dump 10.13  Distrib 5.5.29, for debian-linux-gnu (x86_64)
--
-- Host: localhost    Database: obstrep
-- ------------------------------------------------------
-- Server version	5.5.29-0ubuntu0.12.04.1

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `Candidate`
--

DROP TABLE IF EXISTS `Candidate`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `Candidate` (
  `candidate_guid` varchar(80) NOT NULL,
  `firstname` varchar(50) NOT NULL DEFAULT '',
  `lastname` varchar(50) NOT NULL DEFAULT '',
  `hospital_id` int(11) DEFAULT NULL,
  `modified` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `lastactive` timestamp NOT NULL DEFAULT '0000-00-00 00:00:00',
  `synced` bigint(20) NOT NULL,
  PRIMARY KEY (`candidate_guid`),
  KEY `fkCandidateHospital` (`hospital_id`),
  CONSTRAINT `fkCandidateHospital` FOREIGN KEY (`hospital_id`) REFERENCES `Hospital` (`hospital_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `CandidateCaseHead`
--

DROP TABLE IF EXISTS `CandidateCaseHead`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `CandidateCaseHead` (
  `session_id` int(11) NOT NULL,
  `candidate_guid` varchar(80) NOT NULL,
  `operator_id` int(11) NOT NULL,
  `casehead_id` int(11) NOT NULL,
  `ansposition` int(11) NOT NULL,
  `ansstation` int(11) NOT NULL,
  `modified` bigint(20) NOT NULL,
  `skipped` int(11) DEFAULT NULL,
  `devicesession_guid` varchar(40) NOT NULL,
  `synced` bigint(20) NOT NULL,
  UNIQUE KEY `session_id` (`session_id`,`operator_id`,`candidate_guid`,`casehead_id`),
  KEY `devicesession_guid` (`devicesession_guid`),
  KEY `candidate_guid` (`candidate_guid`),
  KEY `operator_id` (`operator_id`),
  KEY `casehead_id` (`casehead_id`),
  CONSTRAINT `CandidateCaseHead_ibfk_1` FOREIGN KEY (`devicesession_guid`) REFERENCES `ObstrepSession` (`session_guid`),
  CONSTRAINT `CandidateCaseHead_ibfk_2` FOREIGN KEY (`session_id`) REFERENCES `Session` (`session_id`),
  CONSTRAINT `CandidateCaseHead_ibfk_3` FOREIGN KEY (`candidate_guid`) REFERENCES `Candidate` (`candidate_guid`),
  CONSTRAINT `CandidateCaseHead_ibfk_4` FOREIGN KEY (`operator_id`) REFERENCES `Operator` (`operator_id`),
  CONSTRAINT `CandidateCaseHead_ibfk_5` FOREIGN KEY (`casehead_id`) REFERENCES `CaseHead` (`casehead_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `CandidateCaseProcedure`
--

DROP TABLE IF EXISTS `CandidateCaseProcedure`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `CandidateCaseProcedure` (
  `session_id` int(11) NOT NULL,
  `candidate_guid` varchar(80) NOT NULL,
  `operator_id` int(11) NOT NULL,
  `caseprocedure_id` int(11) NOT NULL,
  `synced` bigint(20) NOT NULL,
  `modified` bigint(20) NOT NULL,
  `skipped` int(11) NOT NULL,
  `devicesession_guid` varchar(40) NOT NULL,
  UNIQUE KEY `session_id` (`session_id`,`operator_id`,`candidate_guid`,`caseprocedure_id`),
  KEY `devicesession_guid` (`devicesession_guid`),
  KEY `candidate_guid` (`candidate_guid`),
  KEY `operator_id` (`operator_id`),
  KEY `caseprocedure_id` (`caseprocedure_id`),
  CONSTRAINT `CandidateCaseProcedure_ibfk_1` FOREIGN KEY (`devicesession_guid`) REFERENCES `ObstrepSession` (`session_guid`),
  CONSTRAINT `CandidateCaseProcedure_ibfk_2` FOREIGN KEY (`session_id`) REFERENCES `Session` (`session_id`),
  CONSTRAINT `CandidateCaseProcedure_ibfk_3` FOREIGN KEY (`candidate_guid`) REFERENCES `Candidate` (`candidate_guid`),
  CONSTRAINT `CandidateCaseProcedure_ibfk_4` FOREIGN KEY (`operator_id`) REFERENCES `Operator` (`operator_id`),
  CONSTRAINT `CandidateCaseProcedure_ibfk_5` FOREIGN KEY (`caseprocedure_id`) REFERENCES `CaseProcedure` (`caseprocedure_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `CandidateCaseProcedureGlobal`
--

DROP TABLE IF EXISTS `CandidateCaseProcedureGlobal`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `CandidateCaseProcedureGlobal` (
  `session_id` int(11) NOT NULL,
  `candidate_guid` varchar(80) NOT NULL,
  `operator_id` int(11) NOT NULL,
  `caseprocedure_id` int(11) NOT NULL,
  `ratingindex` int(11) NOT NULL,
  `answer` int(11) NOT NULL,
  `synced` bigint(20) NOT NULL,
  UNIQUE KEY `session_id` (`session_id`,`operator_id`,`candidate_guid`,`caseprocedure_id`,`ratingindex`),
  KEY `candidate_guid` (`candidate_guid`),
  KEY `operator_id` (`operator_id`),
  KEY `caseprocedure_id` (`caseprocedure_id`),
  CONSTRAINT `CandidateCaseProcedureGlobal_ibfk_1` FOREIGN KEY (`session_id`) REFERENCES `Session` (`session_id`),
  CONSTRAINT `CandidateCaseProcedureGlobal_ibfk_2` FOREIGN KEY (`candidate_guid`) REFERENCES `Candidate` (`candidate_guid`),
  CONSTRAINT `CandidateCaseProcedureGlobal_ibfk_3` FOREIGN KEY (`operator_id`) REFERENCES `Operator` (`operator_id`),
  CONSTRAINT `CandidateCaseProcedureGlobal_ibfk_4` FOREIGN KEY (`caseprocedure_id`) REFERENCES `CaseProcedure` (`caseprocedure_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `CandidateCaseProcedureOption`
--

DROP TABLE IF EXISTS `CandidateCaseProcedureOption`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `CandidateCaseProcedureOption` (
  `session_id` int(11) NOT NULL,
  `candidate_guid` varchar(80) NOT NULL,
  `operator_id` int(11) NOT NULL,
  `caseprocedure_id` int(11) NOT NULL,
  `option_id` int(11) NOT NULL,
  `answer` int(11) NOT NULL,
  `synced` bigint(20) NOT NULL,
  UNIQUE KEY `session_id` (`session_id`,`operator_id`,`candidate_guid`,`caseprocedure_id`,`option_id`),
  KEY `candidate_guid` (`candidate_guid`),
  KEY `operator_id` (`operator_id`),
  KEY `caseprocedure_id` (`caseprocedure_id`),
  CONSTRAINT `CandidateCaseProcedureOption_ibfk_1` FOREIGN KEY (`session_id`) REFERENCES `Session` (`session_id`),
  CONSTRAINT `CandidateCaseProcedureOption_ibfk_2` FOREIGN KEY (`candidate_guid`) REFERENCES `Candidate` (`candidate_guid`),
  CONSTRAINT `CandidateCaseProcedureOption_ibfk_3` FOREIGN KEY (`operator_id`) REFERENCES `Operator` (`operator_id`),
  CONSTRAINT `CandidateCaseProcedureOption_ibfk_4` FOREIGN KEY (`caseprocedure_id`) REFERENCES `CaseProcedure` (`caseprocedure_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `CaseHead`
--

DROP TABLE IF EXISTS `CaseHead`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `CaseHead` (
  `casehead_id` int(11) NOT NULL AUTO_INCREMENT,
  `fixPosition` int(11) NOT NULL,
  `fixStation` int(11) NOT NULL,
  `description` text NOT NULL,
  `modified` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`casehead_id`)
) ENGINE=InnoDB AUTO_INCREMENT=200006 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `CaseProcedure`
--

DROP TABLE IF EXISTS `CaseProcedure`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `CaseProcedure` (
  `caseprocedure_id` int(11) NOT NULL AUTO_INCREMENT,
  `description` text NOT NULL,
  `modified` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`caseprocedure_id`)
) ENGINE=InnoDB AUTO_INCREMENT=260006 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `CaseProcedureOption`
--

DROP TABLE IF EXISTS `CaseProcedureOption`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `CaseProcedureOption` (
  `caseprocedure_id` int(11) NOT NULL,
  `option_id` int(11) NOT NULL,
  `otext` text NOT NULL,
  UNIQUE KEY `caseprocedure_id` (`caseprocedure_id`,`option_id`),
  CONSTRAINT `CaseProcedureOption_ibfk_1` FOREIGN KEY (`caseprocedure_id`) REFERENCES `CaseProcedure` (`caseprocedure_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `Hospital`
--

DROP TABLE IF EXISTS `Hospital`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `Hospital` (
  `hospital_id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  PRIMARY KEY (`hospital_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ObstrepSession`
--

DROP TABLE IF EXISTS `ObstrepSession`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `ObstrepSession` (
  `session_guid` varchar(40) NOT NULL,
  `session_type` enum('operator','hospital') NOT NULL,
  `ref_id` int(11) NOT NULL,
  PRIMARY KEY (`session_guid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `Operator`
--

DROP TABLE IF EXISTS `Operator`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `Operator` (
  `operator_id` int(11) NOT NULL AUTO_INCREMENT,
  `firstname` varchar(50) NOT NULL DEFAULT '',
  `lastname` varchar(50) NOT NULL DEFAULT '',
  `username` varchar(50) NOT NULL,
  `pwdhash` varchar(64) NOT NULL DEFAULT '',
  `pwdsalt` varchar(32) NOT NULL DEFAULT '',
  `hospital_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`operator_id`),
  UNIQUE KEY `username` (`username`),
  KEY `fkOperatorHospital` (`hospital_id`),
  CONSTRAINT `fkOperatorHospital` FOREIGN KEY (`hospital_id`) REFERENCES `Hospital` (`hospital_id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `Session`
--

DROP TABLE IF EXISTS `Session`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `Session` (
  `session_id` int(11) NOT NULL,
  `cindex` int(11) DEFAULT '0',
  PRIMARY KEY (`session_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `SessionCase`
--

DROP TABLE IF EXISTS `SessionCase`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `SessionCase` (
  `session_id` int(11) NOT NULL,
  `case_id` int(11) NOT NULL,
  `casetype` int(11) NOT NULL,
  `cindex` int(11) NOT NULL,
  UNIQUE KEY `session_id` (`session_id`,`case_id`,`casetype`),
  CONSTRAINT `SessionCase_ibfk_1` FOREIGN KEY (`session_id`) REFERENCES `Session` (`session_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `SessionState`
--

DROP TABLE IF EXISTS `SessionState`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `SessionState` (
  `session_id` int(11) DEFAULT NULL,
  `operator_id` int(11) NOT NULL,
  `candidate_guid` varchar(80) NOT NULL,
  `started` bigint(20) NOT NULL,
  `lastactive` bigint(20) NOT NULL,
  `finished` bigint(20) NOT NULL,
  `synced` bigint(20) NOT NULL,
  `devicesession_guid` varchar(40) NOT NULL,
  UNIQUE KEY `session_id` (`session_id`,`operator_id`,`candidate_guid`),
  KEY `devicesession_guid` (`devicesession_guid`),
  KEY `operator_id` (`operator_id`),
  KEY `candidate_guid` (`candidate_guid`),
  CONSTRAINT `SessionState_ibfk_1` FOREIGN KEY (`devicesession_guid`) REFERENCES `ObstrepSession` (`session_guid`),
  CONSTRAINT `SessionState_ibfk_2` FOREIGN KEY (`session_id`) REFERENCES `Session` (`session_id`),
  CONSTRAINT `SessionState_ibfk_3` FOREIGN KEY (`operator_id`) REFERENCES `Operator` (`operator_id`),
  CONSTRAINT `SessionState_ibfk_4` FOREIGN KEY (`candidate_guid`) REFERENCES `Candidate` (`candidate_guid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2014-04-13 10:29:47
