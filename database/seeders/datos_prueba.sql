/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19-12.3.2-MariaDB, for debian-linux-gnu (x86_64)
--
-- Host: localhost    Database: centro_comunitario
-- ------------------------------------------------------
-- Server version	12.3.2-MariaDB-ubu2404

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*M!100616 SET @OLD_NOTE_VERBOSITY=@@NOTE_VERBOSITY, NOTE_VERBOSITY=0 */;

--
-- Table structure for table `a_familiar`
--

DROP TABLE IF EXISTS `a_familiar`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `a_familiar` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `asesoria_id` int(10) unsigned NOT NULL,
  `nombre_familia` varchar(50) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `asesoria_id` (`asesoria_id`),
  CONSTRAINT `1` FOREIGN KEY (`asesoria_id`) REFERENCES `asesoria` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `a_familiar`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `a_familiar` WRITE;
/*!40000 ALTER TABLE `a_familiar` DISABLE KEYS */;
INSERT INTO `a_familiar` VALUES
(1,1,'Familia Robles Peralta'),
(2,2,'Familia Hernández Salgado');
/*!40000 ALTER TABLE `a_familiar` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `a_juridica`
--

DROP TABLE IF EXISTS `a_juridica`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `a_juridica` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `asesoria_id` int(10) unsigned NOT NULL,
  `comunidad_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `asesoria_id` (`asesoria_id`),
  KEY `comunidad_id` (`comunidad_id`),
  CONSTRAINT `1` FOREIGN KEY (`asesoria_id`) REFERENCES `asesoria` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `2` FOREIGN KEY (`comunidad_id`) REFERENCES `p_comunidad` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `a_juridica`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `a_juridica` WRITE;
/*!40000 ALTER TABLE `a_juridica` DISABLE KEYS */;
INSERT INTO `a_juridica` VALUES
(1,3,4),
(2,4,11),
(3,5,23);
/*!40000 ALTER TABLE `a_juridica` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `area`
--

DROP TABLE IF EXISTS `area`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `area` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) NOT NULL,
  `centro_id` int(10) unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `centro_id` (`centro_id`),
  CONSTRAINT `1` FOREIGN KEY (`centro_id`) REFERENCES `p_centro` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `area`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `area` WRITE;
/*!40000 ALTER TABLE `area` DISABLE KEYS */;
INSERT INTO `area` VALUES
(1,'Vinculación',5),
(2,'Salud y Bienestar',14),
(3,'Educación',13);
/*!40000 ALTER TABLE `area` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `asesoria`
--

DROP TABLE IF EXISTS `asesoria`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `asesoria` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `temporada` enum('primavera','otoño') NOT NULL,
  `init` date NOT NULL,
  `estado` enum('canalizado','acompañamiento','asunto_concluido') NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `asesoria`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `asesoria` WRITE;
/*!40000 ALTER TABLE `asesoria` DISABLE KEYS */;
INSERT INTO `asesoria` VALUES
(1,'primavera','2025-03-12','acompañamiento'),
(2,'otoño','2025-09-18','canalizado'),
(3,'primavera','2025-05-21','asunto_concluido'),
(4,'primavera','2026-02-10','acompañamiento'),
(5,'otoño','2026-10-22','canalizado');
/*!40000 ALTER TABLE `asesoria` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `asesoria_conflicto`
--

DROP TABLE IF EXISTS `asesoria_conflicto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `asesoria_conflicto` (
  `asesoria_id` int(10) unsigned NOT NULL,
  `conflicto_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`asesoria_id`,`conflicto_id`),
  KEY `conflicto_id` (`conflicto_id`),
  CONSTRAINT `1` FOREIGN KEY (`asesoria_id`) REFERENCES `asesoria` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `2` FOREIGN KEY (`conflicto_id`) REFERENCES `conflicto` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `asesoria_conflicto`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `asesoria_conflicto` WRITE;
/*!40000 ALTER TABLE `asesoria_conflicto` DISABLE KEYS */;
INSERT INTO `asesoria_conflicto` VALUES
(1,1),
(1,2),
(1,5),
(1,6),
(2,12),
(2,13),
(5,13),
(5,14),
(2,15),
(3,21),
(3,22),
(4,28),
(4,30);
/*!40000 ALTER TABLE `asesoria_conflicto` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `asesoria_rama`
--

DROP TABLE IF EXISTS `asesoria_rama`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `asesoria_rama` (
  `asesoria_id` int(10) unsigned NOT NULL,
  `rama_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`asesoria_id`,`rama_id`),
  KEY `rama_id` (`rama_id`),
  CONSTRAINT `1` FOREIGN KEY (`asesoria_id`) REFERENCES `asesoria` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `2` FOREIGN KEY (`rama_id`) REFERENCES `rama` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `asesoria_rama`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `asesoria_rama` WRITE;
/*!40000 ALTER TABLE `asesoria_rama` DISABLE KEYS */;
INSERT INTO `asesoria_rama` VALUES
(1,1),
(2,1),
(2,2),
(5,2),
(5,3),
(4,4),
(3,6);
/*!40000 ALTER TABLE `asesoria_rama` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `caso`
--

DROP TABLE IF EXISTS `caso`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `caso` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `expediente_id` int(10) unsigned NOT NULL,
  `init` date NOT NULL,
  `temporada` enum('primavera','otoño') NOT NULL,
  `tipo` enum('psicoeducativa','académica','evaluación_psicológica') NOT NULL,
  `estado` enum('activo','baja','cerrado') NOT NULL,
  `peticion` text DEFAULT NULL,
  `canalizado` tinyint(1) NOT NULL,
  `canalizado_site` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `expediente_id` (`expediente_id`),
  CONSTRAINT `1` FOREIGN KEY (`expediente_id`) REFERENCES `expediente` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `caso`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `caso` WRITE;
/*!40000 ALTER TABLE `caso` DISABLE KEYS */;
INSERT INTO `caso` VALUES
(1,1,'2026-01-31','primavera','psicoeducativa','activo','Lorem ipsum dolor sit amet, consectetur adipiscing elit. Mauris cursus nisl nec facilisis imperdiet. Cras in neque sit amet lorem viverra tempor. Aliquam pulvinar mattis quam, in posuere tellus porta et. Vestibulum tristique felis ac justo elementum imperdiet. Nulla suscipit vestibulum interdum. Nullam orci eros, fringilla eu neque sed, porttitor pharetra elit. Proin eu accumsan odio. Sed gravida eu magna laoreet gravida. Nulla finibus odio eu lectus volutpat, quis sagittis mauris consequat.',0,NULL),
(2,2,'2025-10-14','otoño','evaluación_psicológica','cerrado','Lorem ipsum dolor sit amet, consectetur adipiscing elit. Mauris cursus nisl nec facilisis imperdiet. Cras in neque sit amet lorem viverra tempor. Aliquam pulvinar mattis quam, in posuere tellus porta et. Vestibulum tristique felis ac justo elementum imperdiet. Nulla suscipit vestibulum interdum. Nullam orci eros, fringilla eu neque sed, porttitor pharetra elit. Proin eu accumsan odio. Sed gravida eu magna laoreet gravida. Nulla finibus odio eu lectus volutpat, quis sagittis mauris consequat.',1,'Centro Médico'),
(3,3,'2026-03-24','primavera','académica','cerrado','Lorem ipsum dolor sit amet, consectetur adipiscing elit. Mauris cursus nisl nec facilisis imperdiet. Cras in neque sit amet lorem viverra tempor. Aliquam pulvinar mattis quam, in posuere tellus porta et. Vestibulum tristique felis ac justo elementum imperdiet. Nulla suscipit vestibulum interdum. Nullam orci eros, fringilla eu neque sed, porttitor pharetra elit. Proin eu accumsan odio. Sed gravida eu magna laoreet gravida. Nulla finibus odio eu lectus volutpat, quis sagittis mauris consequat.',0,NULL),
(4,3,'2026-09-08','otoño','evaluación_psicológica','baja','Lorem ipsum dolor sit amet, consectetur adipiscing elit. Mauris cursus nisl nec facilisis imperdiet. Cras in neque sit amet lorem viverra tempor. Aliquam pulvinar mattis quam, in posuere tellus porta et. Vestibulum tristique felis ac justo elementum imperdiet. Nulla suscipit vestibulum interdum. Nullam orci eros, fringilla eu neque sed, porttitor pharetra elit. Proin eu accumsan odio. Sed gravida eu magna laoreet gravida. Nulla finibus odio eu lectus volutpat, quis sagittis mauris consequat.',0,NULL);
/*!40000 ALTER TABLE `caso` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `caso_motivo`
--

DROP TABLE IF EXISTS `caso_motivo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `caso_motivo` (
  `caso_id` int(10) unsigned NOT NULL,
  `padec_caso_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`caso_id`,`padec_caso_id`),
  KEY `padec_caso_id` (`padec_caso_id`),
  CONSTRAINT `1` FOREIGN KEY (`caso_id`) REFERENCES `caso` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `2` FOREIGN KEY (`padec_caso_id`) REFERENCES `list_padec_caso` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `caso_motivo`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `caso_motivo` WRITE;
/*!40000 ALTER TABLE `caso_motivo` DISABLE KEYS */;
INSERT INTO `caso_motivo` VALUES
(1,1),
(2,1),
(1,2),
(3,2),
(4,2),
(2,3),
(2,4),
(4,4);
/*!40000 ALTER TABLE `caso_motivo` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `colonia`
--

DROP TABLE IF EXISTS `colonia`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `colonia` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) NOT NULL,
  `viviendas` mediumint(8) unsigned DEFAULT NULL,
  `adultos` mediumint(8) unsigned DEFAULT NULL,
  `ninos` mediumint(8) unsigned DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `colonia`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `colonia` WRITE;
/*!40000 ALTER TABLE `colonia` DISABLE KEYS */;
INSERT INTO `colonia` VALUES
(1,'La Mexicana',2342,5000,7000),
(2,'Pueblo Nuevo',150,540,601),
(3,'Cuevitas',342,1023,901),
(4,'Ampliación La Cebada',2342,5831,2147),
(5,'Ampliación Tlapechico',1876,4219,1683),
(6,'Bejero',932,2156,847),
(7,'Campo de Tiro Los Gamitos',1457,3624,1298),
(8,'Carlos A. Madrazo',2765,6412,2389),
(9,'El Árbol',1184,2937,1045),
(10,'El Pirul',2138,5176,1942),
(11,'Jalalpa',3842,9217,3564),
(12,'La Cañada',1653,3978,1476),
(13,'La Cañada Segunda Sección',987,2384,912),
(14,'La Cebada',2456,5893,2267),
(15,'La Estrella',1732,4158,1539),
(16,'La Palmita',1298,3076,1184),
(17,'Ladera Grande / Cebadilla',756,1843,691),
(18,'Libertad Proletaria',1987,4732,1765),
(19,'Lomas de Becerra',2341,5648,2073),
(20,'Lomas de Nuevo México',1426,3487,1329),
(21,'Margarita Maza de Juárez',2674,6385,2416),
(22,'Santa Fe',3218,7842,2937),
(23,'Segunda Ampliación El Pirul',1139,2746,1038),
(24,'Tecolalco',845,2017,763),
(25,'Tempranillo',1567,3794,1421),
(26,'Tlapechico',2863,6928,2584),
(27,'Unidad Habitacional Belén',1094,2638,987);
/*!40000 ALTER TABLE `colonia` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `comunidad_difucion`
--

DROP TABLE IF EXISTS `comunidad_difucion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `comunidad_difucion` (
  `comunidad_id` int(10) unsigned NOT NULL,
  `difucion_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`comunidad_id`,`difucion_id`),
  KEY `difucion_id` (`difucion_id`),
  CONSTRAINT `1` FOREIGN KEY (`comunidad_id`) REFERENCES `p_comunidad` (`id`) ON DELETE CASCADE,
  CONSTRAINT `2` FOREIGN KEY (`difucion_id`) REFERENCES `difucion` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `comunidad_difucion`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `comunidad_difucion` WRITE;
/*!40000 ALTER TABLE `comunidad_difucion` DISABLE KEYS */;
INSERT INTO `comunidad_difucion` VALUES
(5,1),
(8,1),
(14,1),
(15,1),
(19,1),
(21,1),
(6,2),
(8,2),
(13,2),
(15,2),
(20,2),
(24,2),
(1,3),
(4,3),
(5,3),
(9,3),
(14,3),
(17,3),
(19,3),
(23,3),
(2,4),
(7,4),
(12,4),
(13,4),
(16,4),
(20,4),
(22,4),
(3,5),
(4,5),
(6,5),
(11,5),
(12,5),
(14,5),
(17,5),
(18,5),
(21,5),
(24,5),
(3,6),
(10,6),
(18,6),
(23,6),
(25,6),
(2,7),
(6,7),
(9,7),
(11,7),
(16,7),
(19,7),
(22,7);
/*!40000 ALTER TABLE `comunidad_difucion` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `comunidad_no_trabaja`
--

DROP TABLE IF EXISTS `comunidad_no_trabaja`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `comunidad_no_trabaja` (
  `comunidad_id` int(10) unsigned NOT NULL,
  `no_trabaja_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`comunidad_id`,`no_trabaja_id`),
  KEY `no_trabaja_id` (`no_trabaja_id`),
  CONSTRAINT `1` FOREIGN KEY (`comunidad_id`) REFERENCES `p_comunidad` (`id`) ON DELETE CASCADE,
  CONSTRAINT `2` FOREIGN KEY (`no_trabaja_id`) REFERENCES `no_trabaja` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `comunidad_no_trabaja`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `comunidad_no_trabaja` WRITE;
/*!40000 ALTER TABLE `comunidad_no_trabaja` DISABLE KEYS */;
INSERT INTO `comunidad_no_trabaja` VALUES
(2,1),
(12,1),
(22,1),
(25,1),
(11,3),
(15,4),
(24,4),
(1,5),
(3,5),
(4,5),
(5,5),
(6,5),
(7,5),
(8,5),
(9,5),
(10,5),
(13,5),
(14,5),
(16,5),
(17,5),
(18,5),
(19,5),
(20,5),
(21,5),
(23,5);
/*!40000 ALTER TABLE `comunidad_no_trabaja` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `comunidad_personas_dependen`
--

DROP TABLE IF EXISTS `comunidad_personas_dependen`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `comunidad_personas_dependen` (
  `comunidad_id` int(10) unsigned NOT NULL,
  `personas_dependen_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`comunidad_id`,`personas_dependen_id`),
  KEY `personas_dependen_id` (`personas_dependen_id`),
  CONSTRAINT `1` FOREIGN KEY (`comunidad_id`) REFERENCES `p_comunidad` (`id`) ON DELETE CASCADE,
  CONSTRAINT `2` FOREIGN KEY (`personas_dependen_id`) REFERENCES `personas_dependen` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `comunidad_personas_dependen`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `comunidad_personas_dependen` WRITE;
/*!40000 ALTER TABLE `comunidad_personas_dependen` DISABLE KEYS */;
INSERT INTO `comunidad_personas_dependen` VALUES
(1,4),
(4,4),
(5,5),
(6,5),
(8,5),
(13,5),
(14,5),
(17,5),
(19,5),
(21,5),
(23,5),
(4,6),
(6,6),
(8,6),
(17,6),
(19,6),
(21,6),
(14,7),
(15,8),
(24,8),
(15,9),
(24,9),
(2,10),
(3,10),
(7,10),
(9,10),
(10,10),
(11,10),
(12,10),
(16,10),
(18,10),
(20,10),
(22,10),
(25,10);
/*!40000 ALTER TABLE `comunidad_personas_dependen` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `comunidad_servicio_medico`
--

DROP TABLE IF EXISTS `comunidad_servicio_medico`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `comunidad_servicio_medico` (
  `comunidad_id` int(10) unsigned NOT NULL,
  `servicio_medico_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`comunidad_id`,`servicio_medico_id`),
  KEY `servicio_medico_id` (`servicio_medico_id`),
  CONSTRAINT `1` FOREIGN KEY (`comunidad_id`) REFERENCES `p_comunidad` (`id`) ON DELETE CASCADE,
  CONSTRAINT `2` FOREIGN KEY (`servicio_medico_id`) REFERENCES `servicio_medico` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `comunidad_servicio_medico`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `comunidad_servicio_medico` WRITE;
/*!40000 ALTER TABLE `comunidad_servicio_medico` DISABLE KEYS */;
INSERT INTO `comunidad_servicio_medico` VALUES
(1,1),
(4,1),
(5,1),
(6,1),
(7,1),
(8,1),
(12,1),
(13,1),
(14,1),
(15,1),
(16,1),
(17,1),
(19,1),
(21,1),
(23,1),
(24,1),
(23,2),
(2,3),
(3,3),
(6,3),
(8,3),
(10,3),
(11,3),
(14,3),
(15,3),
(18,3),
(21,3),
(22,3),
(24,3),
(25,3),
(4,4),
(9,4),
(19,4),
(5,5),
(13,5),
(16,5),
(20,5),
(24,5);
/*!40000 ALTER TABLE `comunidad_servicio_medico` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `comunidad_sustento`
--

DROP TABLE IF EXISTS `comunidad_sustento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `comunidad_sustento` (
  `comunidad_id` int(10) unsigned NOT NULL,
  `sustento_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`comunidad_id`,`sustento_id`),
  KEY `sustento_id` (`sustento_id`),
  CONSTRAINT `1` FOREIGN KEY (`comunidad_id`) REFERENCES `p_comunidad` (`id`) ON DELETE CASCADE,
  CONSTRAINT `2` FOREIGN KEY (`sustento_id`) REFERENCES `sustento` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `comunidad_sustento`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `comunidad_sustento` WRITE;
/*!40000 ALTER TABLE `comunidad_sustento` DISABLE KEYS */;
INSERT INTO `comunidad_sustento` VALUES
(6,5),
(15,5),
(24,5),
(2,6),
(3,6),
(7,6),
(11,6),
(12,6),
(18,6),
(22,6),
(25,6),
(3,7),
(10,7),
(11,7),
(18,7),
(22,7),
(25,7),
(1,10),
(4,10),
(5,10),
(6,10),
(7,10),
(8,10),
(9,10),
(10,10),
(13,10),
(14,10),
(15,10),
(16,10),
(17,10),
(19,10),
(20,10),
(21,10),
(23,10),
(24,10);
/*!40000 ALTER TABLE `comunidad_sustento` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `conflicto`
--

DROP TABLE IF EXISTS `conflicto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `conflicto` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `conflicto`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `conflicto` WRITE;
/*!40000 ALTER TABLE `conflicto` DISABLE KEYS */;
INSERT INTO `conflicto` VALUES
(1,'Divorcio'),
(2,'Regímenes patrimoniales'),
(3,'Concubinato'),
(4,'Reconocimiento de paternidad'),
(5,'Pensión alimenticia'),
(6,'Guardia y custodia'),
(7,'Régimen de visitas y convivencias'),
(8,'Violencia familiar'),
(9,'Abuso sexual'),
(10,'Testamento'),
(11,'Sucesión testamentaria'),
(12,'Sucesión legítima'),
(13,'Regularización de bienes inmuebles'),
(14,'Liberación de hipoteca'),
(15,'División de copropiedad'),
(16,'Venta de bienes inmuebles'),
(17,'Contratos de donación'),
(18,'Arrendamiento'),
(19,'Poderes notariales'),
(20,'Condiciones de trabajo'),
(21,'Despidos injustificados'),
(22,'Finiquito y liquidación'),
(23,'Riesgos de trabajo e incapacidades'),
(24,'Violencia laboral'),
(25,'Jubilaciones y pensiones'),
(26,'Afore'),
(27,'Lesiones'),
(28,'Robo'),
(29,'Fraude y extorsión'),
(30,'Amenazas'),
(31,'Violencia de género y digital'),
(32,'Regularización de propiedad ejidal y/o comunal');
/*!40000 ALTER TABLE `conflicto` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `cursos`
--

DROP TABLE IF EXISTS `cursos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `cursos` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(40) NOT NULL,
  `tipo` enum('básica','media_superior') NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cursos`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `cursos` WRITE;
/*!40000 ALTER TABLE `cursos` DISABLE KEYS */;
INSERT INTO `cursos` VALUES
(1,'Alfabetización','básica'),
(2,'Primaria para niños/jóvenes (12-14)','básica'),
(3,'Regularización primaria','básica'),
(4,'Secundaria','básica'),
(5,'Regularización secundaria','básica'),
(6,'Prepa en línea','media_superior'),
(7,'Prepa abierta','media_superior'),
(8,'EXACER','media_superior'),
(9,'ECOEMS','media_superior'),
(10,'Rumbo a la uni','media_superior');
/*!40000 ALTER TABLE `cursos` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `cursos_materias`
--

DROP TABLE IF EXISTS `cursos_materias`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `cursos_materias` (
  `cursos_id` int(10) unsigned NOT NULL,
  `materias_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`cursos_id`,`materias_id`),
  KEY `materias_id` (`materias_id`),
  CONSTRAINT `1` FOREIGN KEY (`cursos_id`) REFERENCES `cursos` (`id`) ON UPDATE CASCADE,
  CONSTRAINT `2` FOREIGN KEY (`materias_id`) REFERENCES `materias` (`id`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cursos_materias`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `cursos_materias` WRITE;
/*!40000 ALTER TABLE `cursos_materias` DISABLE KEYS */;
INSERT INTO `cursos_materias` VALUES
(1,1),
(2,1),
(1,2),
(2,2),
(1,3),
(2,3),
(2,4),
(3,4),
(2,5),
(3,5),
(4,6),
(5,6),
(4,7),
(5,7),
(2,8),
(3,8),
(2,9),
(3,9),
(4,10),
(5,10),
(4,11),
(5,11),
(4,12),
(5,12),
(2,13),
(3,13),
(4,14),
(5,14),
(4,15),
(5,15),
(2,16),
(3,16),
(4,16),
(5,16),
(4,17),
(5,17),
(6,18),
(7,18),
(8,18),
(9,18),
(10,18),
(6,19),
(7,19),
(8,19),
(9,19),
(10,19),
(6,20),
(8,20),
(9,20),
(7,21),
(8,21),
(9,21),
(6,22),
(7,22),
(9,22),
(10,22),
(6,23),
(9,23),
(10,23),
(6,24),
(7,24),
(8,24),
(9,24),
(6,25),
(7,25),
(9,25),
(6,26),
(7,26),
(8,26),
(10,26),
(6,27),
(8,27),
(10,27),
(6,28),
(8,28),
(10,28),
(6,29),
(8,29),
(6,30),
(7,30),
(8,30),
(9,30),
(10,30),
(6,31),
(7,31),
(10,31),
(9,32),
(10,32);
/*!40000 ALTER TABLE `cursos_materias` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `difucion`
--

DROP TABLE IF EXISTS `difucion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `difucion` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `difucion`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `difucion` WRITE;
/*!40000 ALTER TABLE `difucion` DISABLE KEYS */;
INSERT INTO `difucion` VALUES
(1,'Anuncios impresos en comunidad'),
(2,'Centro Meneses'),
(3,'conocidos'),
(4,'Redes sociales facebool e instagram'),
(5,'Familia'),
(6,'Recomendación secundarias cercanas'),
(7,'Whatsapp');
/*!40000 ALTER TABLE `difucion` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `edicion`
--

DROP TABLE IF EXISTS `edicion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `edicion` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `evento_id` int(10) unsigned NOT NULL,
  `fecha` date DEFAULT NULL,
  `repo` varchar(2028) DEFAULT NULL,
  `locacion` enum('en_centro_meneses','afuera_de_centro_meneses') DEFAULT NULL,
  `lugar` varchar(50) DEFAULT NULL,
  `modalidad` enum('en_línea','presencial','itinerante','cine_club','otros') DEFAULT NULL,
  `modalidad_otro` varchar(50) DEFAULT NULL,
  `auditable` varchar(2028) DEFAULT NULL,
  `hombres` smallint(5) unsigned DEFAULT NULL,
  `mujeres` smallint(5) unsigned DEFAULT NULL,
  `no_binario` smallint(5) unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `evento_id` (`evento_id`),
  CONSTRAINT `1` FOREIGN KEY (`evento_id`) REFERENCES `evento` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `edicion`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `edicion` WRITE;
/*!40000 ALTER TABLE `edicion` DISABLE KEYS */;
/*!40000 ALTER TABLE `edicion` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `edicion_colonia`
--

DROP TABLE IF EXISTS `edicion_colonia`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `edicion_colonia` (
  `edicion_id` int(10) unsigned NOT NULL,
  `colonia_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`colonia_id`,`edicion_id`),
  KEY `edicion_id` (`edicion_id`),
  CONSTRAINT `1` FOREIGN KEY (`edicion_id`) REFERENCES `edicion` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `2` FOREIGN KEY (`colonia_id`) REFERENCES `colonia` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `edicion_colonia`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `edicion_colonia` WRITE;
/*!40000 ALTER TABLE `edicion_colonia` DISABLE KEYS */;
/*!40000 ALTER TABLE `edicion_colonia` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `eje`
--

DROP TABLE IF EXISTS `eje`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `eje` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eje`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `eje` WRITE;
/*!40000 ALTER TABLE `eje` DISABLE KEYS */;
INSERT INTO `eje` VALUES
(1,'eje jurídico I'),
(2,'eje jurídico II'),
(3,'eje proyectos I'),
(4,'eje proyectos II'),
(5,'eje nutrición I'),
(6,'eje nutrición II'),
(7,'eje nutrición III'),
(8,'eje psicología I'),
(9,'eje psicología II'),
(10,'eje Educación Básica'),
(11,'eje Educación Media Superior I'),
(12,'eje Educación Media Superior II'),
(13,'eje Psicopedagogía'),
(14,'eje Redes Vecinales'),
(15,'eje Orientación Médica'),
(16,'eje Educaciones'),
(17,'eje Salud Mental');
/*!40000 ALTER TABLE `eje` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `evento`
--

DROP TABLE IF EXISTS `evento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `evento` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) NOT NULL,
  `alcance` text DEFAULT NULL,
  `evaluacion` text DEFAULT NULL,
  `objetivos` text DEFAULT NULL,
  `pobl_obj_low` smallint(5) unsigned DEFAULT NULL,
  `pobl_obj_high` smallint(5) unsigned DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `evento`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `evento` WRITE;
/*!40000 ALTER TABLE `evento` DISABLE KEYS */;
/*!40000 ALTER TABLE `evento` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `evento_eje`
--

DROP TABLE IF EXISTS `evento_eje`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `evento_eje` (
  `evento_id` int(10) unsigned NOT NULL,
  `eje_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`evento_id`,`eje_id`),
  KEY `eje_id` (`eje_id`),
  CONSTRAINT `1` FOREIGN KEY (`eje_id`) REFERENCES `eje` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `2` FOREIGN KEY (`evento_id`) REFERENCES `evento` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `evento_eje`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `evento_eje` WRITE;
/*!40000 ALTER TABLE `evento_eje` DISABLE KEYS */;
/*!40000 ALTER TABLE `evento_eje` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `eventos_institucion`
--

DROP TABLE IF EXISTS `eventos_institucion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `eventos_institucion` (
  `institucion_id` int(10) unsigned NOT NULL,
  `evento_id` int(10) unsigned NOT NULL,
  `rol` enum('responsable_en_meneses','otro') NOT NULL,
  `otros` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`institucion_id`,`evento_id`),
  KEY `evento_id` (`evento_id`),
  CONSTRAINT `1` FOREIGN KEY (`institucion_id`) REFERENCES `instituciones` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `2` FOREIGN KEY (`evento_id`) REFERENCES `evento` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `eventos_institucion`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `eventos_institucion` WRITE;
/*!40000 ALTER TABLE `eventos_institucion` DISABLE KEYS */;
/*!40000 ALTER TABLE `eventos_institucion` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `expediente`
--

DROP TABLE IF EXISTS `expediente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `expediente` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `comunidad_id` int(10) unsigned NOT NULL,
  `contacto_emergencia` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `comunidad_id` (`comunidad_id`),
  CONSTRAINT `1` FOREIGN KEY (`comunidad_id`) REFERENCES `p_comunidad` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `expediente`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `expediente` WRITE;
/*!40000 ALTER TABLE `expediente` DISABLE KEYS */;
INSERT INTO `expediente` VALUES
(1,25,'5562629034'),
(2,18,'5589154502'),
(3,22,'5502060515');
/*!40000 ALTER TABLE `expediente` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `expediente_tutor`
--

DROP TABLE IF EXISTS `expediente_tutor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `expediente_tutor` (
  `expediente_id` int(10) unsigned NOT NULL,
  `comunidad_id` int(10) unsigned NOT NULL,
  `parentesco` enum('madre','padre','hermano','tio','abuelo','otro') NOT NULL,
  `otro` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`expediente_id`,`comunidad_id`),
  KEY `comunidad_id` (`comunidad_id`),
  CONSTRAINT `1` FOREIGN KEY (`comunidad_id`) REFERENCES `p_comunidad` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `2` FOREIGN KEY (`expediente_id`) REFERENCES `expediente` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `expediente_tutor`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `expediente_tutor` WRITE;
/*!40000 ALTER TABLE `expediente_tutor` DISABLE KEYS */;
INSERT INTO `expediente_tutor` VALUES
(1,21,'padre',NULL),
(2,23,'tio',NULL),
(3,15,'abuelo',NULL),
(3,24,'hermano',NULL);
/*!40000 ALTER TABLE `expediente_tutor` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `historial_colonia`
--

DROP TABLE IF EXISTS `historial_colonia`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `historial_colonia` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `colonia_id` int(10) unsigned NOT NULL,
  `fecha` timestamp NOT NULL,
  `comentario` text NOT NULL,
  PRIMARY KEY (`id`),
  KEY `colonia_id` (`colonia_id`),
  CONSTRAINT `1` FOREIGN KEY (`colonia_id`) REFERENCES `colonia` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `historial_colonia`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `historial_colonia` WRITE;
/*!40000 ALTER TABLE `historial_colonia` DISABLE KEYS */;
INSERT INTO `historial_colonia` VALUES
(1,1,'2025-04-01 00:00:00','Inicio de la construcción de parques por parte de la delegación'),
(2,2,'2025-04-01 00:00:00','Inicio de la construcción de parques por parte de la delegación'),
(3,1,'2025-11-01 00:00:00','Realizado el evento de día de muertos en la colonia'),
(4,3,'2025-11-01 00:00:00','Realizado el evento de día de muertos en la colonia'),
(5,3,'2026-08-15 00:00:00','Ocurrió una inundación. Muchas casas quedaron inundadas.');
/*!40000 ALTER TABLE `historial_colonia` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `historial_proyecto`
--

DROP TABLE IF EXISTS `historial_proyecto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `historial_proyecto` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `proyecto_id` int(10) unsigned NOT NULL,
  `fecha` timestamp NOT NULL,
  `comentario` text NOT NULL,
  PRIMARY KEY (`id`),
  KEY `proyecto_id` (`proyecto_id`),
  CONSTRAINT `1` FOREIGN KEY (`proyecto_id`) REFERENCES `proyecto` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `historial_proyecto`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `historial_proyecto` WRITE;
/*!40000 ALTER TABLE `historial_proyecto` DISABLE KEYS */;
INSERT INTO `historial_proyecto` VALUES
(1,1,'2025-04-03 00:00:00','Inicio del proyecto'),
(2,1,'2025-04-05 00:00:00','Reunión con alumnos para plantear ideas'),
(3,1,'2025-05-04 00:00:00','Implementación del primer huerto'),
(4,2,'2024-03-01 00:00:00','Inicio del proyecto'),
(5,2,'2024-06-10 00:00:00','Primeros diagnósticos implementados'),
(6,2,'2024-10-04 00:00:00','Proyecto finalizado'),
(7,3,'2021-02-23 00:00:00','Inicio del proyecto'),
(8,3,'2021-02-25 00:00:00','No se pudo reunir a alumnos de varias universidades para el proyecto, proyecto cancelado'),
(9,4,'2026-04-02 00:00:00','Proyecto iniciado'),
(10,4,'2026-04-10 00:00:00','Implementadas las estaciones para recolectar libros'),
(11,4,'2026-04-29 00:00:00','Colecta de libro completa'),
(12,4,'2026-05-02 00:00:00','Permiso para uso de lugar denegado, proyecto pausado hasta conseguir el permiso');
/*!40000 ALTER TABLE `historial_proyecto` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `inscripcion_curso`
--

DROP TABLE IF EXISTS `inscripcion_curso`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `inscripcion_curso` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `insc_edu_id` int(10) unsigned NOT NULL,
  `cursos_id` int(10) unsigned NOT NULL,
  `fecha_ingreso` date NOT NULL,
  `temporada` enum('primavera','otoño') NOT NULL,
  `estado` enum('activo','concluido','baja') NOT NULL,
  PRIMARY KEY (`id`),
  KEY `insc_edu_id` (`insc_edu_id`),
  KEY `cursos_id` (`cursos_id`),
  CONSTRAINT `1` FOREIGN KEY (`insc_edu_id`) REFERENCES `inscripciones_educativas` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `2` FOREIGN KEY (`cursos_id`) REFERENCES `cursos` (`id`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inscripcion_curso`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `inscripcion_curso` WRITE;
/*!40000 ALTER TABLE `inscripcion_curso` DISABLE KEYS */;
INSERT INTO `inscripcion_curso` VALUES
(1,1,1,'2026-01-15','primavera','activo'),
(2,2,2,'2025-08-20','otoño','concluido'),
(3,3,3,'2026-02-03','primavera','activo'),
(4,3,5,'2026-06-10','otoño','baja'),
(5,2,6,'2026-01-20','primavera','activo'),
(6,5,7,'2026-02-10','primavera','activo'),
(7,6,8,'2025-08-18','otoño','concluido'),
(8,4,9,'2025-08-25','otoño','concluido'),
(9,4,10,'2026-01-12','primavera','activo');
/*!40000 ALTER TABLE `inscripcion_curso` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `inscripcion_materia`
--

DROP TABLE IF EXISTS `inscripcion_materia`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `inscripcion_materia` (
  `insc_curso_id` int(10) unsigned NOT NULL,
  `materia_id` int(10) unsigned NOT NULL,
  `cursado` tinyint(1) NOT NULL,
  PRIMARY KEY (`insc_curso_id`,`materia_id`),
  KEY `materia_id` (`materia_id`),
  CONSTRAINT `1` FOREIGN KEY (`materia_id`) REFERENCES `materias` (`id`) ON UPDATE CASCADE,
  CONSTRAINT `2` FOREIGN KEY (`insc_curso_id`) REFERENCES `inscripcion_curso` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inscripcion_materia`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `inscripcion_materia` WRITE;
/*!40000 ALTER TABLE `inscripcion_materia` DISABLE KEYS */;
INSERT INTO `inscripcion_materia` VALUES
(1,1,1),
(1,2,1),
(1,3,0),
(2,1,1),
(2,2,1),
(2,3,1),
(2,4,1),
(2,5,1),
(2,8,1),
(2,9,1),
(2,13,1),
(2,16,1),
(3,4,1),
(3,5,0),
(3,8,1),
(3,9,0),
(3,13,1),
(3,16,0),
(4,6,1),
(4,7,1),
(4,10,0),
(4,11,0),
(4,12,0),
(4,14,0),
(4,15,0),
(4,16,0),
(4,17,0),
(5,18,1),
(5,19,1),
(5,20,0),
(5,22,1),
(5,23,0),
(5,24,1),
(5,25,1),
(5,26,0),
(5,27,1),
(5,28,0),
(5,29,1),
(5,30,1),
(5,31,0),
(6,18,1),
(6,19,0),
(6,21,1),
(6,22,1),
(6,24,0),
(6,25,1),
(6,26,1),
(6,30,0),
(6,31,1),
(7,18,1),
(7,19,1),
(7,20,1),
(7,21,1),
(7,24,1),
(7,26,1),
(7,27,1),
(7,28,1),
(7,29,1),
(7,30,1),
(8,18,1),
(8,19,1),
(8,20,1),
(8,21,1),
(8,22,1),
(8,23,1),
(8,24,1),
(8,25,1),
(8,30,1),
(8,32,1),
(9,18,1),
(9,19,1),
(9,22,0),
(9,23,1),
(9,26,1),
(9,27,0),
(9,28,1),
(9,30,1),
(9,31,0),
(9,32,1);
/*!40000 ALTER TABLE `inscripcion_materia` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `inscripciones_educativas`
--

DROP TABLE IF EXISTS `inscripciones_educativas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `inscripciones_educativas` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `comunidad_id` int(10) unsigned NOT NULL,
  `rfe` char(20) DEFAULT NULL,
  `curp` char(20) DEFAULT NULL,
  `matricula` char(20) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `comunidad_id` (`comunidad_id`),
  CONSTRAINT `1` FOREIGN KEY (`comunidad_id`) REFERENCES `p_comunidad` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inscripciones_educativas`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `inscripciones_educativas` WRITE;
/*!40000 ALTER TABLE `inscripciones_educativas` DISABLE KEYS */;
INSERT INTO `inscripciones_educativas` VALUES
(1,3,'RFE8K4M2P7XQ',NULL,NULL),
(2,7,'RFE3N9T5L1ZW',NULL,NULL),
(3,12,'RFE6P2Y8C4HD',NULL,NULL),
(4,2,'RFE7M3K9P2XA','GOML060412HDFNRN08','MEDU2026001'),
(5,5,'RFE4Q8T1N6WB','LOSA070821MDFRNR05',NULL),
(6,9,'RFE9C5Y2H7KD',NULL,'MEDU2026003'),
(7,14,'RFE2L6V8X3QZ','RAMJ050316HDFMRS07','MEDU2026004');
/*!40000 ALTER TABLE `inscripciones_educativas` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `instituciones`
--

DROP TABLE IF EXISTS `instituciones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `instituciones` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) NOT NULL,
  `nombre_contacto` varchar(50) DEFAULT NULL,
  `area` varchar(50) DEFAULT NULL,
  `universidad` tinyint(1) NOT NULL,
  `correo` varchar(100) DEFAULT NULL,
  `telefono` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `instituciones`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `instituciones` WRITE;
/*!40000 ALTER TABLE `instituciones` DISABLE KEYS */;
INSERT INTO `instituciones` VALUES
(1,'Departamento de Salud de la UNAM','Juan Pérez','Salud',0,'correosaludunam@gmail.com','5653019343'),
(2,'Universidad Iberoamericana','Rafael Gómez','Varios',1,'correoiberocontacto@gmail.com','5584939210'),
(3,'Hospital ABC','','Salud',0,'abccontacto@correo.com','5543201943'),
(4,'UAM','Departamento de la UAM','Varios',1,'uam@gmail.com','5543108453'),
(5,'Tecnológico de Monterrey','Carlos Soria','Varias',1,'tec@tec.com','');
/*!40000 ALTER TABLE `instituciones` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `involucrados_asesoria`
--

DROP TABLE IF EXISTS `involucrados_asesoria`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `involucrados_asesoria` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `asesoria_id` int(10) unsigned NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `familiar_directo` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `asesoria_id` (`asesoria_id`),
  CONSTRAINT `1` FOREIGN KEY (`asesoria_id`) REFERENCES `asesoria` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `involucrados_asesoria`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `involucrados_asesoria` WRITE;
/*!40000 ALTER TABLE `involucrados_asesoria` DISABLE KEYS */;
INSERT INTO `involucrados_asesoria` VALUES
(1,1,'María Robles Peralta',1),
(2,1,'Carlos Robles Peralta',1),
(3,1,'Teresa Peralta Gómez',0),
(4,2,'José Hernández Salgado',1),
(5,2,'Ana Salgado Ruiz',1),
(6,3,'Patricia Mendoza López',1),
(7,3,'Roberto Mendoza Cruz',0);
/*!40000 ALTER TABLE `involucrados_asesoria` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `list_padec_caso`
--

DROP TABLE IF EXISTS `list_padec_caso`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `list_padec_caso` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `list_padec_caso`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `list_padec_caso` WRITE;
/*!40000 ALTER TABLE `list_padec_caso` DISABLE KEYS */;
INSERT INTO `list_padec_caso` VALUES
(1,'Depresión'),
(2,'Ansiedad'),
(3,'Duelo'),
(4,'Abandono de estudios');
/*!40000 ALTER TABLE `list_padec_caso` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `mapeos`
--

DROP TABLE IF EXISTS `mapeos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `mapeos` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) DEFAULT NULL,
  `enlace` varchar(2048) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mapeos`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `mapeos` WRITE;
/*!40000 ALTER TABLE `mapeos` DISABLE KEYS */;
/*!40000 ALTER TABLE `mapeos` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `materias`
--

DROP TABLE IF EXISTS `materias`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `materias` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(40) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `materias`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `materias` WRITE;
/*!40000 ALTER TABLE `materias` DISABLE KEYS */;
INSERT INTO `materias` VALUES
(1,'LP'),
(2,'PE'),
(3,'MPE'),
(4,'LyC I'),
(5,'LyC II'),
(6,'LyC III'),
(7,'LyC IV'),
(8,'PM I'),
(9,'PM II'),
(10,'PM III'),
(11,'PM IV'),
(12,'PM V'),
(13,'VC I'),
(14,'VC II'),
(15,'VC III'),
(16,'DIV I'),
(17,'DIV II'),
(18,'Matemáticas'),
(19,'Lengua y comunicación'),
(20,'Ciencias naturales'),
(21,'Ciencias sociales'),
(22,'Inglés'),
(23,'Tecnologías de la información'),
(24,'Historia de México'),
(25,'Ética y ciudadanía'),
(26,'Lectura y escritura'),
(27,'Física'),
(28,'Química'),
(29,'Biología'),
(30,'Pensamiento crítico'),
(31,'Comunicación oral'),
(32,'Orientación vocacional');
/*!40000 ALTER TABLE `materias` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `migrations` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=140 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES
(1,'2026_11_28_233232_create_a_familiar_table',0),
(2,'2026_11_28_233232_create_a_juridica_table',0),
(3,'2026_11_28_233232_create_area_table',0),
(4,'2026_11_28_233232_create_asesoria_table',0),
(5,'2026_11_28_233232_create_asesoria_conflicto_table',0),
(6,'2026_11_28_233232_create_asesoria_rama_table',0),
(7,'2026_11_28_233232_create_caso_table',0),
(8,'2026_11_28_233232_create_caso_motivo_table',0),
(9,'2026_11_28_233232_create_colonia_table',0),
(10,'2026_11_28_233232_create_comunidad_difucion_table',0),
(11,'2026_11_28_233232_create_comunidad_no_trabaja_table',0),
(12,'2026_11_28_233232_create_comunidad_personas_dependen_table',0),
(13,'2026_11_28_233232_create_comunidad_servicio_medico_table',0),
(14,'2026_11_28_233232_create_comunidad_sustento_table',0),
(15,'2026_11_28_233232_create_conflicto_table',0),
(16,'2026_11_28_233232_create_cursos_table',0),
(17,'2026_11_28_233232_create_cursos_materias_table',0),
(18,'2026_11_28_233232_create_difucion_table',0),
(19,'2026_11_28_233232_create_edicion_table',0),
(20,'2026_11_28_233232_create_edicion_colonia_table',0),
(21,'2026_11_28_233232_create_eje_table',0),
(22,'2026_11_28_233232_create_evento_table',0),
(23,'2026_11_28_233232_create_evento_eje_table',0),
(24,'2026_11_28_233232_create_eventos_institucion_table',0),
(25,'2026_11_28_233232_create_expediente_table',0),
(26,'2026_11_28_233232_create_expediente_tutor_table',0),
(27,'2026_11_28_233232_create_historial_colonia_table',0),
(28,'2026_11_28_233232_create_historial_proyecto_table',0),
(29,'2026_11_28_233232_create_inscripcion_curso_table',0),
(30,'2026_11_28_233232_create_inscripcion_materia_table',0),
(31,'2026_11_28_233232_create_inscripciones_educativas_table',0),
(32,'2026_11_28_233232_create_instituciones_table',0),
(33,'2026_11_28_233232_create_involucrados_asesoria_table',0),
(34,'2026_11_28_233232_create_list_padec_caso_table',0),
(35,'2026_11_28_233232_create_mapeos_table',0),
(36,'2026_11_28_233232_create_materias_table',0),
(37,'2026_11_28_233232_create_no_trabaja_table',0),
(38,'2026_11_28_233232_create_p_centro_table',0),
(39,'2026_11_28_233232_create_p_comunidad_table',0),
(40,'2026_11_28_233232_create_p_externo_table',0),
(41,'2026_11_28_233232_create_participaciones_table',0),
(42,'2026_11_28_233232_create_personas_dependen_table',0),
(43,'2026_11_28_233232_create_problem_colonia_table',0),
(44,'2026_11_28_233232_create_problematica_proyecto_table',0),
(45,'2026_11_28_233232_create_problematicas_table',0),
(46,'2026_11_28_233232_create_proc_grup_table',0),
(47,'2026_11_28_233232_create_proyecto_table',0),
(48,'2026_11_28_233232_create_proyecto_colonia_table',0),
(49,'2026_11_28_233232_create_proyecto_eje_table',0),
(50,'2026_11_28_233232_create_proyecto_institucion_table',0),
(51,'2026_11_28_233232_create_rama_table',0),
(52,'2026_11_28_233232_create_responsabilidad_table',0),
(53,'2026_11_28_233232_create_responsabilidad_eje_table',0),
(54,'2026_11_28_233232_create_rol_evento_centro_table',0),
(55,'2026_11_28_233232_create_rol_evento_comunidad_table',0),
(56,'2026_11_28_233232_create_rol_evento_externo_table',0),
(57,'2026_11_28_233232_create_rol_proyecto_centro_table',0),
(58,'2026_11_28_233232_create_rol_proyecto_comunidad_table',0),
(59,'2026_11_28_233232_create_rol_proyecto_externo_table',0),
(60,'2026_11_28_233232_create_rol_taller_centro_table',0),
(61,'2026_11_28_233232_create_rol_taller_comunidad_table',0),
(62,'2026_11_28_233232_create_rol_taller_externo_table',0),
(63,'2026_11_28_233232_create_seguimiento_caso_table',0),
(64,'2026_11_28_233232_create_seguimiento_centro_table',0),
(65,'2026_11_28_233232_create_seguimiento_externo_table',0),
(66,'2026_11_28_233232_create_servicio_medico_table',0),
(67,'2026_11_28_233232_create_sustento_table',0),
(68,'2026_11_28_233232_create_taller_table',0),
(69,'2026_11_28_233232_create_taller_eje_table',0),
(70,'2026_11_28_233232_create_taller_gen_table',0),
(71,'2026_11_28_233232_create_taller_grupos_table',0),
(72,'2026_11_28_233232_create_taller_institucion_table',0),
(73,'2026_11_28_233232_create_talleres_proc_grup_table',0),
(74,'2026_11_28_233232_create_talleres_proc_grup_grupos_table',0),
(75,'2026_11_28_233232_create_tallerista_centro_table',0),
(76,'2026_11_28_233232_create_tallerista_comunidad_table',0),
(77,'2026_11_28_233232_create_tallerista_externo_table',0),
(78,'2026_11_28_233232_create_tallerista_proc_grup_centro_table',0),
(79,'2026_11_28_233232_create_tallerista_proc_grup_externo_table',0),
(80,'2026_11_28_233235_add_foreign_keys_to_a_familiar_table',0),
(81,'2026_11_28_233235_add_foreign_keys_to_a_juridica_table',0),
(82,'2026_11_28_233235_add_foreign_keys_to_area_table',0),
(83,'2026_11_28_233235_add_foreign_keys_to_asesoria_conflicto_table',0),
(84,'2026_11_28_233235_add_foreign_keys_to_asesoria_rama_table',0),
(85,'2026_11_28_233235_add_foreign_keys_to_caso_table',0),
(86,'2026_11_28_233235_add_foreign_keys_to_caso_motivo_table',0),
(87,'2026_11_28_233235_add_foreign_keys_to_comunidad_difucion_table',0),
(88,'2026_11_28_233235_add_foreign_keys_to_comunidad_no_trabaja_table',0),
(89,'2026_11_28_233235_add_foreign_keys_to_comunidad_personas_dependen_table',0),
(90,'2026_11_28_233235_add_foreign_keys_to_comunidad_servicio_medico_table',0),
(91,'2026_11_28_233235_add_foreign_keys_to_comunidad_sustento_table',0),
(92,'2026_11_28_233235_add_foreign_keys_to_cursos_materias_table',0),
(93,'2026_11_28_233235_add_foreign_keys_to_edicion_table',0),
(94,'2026_11_28_233235_add_foreign_keys_to_edicion_colonia_table',0),
(95,'2026_11_28_233235_add_foreign_keys_to_evento_eje_table',0),
(96,'2026_11_28_233235_add_foreign_keys_to_eventos_institucion_table',0),
(97,'2026_11_28_233235_add_foreign_keys_to_expediente_table',0),
(98,'2026_11_28_233235_add_foreign_keys_to_expediente_tutor_table',0),
(99,'2026_11_28_233235_add_foreign_keys_to_historial_colonia_table',0),
(100,'2026_11_28_233235_add_foreign_keys_to_historial_proyecto_table',0),
(101,'2026_11_28_233235_add_foreign_keys_to_inscripcion_curso_table',0),
(102,'2026_11_28_233235_add_foreign_keys_to_inscripcion_materia_table',0),
(103,'2026_11_28_233235_add_foreign_keys_to_inscripciones_educativas_table',0),
(104,'2026_11_28_233235_add_foreign_keys_to_involucrados_asesoria_table',0),
(105,'2026_11_28_233235_add_foreign_keys_to_p_comunidad_table',0),
(106,'2026_11_28_233235_add_foreign_keys_to_p_externo_table',0),
(107,'2026_11_28_233235_add_foreign_keys_to_participaciones_table',0),
(108,'2026_11_28_233235_add_foreign_keys_to_problem_colonia_table',0),
(109,'2026_11_28_233235_add_foreign_keys_to_problematica_proyecto_table',0),
(110,'2026_11_28_233235_add_foreign_keys_to_proc_grup_table',0),
(111,'2026_11_28_233235_add_foreign_keys_to_proyecto_colonia_table',0),
(112,'2026_11_28_233235_add_foreign_keys_to_proyecto_eje_table',0),
(113,'2026_11_28_233235_add_foreign_keys_to_proyecto_institucion_table',0),
(114,'2026_11_28_233235_add_foreign_keys_to_responsabilidad_table',0),
(115,'2026_11_28_233235_add_foreign_keys_to_responsabilidad_eje_table',0),
(116,'2026_11_28_233235_add_foreign_keys_to_rol_evento_centro_table',0),
(117,'2026_11_28_233235_add_foreign_keys_to_rol_evento_comunidad_table',0),
(118,'2026_11_28_233235_add_foreign_keys_to_rol_evento_externo_table',0),
(119,'2026_11_28_233235_add_foreign_keys_to_rol_proyecto_centro_table',0),
(120,'2026_11_28_233235_add_foreign_keys_to_rol_proyecto_comunidad_table',0),
(121,'2026_11_28_233235_add_foreign_keys_to_rol_proyecto_externo_table',0),
(122,'2026_11_28_233235_add_foreign_keys_to_rol_taller_centro_table',0),
(123,'2026_11_28_233235_add_foreign_keys_to_rol_taller_comunidad_table',0),
(124,'2026_11_28_233235_add_foreign_keys_to_rol_taller_externo_table',0),
(125,'2026_11_28_233235_add_foreign_keys_to_seguimiento_caso_table',0),
(126,'2026_11_28_233235_add_foreign_keys_to_seguimiento_centro_table',0),
(127,'2026_11_28_233235_add_foreign_keys_to_seguimiento_externo_table',0),
(128,'2026_11_28_233235_add_foreign_keys_to_taller_eje_table',0),
(129,'2026_11_28_233235_add_foreign_keys_to_taller_gen_table',0),
(130,'2026_11_28_233235_add_foreign_keys_to_taller_grupos_table',0),
(131,'2026_11_28_233235_add_foreign_keys_to_taller_institucion_table',0),
(132,'2026_11_28_233235_add_foreign_keys_to_talleres_proc_grup_table',0),
(133,'2026_11_28_233235_add_foreign_keys_to_talleres_proc_grup_grupos_table',0),
(134,'2026_11_28_233235_add_foreign_keys_to_tallerista_centro_table',0),
(135,'2026_11_28_233235_add_foreign_keys_to_tallerista_comunidad_table',0),
(136,'2026_11_28_233235_add_foreign_keys_to_tallerista_externo_table',0),
(137,'2026_11_28_233235_add_foreign_keys_to_tallerista_proc_grup_centro_table',0),
(138,'2026_11_28_233235_add_foreign_keys_to_tallerista_proc_grup_externo_table',0),
(139,'2026_11_28_233239_create_sessions_table',1);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `no_trabaja`
--

DROP TABLE IF EXISTS `no_trabaja`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `no_trabaja` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `no_trabaja`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `no_trabaja` WRITE;
/*!40000 ALTER TABLE `no_trabaja` DISABLE KEYS */;
INSERT INTO `no_trabaja` VALUES
(1,'Becas y/o apoyos'),
(2,'Conyugues'),
(3,'Familiares'),
(4,'Pensión'),
(5,'No aplica');
/*!40000 ALTER TABLE `no_trabaja` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `p_centro`
--

DROP TABLE IF EXISTS `p_centro`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `p_centro` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(40) NOT NULL,
  `ap_pat` varchar(40) NOT NULL,
  `ap_mat` varchar(40) DEFAULT NULL,
  `cargo` enum('coordinador_general','asistente_de_coordinación','administración','recepción','coordinador','responsable') DEFAULT NULL,
  `usuario` varchar(20) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `usuario` (`usuario`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `p_centro`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `p_centro` WRITE;
/*!40000 ALTER TABLE `p_centro` DISABLE KEYS */;
INSERT INTO `p_centro` VALUES
(1,'Fabiana','Robles',NULL,'coordinador_general',NULL,NULL,NULL),
(2,'Leonardo','Pérez',NULL,'asistente_de_coordinación',NULL,NULL,NULL),
(3,'Bárbara','Ávila',NULL,'administración',NULL,NULL,NULL),
(4,'Diego','Enguilo',NULL,'recepción',NULL,NULL,NULL),
(5,'Sofía','Márquez',NULL,'coordinador','sofia.marquez','$2y$12$wb0FqJXhimETw9lq.UOlnuScIz4oxj6dF1iomixjhEJd81tioM/zK',NULL),
(6,'Efrain','Becerra',NULL,'responsable',NULL,NULL,NULL),
(7,'Janine','Montes',NULL,'responsable',NULL,NULL,NULL),
(8,'Ximena','González',NULL,'responsable',NULL,NULL,NULL),
(9,'Alberto','Haro',NULL,'responsable',NULL,NULL,NULL),
(10,'Juán','Pérez',NULL,'responsable',NULL,NULL,NULL),
(11,'Javier','Robles',NULL,'responsable',NULL,NULL,NULL),
(12,'Omar','Campero',NULL,'responsable',NULL,NULL,NULL),
(13,'Diego','Ballesteros',NULL,'coordinador',NULL,NULL,NULL),
(14,'Jennifer','Dergal',NULL,'coordinador',NULL,NULL,NULL);
/*!40000 ALTER TABLE `p_centro` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `p_comunidad`
--

DROP TABLE IF EXISTS `p_comunidad`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `p_comunidad` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(40) NOT NULL,
  `ap_pat` varchar(40) NOT NULL,
  `ap_mat` varchar(40) DEFAULT NULL,
  `genero` enum('masculino','femenino','no_binario') NOT NULL,
  `birth_date` date NOT NULL,
  `estado_civil` enum('soltero','casado','divorciado','viudo','unión_libre') DEFAULT NULL,
  `num_hijos` tinyint(3) unsigned DEFAULT NULL,
  `nv_escolar` enum('ninguna','primaria','secundaria','carrera_técnica','preparatoria','tsu','licenciatura','maestría','doctorado') DEFAULT NULL,
  `ocupacion` varchar(50) DEFAULT NULL,
  `direccion` varchar(200) DEFAULT NULL,
  `colonia_id` int(10) unsigned DEFAULT NULL,
  `colonia_otro` varchar(50) DEFAULT NULL,
  `alcaldia` enum('álvaro_obregón','azcapotzalco','benito_juárez','coyoacán','cuajimalpa_de_morelos','cuauhtémoc','gustavo_a_madero','iztacalco','iztapalapa','la_magdalena_contreras','miguel_hidalgo','milpa_alta','tláhuac','tlalpan','venustiano_carranza','xochimilco','otro') DEFAULT NULL,
  `alcaldia_otro` varchar(50) DEFAULT NULL,
  `telefono_casa` varchar(20) DEFAULT NULL,
  `telefono_celular` varchar(20) DEFAULT NULL,
  `correo` varchar(100) DEFAULT NULL,
  `ingreso_mensual` enum('1000_2000','2500_4000','4000_5500','5500_7000','7000_8500','8500_10000','10000_20000','más_de_20000','no_aplica') DEFAULT NULL,
  `tipo_hogar` enum('familiar','prestada','propia','rentada') DEFAULT NULL,
  `tipo_vivienda` enum('casa','departamento','cuarto') DEFAULT NULL,
  `habitantes_menos_18` tinyint(3) unsigned DEFAULT NULL,
  `habitantes_mas_18` tinyint(3) unsigned DEFAULT NULL,
  `habitantes_mas_60` tinyint(3) unsigned DEFAULT NULL,
  `lider` tinyint(1) NOT NULL,
  `saberes` varchar(255) DEFAULT NULL,
  `temporada` enum('primavera','otoño') NOT NULL,
  `anio` year(4) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `colonia_id` (`colonia_id`),
  CONSTRAINT `1` FOREIGN KEY (`colonia_id`) REFERENCES `colonia` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `p_comunidad`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `p_comunidad` WRITE;
/*!40000 ALTER TABLE `p_comunidad` DISABLE KEYS */;
INSERT INTO `p_comunidad` VALUES
(1,'René','Guevara','Robles','masculino','2004-11-10','soltero',0,'preparatoria','Estudiante','Calle Reforma 124',1,NULL,'coyoacán',NULL,NULL,'5565654433','lucca.mayorga@example.com','4000_5500','familiar','casa',1,3,NULL,1,'Sabe sobre modelado en 3D','otoño',2026),
(2,'Ana','Becerra','Ortega','femenino','2004-04-19','soltero',0,'preparatoria','Estudiante',NULL,1,NULL,'iztapalapa',NULL,NULL,'5510111213',NULL,NULL,'rentada','departamento',2,2,NULL,1,NULL,'primavera',2026),
(3,'Katia','Flores','Yamasaki','femenino','2011-06-20',NULL,NULL,'secundaria',NULL,NULL,2,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'familiar','casa',3,2,1,0,NULL,'primavera',2026),
(4,'Karla','Robledo','Gómez','femenino','2007-03-31','soltero',0,'secundaria','Artesana','Av. Hidalgo 87',2,'Zona Centro','cuauhtémoc',NULL,NULL,'5568659898','karen.gonzalez@example.com',NULL,'familiar','casa',1,4,NULL,0,'Puede dar talleres sobre manualidades','primavera',2026),
(5,'José','Castillo','Gaitán','masculino','1984-12-17','casado',2,'licenciatura','Comerciante','Calle Morelos 231',2,NULL,'iztapalapa',NULL,'5556781234','5512346789',NULL,'10000_20000','propia','casa',2,2,NULL,0,NULL,'primavera',2026),
(6,'María','Gamboa','Mayorga','femenino','1965-09-24','viudo',3,'preparatoria','Comerciante',NULL,2,NULL,'tlalpan',NULL,NULL,'5545678901',NULL,'5500_7000','propia','casa',1,3,1,1,NULL,'otoño',2025),
(7,'Paulo','Gómez','Herrera','masculino','2004-10-16','soltero',0,'preparatoria','Estudiante',NULL,1,NULL,NULL,NULL,NULL,'5534567812','paulo.gomez@example.com','2500_4000','familiar','departamento',1,3,NULL,0,'Puede dar talleres de guitarra clásica','otoño',2026),
(8,'Emiliano','Siénega','Ortiz','masculino','1972-11-18','casado',4,'primaria','Carpintero','Calle de los Pinos 56',1,NULL,'álvaro_obregón',NULL,'5551234567','5523456789',NULL,'7000_8500','propia','casa',2,3,1,1,NULL,'otoño',2026),
(9,'Leonel','Lora','Vázquez','masculino','2005-01-04','soltero',NULL,'preparatoria','Cocinero',NULL,1,NULL,'coyoacán',NULL,NULL,'5576543210',NULL,NULL,'rentada','cuarto',0,2,NULL,0,'Puede dar clases de cocina saludable','otoño',2026),
(10,'Javier','Olvera','Robles','masculino','2003-07-01','soltero',NULL,'secundaria','Ayudante general',NULL,3,NULL,NULL,NULL,NULL,'5598765432',NULL,'4000_5500','familiar','casa',2,3,NULL,0,NULL,'otoño',2026),
(11,'Giovanni','Corona','Ordoñez','masculino','2004-06-26',NULL,NULL,'primaria',NULL,NULL,2,NULL,NULL,NULL,NULL,'5519876543',NULL,NULL,'familiar','departamento',1,4,NULL,0,NULL,'otoño',2026),
(12,'Rosa Elena','Camposeco','Vidal','femenino','2007-03-31','soltero',0,'primaria','Estudiante','Calle Zaragoza 145',2,NULL,NULL,NULL,NULL,'5587654321','rosa.vidal@example.com',NULL,'prestada','casa',2,2,NULL,0,NULL,'otoño',2026),
(13,'Bárbara','Ortiz','Beltrán','femenino','2000-05-02','unión_libre',1,'licenciatura','Diseñadora','Calle Universidad 78',1,NULL,'benito_juárez',NULL,NULL,'5522334455',NULL,'8500_10000','rentada','departamento',1,2,NULL,0,NULL,'otoño',2026),
(14,'Guadalupe','Salcido','Nájera','femenino','1999-02-28','casado',2,'primaria','Comerciante',NULL,3,NULL,'tláhuac',NULL,NULL,'5543219876',NULL,'5500_7000','propia','casa',2,2,NULL,1,NULL,'otoño',2026),
(15,'Fernando','Castellanos',NULL,'masculino','1956-09-09','viudo',3,'secundaria','Carpintero','Calle Morelos 312',3,NULL,'milpa_alta',NULL,'5559871234','5512349876',NULL,'4000_5500','propia','casa',0,3,1,0,'Puede dar talleres de carpintería','otoño',2025),
(16,'Daniela','Mendoza','Ríos','femenino','1998-08-14','soltero',0,'licenciatura','Enfermera','Calle Naranjos 45',1,NULL,'coyoacán',NULL,NULL,'5534216789','daniela.mendoza@example.com','10000_20000','rentada','departamento',0,2,NULL,0,NULL,'otoño',2026),
(17,'Ricardo','Núñez','Salgado','masculino','1988-01-27','casado',2,'preparatoria','Electricista',NULL,2,NULL,NULL,NULL,NULL,'5523457812',NULL,'7000_8500','propia','casa',2,2,NULL,1,'Conocimientos básicos de instalaciones eléctricas','otoño',2026),
(18,'Sofía','Ramírez','López','femenino','2010-12-03',NULL,NULL,'secundaria',NULL,NULL,3,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'familiar','casa',3,2,1,0,NULL,'otoño',2026),
(19,'Óscar','Valdez','Mora','masculino','1979-05-22','unión_libre',3,'secundaria','Albañil','Calle Encinos 102',1,NULL,'iztapalapa',NULL,'5554321098','5598123456',NULL,'5500_7000','propia','casa',3,2,NULL,0,NULL,'otoño',2026),
(20,'Valeria','Santos','Pérez','femenino','2002-09-11','soltero',0,'licenciatura','Diseñadora gráfica',NULL,2,NULL,NULL,NULL,NULL,NULL,'valeria.santos@example.com',NULL,'familiar','departamento',0,4,NULL,0,'Diseño gráfico y edición de imágenes','otoño',2026),
(21,'Miguel Ángel','Torres','Fuentes','masculino','1968-03-06','casado',4,'primaria','Vendedor',NULL,3,NULL,'tlalpan',NULL,NULL,'5545671238',NULL,'2500_4000','propia','casa',1,4,1,1,NULL,'otoño',2026),
(22,'Camila','Herrera','Vega','femenino','2006-07-19','soltero',NULL,'preparatoria','Estudiante','Av. Revolución 214',1,NULL,NULL,NULL,NULL,'5512345609',NULL,NULL,'familiar','casa',2,3,NULL,0,NULL,'otoño',2026),
(23,'Arturo','Pineda',NULL,'masculino','1991-11-30','divorciado',1,'carrera_técnica','Técnico en mantenimiento',NULL,2,NULL,NULL,NULL,NULL,'5587650192',NULL,'8500_10000','rentada','departamento',1,1,NULL,0,'Reparación y mantenimiento de equipos','otoño',2026),
(24,'Elena','Morales','Cervantes','femenino','1959-04-17','viudo',3,'secundaria',NULL,'Calle Morelos 67',3,NULL,'xochimilco',NULL,'5556789012',NULL,NULL,'1000_2000','propia','casa',0,3,1,1,NULL,'otoño',2026),
(25,'Andrés','Cortés','Mendoza','masculino','2012-02-25',NULL,NULL,'primaria',NULL,NULL,1,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'familiar','casa',4,2,NULL,0,NULL,'otoño',2026);
/*!40000 ALTER TABLE `p_comunidad` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `p_externo`
--

DROP TABLE IF EXISTS `p_externo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `p_externo` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(40) NOT NULL,
  `ap_pat` varchar(40) NOT NULL,
  `ap_mat` varchar(40) DEFAULT NULL,
  `responsabilidad_id` int(10) unsigned DEFAULT NULL,
  `universidad_id` int(10) unsigned DEFAULT NULL,
  `correo` varchar(100) DEFAULT NULL,
  `matricula` varchar(30) DEFAULT NULL,
  `carrera` varchar(50) DEFAULT NULL,
  `usuario` varchar(20) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `usuario` (`usuario`),
  KEY `universidad_id` (`universidad_id`),
  KEY `responsabilidad_id` (`responsabilidad_id`),
  CONSTRAINT `1` FOREIGN KEY (`universidad_id`) REFERENCES `instituciones` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `2` FOREIGN KEY (`responsabilidad_id`) REFERENCES `responsabilidad` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `p_externo`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `p_externo` WRITE;
/*!40000 ALTER TABLE `p_externo` DISABLE KEYS */;
INSERT INTO `p_externo` VALUES
(1,'Leo','González','Yamada',2,2,'correodeleo@gmail.com','258212-1','Ing. mecatrónica','leo.externo','$2y$12$qn.vTBvJ0KDu5PG87nVH5ejI/zLNS3AAapvUBtG0GvL3WaORHdmcO',NULL),
(2,'Manuel','Osorio','de la Cruz',3,2,'correovictor@gmail.com','258212-1','Ing. telecom','vic.externo','$2y$12$RNqKF2V0BYgPnK8CRftvOO73OW1JLQqu1lWxQUEqpKgAh6mfWlJKm',NULL),
(3,'Paulo','Quiroz','González',4,2,'correfer@gmail.com','23432-A','Ing. telecom','fer.externo','$2y$12$MnnImlIa8NspYO0A0IwcHeYj5uapMBrHH1wKKDP1l/McIpIwNuN6O',NULL),
(4,'Karla','Guzmán','Gallardo',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),
(5,'Mauricio','Molina','Chávez',6,2,'correomauolg@gmail.com','24567-B','Ing. Mecatrónica y producción',NULL,NULL,NULL),
(6,'Camila','Caballero','Molano',4,4,'correocamila@gmail.com','2FR34A','Psicología',NULL,NULL,NULL);
/*!40000 ALTER TABLE `p_externo` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `participaciones`
--

DROP TABLE IF EXISTS `participaciones`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `participaciones` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `externo_id` int(10) unsigned NOT NULL,
  `temporada` enum('primavera','otoño') NOT NULL,
  `anio` year(4) NOT NULL,
  `aport` text DEFAULT NULL,
  `tipo` enum('servicio_social','voluntariado','prácticas_profecionales','prácticas_de_psicología','materias_de_inmersión') NOT NULL,
  PRIMARY KEY (`id`),
  KEY `externo_id` (`externo_id`),
  CONSTRAINT `1` FOREIGN KEY (`externo_id`) REFERENCES `p_externo` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `participaciones`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `participaciones` WRITE;
/*!40000 ALTER TABLE `participaciones` DISABLE KEYS */;
INSERT INTO `participaciones` VALUES
(1,1,'otoño',2026,'Desarrollo del proyecto Observatorio Comunitario','servicio_social'),
(2,2,'otoño',2025,'Aporte en planeación del evento aniversario MENESES','voluntariado'),
(3,2,'primavera',2026,'Impartió clases de matemáticas','servicio_social'),
(4,2,'otoño',2026,'Encuestó a la comunidad para el proyecto x','prácticas_profecionales'),
(5,3,'otoño',2026,'Apoyo en cursos de alfabetización','voluntariado'),
(6,5,'otoño',2021,'Logística para taller','voluntariado'),
(7,5,'otoño',2025,'Fundación de proyecto de cine barrio','servicio_social'),
(8,6,'otoño',2026,'Participación en talleres de psicopedagogía','prácticas_de_psicología');
/*!40000 ALTER TABLE `participaciones` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `personas_dependen`
--

DROP TABLE IF EXISTS `personas_dependen`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `personas_dependen` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `personas_dependen`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `personas_dependen` WRITE;
/*!40000 ALTER TABLE `personas_dependen` DISABLE KEYS */;
INSERT INTO `personas_dependen` VALUES
(1,'Abuela'),
(2,'Abuelo'),
(3,'Conyugue'),
(4,'Hermanos/as'),
(5,'Hijos/as'),
(6,'Madre'),
(7,'Padre'),
(8,'Nietos/as'),
(9,'Sobrnidos/as'),
(10,'No aplica');
/*!40000 ALTER TABLE `personas_dependen` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `problem_colonia`
--

DROP TABLE IF EXISTS `problem_colonia`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `problem_colonia` (
  `problematica_id` int(10) unsigned NOT NULL,
  `colonia_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`colonia_id`,`problematica_id`),
  KEY `problematica_id` (`problematica_id`),
  CONSTRAINT `1` FOREIGN KEY (`colonia_id`) REFERENCES `colonia` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `2` FOREIGN KEY (`problematica_id`) REFERENCES `problematicas` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `problem_colonia`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `problem_colonia` WRITE;
/*!40000 ALTER TABLE `problem_colonia` DISABLE KEYS */;
INSERT INTO `problem_colonia` VALUES
(1,1),
(3,2),
(4,2),
(5,2),
(5,3),
(6,3),
(7,3);
/*!40000 ALTER TABLE `problem_colonia` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `problematica_proyecto`
--

DROP TABLE IF EXISTS `problematica_proyecto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `problematica_proyecto` (
  `problematica_id` int(10) unsigned NOT NULL,
  `proyecto_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`problematica_id`,`proyecto_id`),
  KEY `proyecto_id` (`proyecto_id`),
  CONSTRAINT `1` FOREIGN KEY (`proyecto_id`) REFERENCES `proyecto` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `2` FOREIGN KEY (`problematica_id`) REFERENCES `problematicas` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `problematica_proyecto`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `problematica_proyecto` WRITE;
/*!40000 ALTER TABLE `problematica_proyecto` DISABLE KEYS */;
INSERT INTO `problematica_proyecto` VALUES
(3,1),
(2,2),
(3,2),
(2,3),
(3,3),
(1,4);
/*!40000 ALTER TABLE `problematica_proyecto` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `problematicas`
--

DROP TABLE IF EXISTS `problematicas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `problematicas` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `problematicas`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `problematicas` WRITE;
/*!40000 ALTER TABLE `problematicas` DISABLE KEYS */;
INSERT INTO `problematicas` VALUES
(1,'Analfabetismo'),
(2,'Diabetes'),
(3,'Desnutrición'),
(4,'Inseguridad'),
(5,'Falta de acceso a la educación'),
(6,'Falta de acceso a la salud'),
(7,'Falta de acceso a servicios básicos'),
(8,'Inundaciones constantes');
/*!40000 ALTER TABLE `problematicas` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `proc_grup`
--

DROP TABLE IF EXISTS `proc_grup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `proc_grup` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(30) DEFAULT NULL,
  `participacion_id` int(10) unsigned DEFAULT NULL,
  `responsable_otro` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `participacion_id` (`participacion_id`),
  CONSTRAINT `1` FOREIGN KEY (`participacion_id`) REFERENCES `participaciones` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `proc_grup`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `proc_grup` WRITE;
/*!40000 ALTER TABLE `proc_grup` DISABLE KEYS */;
/*!40000 ALTER TABLE `proc_grup` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `proyecto`
--

DROP TABLE IF EXISTS `proyecto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `proyecto` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) NOT NULL,
  `fecha_inicio` date NOT NULL,
  `fecha_fin` date DEFAULT NULL,
  `antecedentes` text DEFAULT NULL,
  `objetivos` text DEFAULT NULL,
  `alcance` text DEFAULT NULL,
  `evaluacion` text DEFAULT NULL,
  `observacion` text DEFAULT NULL,
  `repo` varchar(2048) DEFAULT NULL,
  `auditable` varchar(2048) DEFAULT NULL,
  `prioritario` tinyint(1) DEFAULT NULL,
  `estado` enum('en_proceso','concluido','cancelado','pausado') NOT NULL,
  `pobl_obj_low` smallint(5) unsigned DEFAULT NULL,
  `pobl_obj_high` smallint(5) unsigned DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `proyecto`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `proyecto` WRITE;
/*!40000 ALTER TABLE `proyecto` DISABLE KEYS */;
INSERT INTO `proyecto` VALUES
(1,'Huertos Comunitarios','2025-04-03',NULL,'Varias colonias del Pueblo Santa Fe reportaron falta de acceso a alimentos frescos y espacios verdes comunitarios durante los diagnósticos realizados por el centro en 2024.','Habilitar huertos comunitarios en al menos dos colonias, capacitar a familias en producción de alimentos a pequeña escala, y fomentar el uso de espacios públicos para actividades colectivas.','El proyecto cubre inicialmente las colonias Loma Bonita y Vista Hermosa, con posibilidad de extenderse a colonias vecinas conforme se consolide el primer huerto piloto.',NULL,NULL,'https://d2l.ibero.mx/d2l/loginh/',NULL,1,'en_proceso',3,65),
(2,'Diagnóstico Comunitario','2024-03-01','2024-10-04','Diagnosticar a la comunidad. Lorem ipsum dolor sit amet, consectetur adipiscing elit. Curabitur in purus metus. Morbi purus diam, varius at orci at, ultricies semper enim. Aenean quis urna orci. Morbi ultrices at justo vitae iaculis. Cras et tempor nulla. Maecenas vitae felis ut libero molestie placerat. In egestas porta est ac imperdiet. Aliquam pulvinar consectetur erat, eget volutpat nisi iaculis luctus. Aliquam erat volutpat. Praesent pellentesque convallis imperdiet','Nam nisl ligula, luctus vel sapien eget, lacinia efficitur dui. Ut porta tristique eleifend. Ut lectus mauris, maximus sit amet tellus vehicula, maximus semper justo. Aliquam pretium, est sit amet faucibus mollis, sem augue euismod tellus, sed lacinia massa arcu et quam. Aenean id tincidunt odio, quis iaculis massa.','Etiam ante tellus, ornare sed sollicitudin quis, venenatis eget est. Nulla vel aliquam justo. Curabitur sit amet elementum metus. Morbi lacus sapien, tincidunt cursus luctus ut, faucibus suscipit dolor.','Fusce lorem dui, cursus eu lectus at, imperdiet dapibus dui. Quisque interdum tellus ac euismod dictum. Donec nisi eros, tristique a ligula in, vulputate tincidunt est. Nam in consectetur quam. Sed ut tempor lectus. Ut blandit arcu quis vestibulum hendrerit. Sed facilisis ullamcorper sagittis. Nulla vulputate ante vitae risus finibus vestibulum. Nullam a neque suscipit diam tristique porttitor id eu enim.',NULL,'https://enlinea.uia.mx/iberobusweb/regenlinea/','https://serviciosenlinea.ibero.mx/',1,'concluido',15,50),
(3,'Salud Preventiva en Colonias','2021-02-23',NULL,'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Curabitur in purus metus. Morbi purus diam, varius at orci at, ultricies semper enim. Aenean quis urna orci. Morbi ultrices at justo vitae iaculis. Cras et tempor nulla. Maecenas vitae felis ut libero molestie placerat. In egestas porta est ac imperdiet. Aliquam pulvinar consectetur erat, eget volutpat nisi iaculis luctus. Aliquam erat volutpat. Praesent pellentesque convallis imperdiet','Nam nisl ligula, luctus vel sapien eget, lacinia efficitur dui. Ut porta tristique eleifend. Ut lectus mauris, maximus sit amet tellus vehicula, maximus semper justo. Aliquam pretium, est sit amet faucibus mollis, sem augue euismod tellus, sed lacinia massa arcu et quam. Aenean id tincidunt odio, quis iaculis massa.','Etiam ante tellus, ornare sed sollicitudin quis, venenatis eget est. Nulla vel aliquam justo. Curabitur sit amet elementum metus. Morbi lacus sapien, tincidunt cursus luctus ut, faucibus suscipit dolor.',NULL,NULL,NULL,NULL,0,'cancelado',3,25),
(4,'Biblioteca Comunitaria','2026-04-02',NULL,'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Curabitur in purus metus. Morbi purus diam, varius at orci at, ultricies semper enim. Aenean quis urna orci. Morbi ultrices at justo vitae iaculis. Cras et tempor nulla. Maecenas vitae felis ut libero molestie placerat. In egestas porta est ac imperdiet. Aliquam pulvinar consectetur erat, eget volutpat nisi iaculis luctus. Aliquam erat volutpat. Praesent pellentesque convallis imperdiet','Nam nisl ligula, luctus vel sapien eget, lacinia efficitur dui. Ut porta tristique eleifend. Ut lectus mauris, maximus sit amet tellus vehicula, maximus semper justo. Aliquam pretium, est sit amet faucibus mollis, sem augue euismod tellus, sed lacinia massa arcu et quam. Aenean id tincidunt odio, quis iaculis massa.','Etiam ante tellus, ornare sed sollicitudin quis, venenatis eget est. Nulla vel aliquam justo. Curabitur sit amet elementum metus. Morbi lacus sapien, tincidunt cursus luctus ut, faucibus suscipit dolor.',NULL,NULL,'https://www.google.com/',NULL,0,'pausado',3,35);
/*!40000 ALTER TABLE `proyecto` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `proyecto_colonia`
--

DROP TABLE IF EXISTS `proyecto_colonia`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `proyecto_colonia` (
  `proyecto_id` int(10) unsigned NOT NULL,
  `colonia_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`colonia_id`,`proyecto_id`),
  KEY `proyecto_id` (`proyecto_id`),
  CONSTRAINT `1` FOREIGN KEY (`proyecto_id`) REFERENCES `proyecto` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `2` FOREIGN KEY (`colonia_id`) REFERENCES `colonia` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `proyecto_colonia`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `proyecto_colonia` WRITE;
/*!40000 ALTER TABLE `proyecto_colonia` DISABLE KEYS */;
INSERT INTO `proyecto_colonia` VALUES
(1,1),
(2,1),
(2,2),
(3,2),
(4,1),
(4,3);
/*!40000 ALTER TABLE `proyecto_colonia` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `proyecto_eje`
--

DROP TABLE IF EXISTS `proyecto_eje`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `proyecto_eje` (
  `proyecto_id` int(10) unsigned NOT NULL,
  `eje_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`proyecto_id`,`eje_id`),
  KEY `eje_id` (`eje_id`),
  CONSTRAINT `1` FOREIGN KEY (`proyecto_id`) REFERENCES `proyecto` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `2` FOREIGN KEY (`eje_id`) REFERENCES `eje` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `proyecto_eje`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `proyecto_eje` WRITE;
/*!40000 ALTER TABLE `proyecto_eje` DISABLE KEYS */;
INSERT INTO `proyecto_eje` VALUES
(1,4),
(1,6),
(4,10),
(4,11),
(4,14),
(2,15),
(3,15);
/*!40000 ALTER TABLE `proyecto_eje` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `proyecto_institucion`
--

DROP TABLE IF EXISTS `proyecto_institucion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `proyecto_institucion` (
  `proyecto_id` int(10) unsigned NOT NULL,
  `institucion_id` int(10) unsigned NOT NULL,
  `rol` enum('responsable_en_meneses','docente','líder_comunitario','institución','otro') NOT NULL,
  `otros` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`proyecto_id`,`institucion_id`),
  KEY `institucion_id` (`institucion_id`),
  CONSTRAINT `1` FOREIGN KEY (`proyecto_id`) REFERENCES `proyecto` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `2` FOREIGN KEY (`institucion_id`) REFERENCES `instituciones` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `proyecto_institucion`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `proyecto_institucion` WRITE;
/*!40000 ALTER TABLE `proyecto_institucion` DISABLE KEYS */;
INSERT INTO `proyecto_institucion` VALUES
(1,2,'institución',NULL),
(2,3,'institución',NULL);
/*!40000 ALTER TABLE `proyecto_institucion` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `rama`
--

DROP TABLE IF EXISTS `rama`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `rama` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rama`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `rama` WRITE;
/*!40000 ALTER TABLE `rama` DISABLE KEYS */;
INSERT INTO `rama` VALUES
(1,'Familiar'),
(2,'Civil'),
(3,'Notarial y registral'),
(4,'Penal'),
(5,'Seguridad social'),
(6,'Laboral');
/*!40000 ALTER TABLE `rama` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `responsabilidad`
--

DROP TABLE IF EXISTS `responsabilidad`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `responsabilidad` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) NOT NULL,
  `area_id` int(10) unsigned NOT NULL,
  `centro_id` int(10) unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `centro_id` (`centro_id`),
  KEY `area_id` (`area_id`),
  CONSTRAINT `1` FOREIGN KEY (`centro_id`) REFERENCES `p_centro` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `2` FOREIGN KEY (`area_id`) REFERENCES `area` (`id`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `responsabilidad`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `responsabilidad` WRITE;
/*!40000 ALTER TABLE `responsabilidad` DISABLE KEYS */;
INSERT INTO `responsabilidad` VALUES
(1,'Jurídica',1,6),
(2,'Proyectos comunitarios y sociales',1,7),
(3,'Redes vecinales',1,5),
(4,'Nutrición',2,11),
(5,'Psicología',2,12),
(6,'Orientación médica',2,14),
(7,'Educación básica',3,9),
(8,'Educación media superior',3,10),
(9,'Psicopedagogía',3,8);
/*!40000 ALTER TABLE `responsabilidad` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `responsabilidad_eje`
--

DROP TABLE IF EXISTS `responsabilidad_eje`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `responsabilidad_eje` (
  `responsabilidad_id` int(10) unsigned NOT NULL,
  `eje_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`responsabilidad_id`,`eje_id`),
  KEY `eje_id` (`eje_id`),
  CONSTRAINT `1` FOREIGN KEY (`responsabilidad_id`) REFERENCES `responsabilidad` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `2` FOREIGN KEY (`eje_id`) REFERENCES `eje` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `responsabilidad_eje`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `responsabilidad_eje` WRITE;
/*!40000 ALTER TABLE `responsabilidad_eje` DISABLE KEYS */;
INSERT INTO `responsabilidad_eje` VALUES
(1,1),
(1,2),
(2,3),
(2,4),
(4,5),
(4,6),
(4,7),
(5,8),
(5,9),
(7,10),
(8,11),
(8,12),
(9,13),
(3,14),
(6,15),
(7,16),
(8,16),
(5,17),
(9,17);
/*!40000 ALTER TABLE `responsabilidad_eje` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `rol_evento_centro`
--

DROP TABLE IF EXISTS `rol_evento_centro`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `rol_evento_centro` (
  `centro_id` int(10) unsigned NOT NULL,
  `evento_id` int(10) unsigned NOT NULL,
  `rol` enum('responsable_en_meneses','otro') NOT NULL,
  `otros` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`centro_id`,`evento_id`),
  KEY `evento_id` (`evento_id`),
  CONSTRAINT `1` FOREIGN KEY (`evento_id`) REFERENCES `evento` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `2` FOREIGN KEY (`centro_id`) REFERENCES `p_centro` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rol_evento_centro`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `rol_evento_centro` WRITE;
/*!40000 ALTER TABLE `rol_evento_centro` DISABLE KEYS */;
/*!40000 ALTER TABLE `rol_evento_centro` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `rol_evento_comunidad`
--

DROP TABLE IF EXISTS `rol_evento_comunidad`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `rol_evento_comunidad` (
  `comunidad_id` int(10) unsigned NOT NULL,
  `evento_id` int(10) unsigned NOT NULL,
  `rol` enum('responsable_en_meneses','otro') NOT NULL,
  `otros` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`comunidad_id`,`evento_id`),
  KEY `evento_id` (`evento_id`),
  CONSTRAINT `1` FOREIGN KEY (`evento_id`) REFERENCES `evento` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `2` FOREIGN KEY (`comunidad_id`) REFERENCES `p_comunidad` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rol_evento_comunidad`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `rol_evento_comunidad` WRITE;
/*!40000 ALTER TABLE `rol_evento_comunidad` DISABLE KEYS */;
/*!40000 ALTER TABLE `rol_evento_comunidad` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `rol_evento_externo`
--

DROP TABLE IF EXISTS `rol_evento_externo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `rol_evento_externo` (
  `participacion_id` int(10) unsigned NOT NULL,
  `evento_id` int(10) unsigned NOT NULL,
  `rol` enum('responsable_en_meneses','otro') NOT NULL,
  `otros` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`participacion_id`,`evento_id`),
  KEY `evento_id` (`evento_id`),
  CONSTRAINT `1` FOREIGN KEY (`evento_id`) REFERENCES `evento` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `2` FOREIGN KEY (`participacion_id`) REFERENCES `participaciones` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rol_evento_externo`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `rol_evento_externo` WRITE;
/*!40000 ALTER TABLE `rol_evento_externo` DISABLE KEYS */;
/*!40000 ALTER TABLE `rol_evento_externo` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `rol_proyecto_centro`
--

DROP TABLE IF EXISTS `rol_proyecto_centro`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `rol_proyecto_centro` (
  `centro_id` int(10) unsigned NOT NULL,
  `proyecto_id` int(10) unsigned NOT NULL,
  `rol` enum('responsable_en_meneses','docente','líder_comunitario','institución','otro') NOT NULL,
  `otros` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`centro_id`,`proyecto_id`),
  KEY `proyecto_id` (`proyecto_id`),
  CONSTRAINT `1` FOREIGN KEY (`proyecto_id`) REFERENCES `proyecto` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `2` FOREIGN KEY (`centro_id`) REFERENCES `p_centro` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rol_proyecto_centro`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `rol_proyecto_centro` WRITE;
/*!40000 ALTER TABLE `rol_proyecto_centro` DISABLE KEYS */;
INSERT INTO `rol_proyecto_centro` VALUES
(1,2,'responsable_en_meneses',NULL),
(1,3,'responsable_en_meneses',NULL),
(2,1,'responsable_en_meneses',NULL),
(5,4,'responsable_en_meneses',NULL);
/*!40000 ALTER TABLE `rol_proyecto_centro` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `rol_proyecto_comunidad`
--

DROP TABLE IF EXISTS `rol_proyecto_comunidad`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `rol_proyecto_comunidad` (
  `comunidad_id` int(10) unsigned NOT NULL,
  `proyecto_id` int(10) unsigned NOT NULL,
  `rol` enum('responsable_en_meneses','docente','líder_comunitario','institución','otro') NOT NULL,
  `otros` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`comunidad_id`,`proyecto_id`),
  KEY `proyecto_id` (`proyecto_id`),
  CONSTRAINT `1` FOREIGN KEY (`proyecto_id`) REFERENCES `proyecto` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `2` FOREIGN KEY (`comunidad_id`) REFERENCES `p_comunidad` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rol_proyecto_comunidad`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `rol_proyecto_comunidad` WRITE;
/*!40000 ALTER TABLE `rol_proyecto_comunidad` DISABLE KEYS */;
INSERT INTO `rol_proyecto_comunidad` VALUES
(1,1,'líder_comunitario',NULL),
(5,3,'líder_comunitario',NULL),
(14,2,'líder_comunitario',NULL);
/*!40000 ALTER TABLE `rol_proyecto_comunidad` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `rol_proyecto_externo`
--

DROP TABLE IF EXISTS `rol_proyecto_externo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `rol_proyecto_externo` (
  `participacion_id` int(10) unsigned NOT NULL,
  `proyecto_id` int(10) unsigned NOT NULL,
  `rol` enum('responsable_en_meneses','docente','líder_comunitario','institución','otro') NOT NULL,
  `otros` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`participacion_id`,`proyecto_id`),
  KEY `proyecto_id` (`proyecto_id`),
  CONSTRAINT `1` FOREIGN KEY (`proyecto_id`) REFERENCES `proyecto` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `2` FOREIGN KEY (`participacion_id`) REFERENCES `participaciones` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rol_proyecto_externo`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `rol_proyecto_externo` WRITE;
/*!40000 ALTER TABLE `rol_proyecto_externo` DISABLE KEYS */;
INSERT INTO `rol_proyecto_externo` VALUES
(1,1,'otro','Logística'),
(4,1,'otro','Encuestador'),
(5,4,'otro','Rol'),
(7,2,'otro','Comunicador');
/*!40000 ALTER TABLE `rol_proyecto_externo` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `rol_taller_centro`
--

DROP TABLE IF EXISTS `rol_taller_centro`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `rol_taller_centro` (
  `taller_id` int(10) unsigned NOT NULL,
  `centro_id` int(10) unsigned NOT NULL,
  `rol` enum('responsable_en_meneses','docente','líder_comunitario','vecino','estudiante','voluntario','institución','otro') NOT NULL,
  `otros` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`taller_id`,`centro_id`),
  KEY `centro_id` (`centro_id`),
  CONSTRAINT `1` FOREIGN KEY (`taller_id`) REFERENCES `taller` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `2` FOREIGN KEY (`centro_id`) REFERENCES `p_centro` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rol_taller_centro`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `rol_taller_centro` WRITE;
/*!40000 ALTER TABLE `rol_taller_centro` DISABLE KEYS */;
INSERT INTO `rol_taller_centro` VALUES
(1,1,'responsable_en_meneses',NULL),
(2,2,'responsable_en_meneses',NULL),
(3,5,'responsable_en_meneses',NULL),
(4,1,'responsable_en_meneses',NULL);
/*!40000 ALTER TABLE `rol_taller_centro` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `rol_taller_comunidad`
--

DROP TABLE IF EXISTS `rol_taller_comunidad`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `rol_taller_comunidad` (
  `taller_id` int(10) unsigned NOT NULL,
  `comunidad_id` int(10) unsigned NOT NULL,
  `rol` enum('responsable_en_meneses','docente','líder_comunitario','vecino','estudiante','voluntario','institución','otro') NOT NULL,
  `otros` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`taller_id`,`comunidad_id`),
  KEY `comunidad_id` (`comunidad_id`),
  CONSTRAINT `1` FOREIGN KEY (`taller_id`) REFERENCES `taller` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `2` FOREIGN KEY (`comunidad_id`) REFERENCES `p_comunidad` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rol_taller_comunidad`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `rol_taller_comunidad` WRITE;
/*!40000 ALTER TABLE `rol_taller_comunidad` DISABLE KEYS */;
INSERT INTO `rol_taller_comunidad` VALUES
(1,2,'líder_comunitario',NULL);
/*!40000 ALTER TABLE `rol_taller_comunidad` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `rol_taller_externo`
--

DROP TABLE IF EXISTS `rol_taller_externo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `rol_taller_externo` (
  `taller_id` int(10) unsigned NOT NULL,
  `participacion_id` int(10) unsigned NOT NULL,
  `rol` enum('responsable_en_meneses','docente','líder_comunitario','vecino','estudiante','voluntario','institución','otro') NOT NULL,
  `otros` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`taller_id`,`participacion_id`),
  KEY `participacion_id` (`participacion_id`),
  CONSTRAINT `1` FOREIGN KEY (`taller_id`) REFERENCES `taller` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `2` FOREIGN KEY (`participacion_id`) REFERENCES `participaciones` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `rol_taller_externo`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `rol_taller_externo` WRITE;
/*!40000 ALTER TABLE `rol_taller_externo` DISABLE KEYS */;
INSERT INTO `rol_taller_externo` VALUES
(1,1,'estudiante',NULL),
(1,4,'estudiante',NULL),
(2,3,'estudiante',NULL),
(3,8,'estudiante',NULL);
/*!40000 ALTER TABLE `rol_taller_externo` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `seguimiento_caso`
--

DROP TABLE IF EXISTS `seguimiento_caso`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `seguimiento_caso` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `caso_id` int(10) unsigned NOT NULL,
  `fecha` date NOT NULL,
  `nota` text NOT NULL,
  PRIMARY KEY (`id`),
  KEY `caso_id` (`caso_id`),
  CONSTRAINT `1` FOREIGN KEY (`caso_id`) REFERENCES `caso` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `seguimiento_caso`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `seguimiento_caso` WRITE;
/*!40000 ALTER TABLE `seguimiento_caso` DISABLE KEYS */;
INSERT INTO `seguimiento_caso` VALUES
(1,1,'2026-02-03','Se realiza la entrevista inicial para conocer la situación y las necesidades de la persona usuaria.'),
(2,1,'2026-02-17','Se revisan los principales factores que afectan el bienestar y se establecen objetivos iniciales de atención.'),
(3,1,'2026-03-10','Se da seguimiento a los acuerdos establecidos y se identifican avances en la organización de actividades.'),
(4,2,'2025-10-16','Se realiza la entrevista inicial y se recopilan antecedentes relevantes para la evaluación psicológica.'),
(5,2,'2025-10-23','Se profundiza en la situación reportada y se identifican aspectos que requieren valoración especializada.'),
(6,2,'2025-11-06','Se revisan los resultados preliminares y se acuerdan los siguientes pasos del proceso de evaluación.'),
(7,2,'2025-11-20','Se da seguimiento a las recomendaciones iniciales y se registran observaciones relevantes para el caso.'),
(8,2,'2025-12-04','Se revisan los avances y se ajustan las recomendaciones de acuerdo con las necesidades identificadas.'),
(9,2,'2025-12-18','Se realiza la revisión final, se comunican las conclusiones y se documenta el cierre del caso.'),
(10,3,'2026-03-26','Se realiza la primera entrevista para conocer las dificultades académicas y los objetivos de la persona usuaria.'),
(11,3,'2026-04-09','Se identifican hábitos de estudio y factores que influyen en el desempeño académico.'),
(12,3,'2026-04-23','Se revisa la aplicación de estrategias de estudio y se proponen ajustes para mejorar la organización.'),
(13,3,'2026-05-07','Se registran avances en la planificación de actividades y se revisan las dificultades que continúan presentes.'),
(14,3,'2026-05-21','Se evalúa el cumplimiento de los objetivos acordados y se refuerzan las estrategias que han resultado útiles.'),
(15,3,'2026-06-04','Se revisan los resultados del acompañamiento, se establecen recomendaciones y se documenta el cierre del caso.'),
(16,4,'2026-09-10','Se realiza una entrevista de seguimiento para conocer la situación actual y los motivos de la solicitud de atención.'),
(17,4,'2026-09-24','Se revisan las necesidades identificadas y se documentan los acuerdos para dar continuidad a la atención.');
/*!40000 ALTER TABLE `seguimiento_caso` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `seguimiento_centro`
--

DROP TABLE IF EXISTS `seguimiento_centro`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `seguimiento_centro` (
  `centro_id` int(10) unsigned NOT NULL,
  `seguimiento_caso_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`centro_id`,`seguimiento_caso_id`),
  KEY `seguimiento_caso_id` (`seguimiento_caso_id`),
  CONSTRAINT `1` FOREIGN KEY (`centro_id`) REFERENCES `p_centro` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `2` FOREIGN KEY (`seguimiento_caso_id`) REFERENCES `seguimiento_caso` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `seguimiento_centro`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `seguimiento_centro` WRITE;
/*!40000 ALTER TABLE `seguimiento_centro` DISABLE KEYS */;
INSERT INTO `seguimiento_centro` VALUES
(8,2),
(8,3),
(8,4),
(8,5),
(8,6),
(8,7),
(8,9),
(8,10),
(8,11),
(8,12),
(8,13),
(8,14),
(8,15),
(8,16),
(8,17);
/*!40000 ALTER TABLE `seguimiento_centro` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `seguimiento_externo`
--

DROP TABLE IF EXISTS `seguimiento_externo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `seguimiento_externo` (
  `participacion_id` int(10) unsigned NOT NULL,
  `seguimiento_caso_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`participacion_id`,`seguimiento_caso_id`),
  KEY `seguimiento_caso_id` (`seguimiento_caso_id`),
  CONSTRAINT `1` FOREIGN KEY (`seguimiento_caso_id`) REFERENCES `seguimiento_caso` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `2` FOREIGN KEY (`participacion_id`) REFERENCES `participaciones` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `seguimiento_externo`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `seguimiento_externo` WRITE;
/*!40000 ALTER TABLE `seguimiento_externo` DISABLE KEYS */;
INSERT INTO `seguimiento_externo` VALUES
(8,1),
(8,2),
(8,8),
(8,9),
(8,15);
/*!40000 ALTER TABLE `seguimiento_externo` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `servicio_medico`
--

DROP TABLE IF EXISTS `servicio_medico`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `servicio_medico` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `servicio_medico`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `servicio_medico` WRITE;
/*!40000 ALTER TABLE `servicio_medico` DISABLE KEYS */;
INSERT INTO `servicio_medico` VALUES
(1,'IMSS'),
(2,'ISSSTE'),
(3,'Centro de salud'),
(4,'Servicio médico de farmacia'),
(5,'Médico privado'),
(6,'Médico militar');
/*!40000 ALTER TABLE `servicio_medico` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) unsigned DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sessions`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `sessions` WRITE;
/*!40000 ALTER TABLE `sessions` DISABLE KEYS */;
/*!40000 ALTER TABLE `sessions` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `sustento`
--

DROP TABLE IF EXISTS `sustento`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `sustento` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sustento`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `sustento` WRITE;
/*!40000 ALTER TABLE `sustento` DISABLE KEYS */;
INSERT INTO `sustento` VALUES
(1,'Abuela'),
(2,'Abuelo'),
(3,'Esposo/a'),
(4,'Hermano/a'),
(5,'Hijo/a'),
(6,'Madre'),
(7,'Padre'),
(8,'Tía'),
(9,'Tío'),
(10,'Soy proveedor económico');
/*!40000 ALTER TABLE `sustento` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `taller`
--

DROP TABLE IF EXISTS `taller`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `taller` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `nombre` varchar(50) NOT NULL,
  `estado` enum('activo','pausado','cancelado') NOT NULL,
  `alcance` text DEFAULT NULL,
  `evaluacion` text DEFAULT NULL,
  `objetivos` text DEFAULT NULL,
  `auditable` varchar(2048) DEFAULT NULL,
  `repo` varchar(2048) DEFAULT NULL,
  `pobl_obj_low` smallint(5) unsigned DEFAULT NULL,
  `pobl_obj_high` smallint(5) unsigned DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `taller`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `taller` WRITE;
/*!40000 ALTER TABLE `taller` DISABLE KEYS */;
INSERT INTO `taller` VALUES
(1,'Introducción a la Computación','activo','Introducir a los participantes en el uso básico de herramientas computacionales.','Evaluación mediante ejercicios prácticos.','Desarrollar habilidades básicas en el uso de computadoras y herramientas digitales.',NULL,NULL,12,30),
(2,'Huertos Urbanos','activo','Capacitar a los participantes en la creación y mantenimiento de huertos urbanos.','Evaluación práctica del desarrollo de un huerto.','Promover conocimientos sobre agricultura urbana y aprovechamiento de espacios.',NULL,NULL,3,65),
(3,'Robótica Básica','pausado','Introducción a conceptos básicos de robótica mediante actividades prácticas.','Proyecto práctico de construcción y programación.','Desarrollar pensamiento lógico y habilidades de resolución de problemas.',NULL,'https://github.com/ejemplo/robotica-basica',15,25),
(4,'Expresión Artística','cancelado','Explorar diferentes técnicas de expresión artística.',NULL,'Fomentar la creatividad y expresión personal mediante actividades artísticas.',NULL,NULL,2,10);
/*!40000 ALTER TABLE `taller` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `taller_eje`
--

DROP TABLE IF EXISTS `taller_eje`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `taller_eje` (
  `taller_id` int(10) unsigned NOT NULL,
  `eje_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`taller_id`,`eje_id`),
  KEY `eje_id` (`eje_id`),
  CONSTRAINT `1` FOREIGN KEY (`taller_id`) REFERENCES `taller` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `2` FOREIGN KEY (`eje_id`) REFERENCES `eje` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `taller_eje`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `taller_eje` WRITE;
/*!40000 ALTER TABLE `taller_eje` DISABLE KEYS */;
INSERT INTO `taller_eje` VALUES
(1,10),
(3,11),
(1,14),
(2,14),
(4,16);
/*!40000 ALTER TABLE `taller_eje` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `taller_gen`
--

DROP TABLE IF EXISTS `taller_gen`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `taller_gen` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `taller_id` int(10) unsigned NOT NULL,
  `anio` year(4) NOT NULL,
  `temporada` enum('primavera','otoño') NOT NULL,
  `evaluacion` text DEFAULT NULL,
  `observacion` text DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `taller_id` (`taller_id`),
  CONSTRAINT `1` FOREIGN KEY (`taller_id`) REFERENCES `taller` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `taller_gen`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `taller_gen` WRITE;
/*!40000 ALTER TABLE `taller_gen` DISABLE KEYS */;
INSERT INTO `taller_gen` VALUES
(1,1,2026,'primavera','Evaluación satisfactoria de la primera generación.',NULL),
(2,1,2026,'otoño','Los participantes completaron las actividades previstas.',NULL),
(3,1,2026,'primavera',NULL,NULL),
(4,2,2026,'primavera','Buen aprovechamiento de los participantes.',NULL),
(5,2,2026,'otoño',NULL,NULL),
(6,3,2026,'otoño','Se completaron los objetivos principales.',NULL);
/*!40000 ALTER TABLE `taller_gen` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `taller_grupos`
--

DROP TABLE IF EXISTS `taller_grupos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `taller_grupos` (
  `taller_gen_id` int(10) unsigned NOT NULL,
  `comunidad_id` int(10) unsigned NOT NULL,
  `baja` tinyint(1) DEFAULT NULL,
  PRIMARY KEY (`comunidad_id`,`taller_gen_id`),
  KEY `taller_gen_id` (`taller_gen_id`),
  CONSTRAINT `1` FOREIGN KEY (`comunidad_id`) REFERENCES `p_comunidad` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `2` FOREIGN KEY (`taller_gen_id`) REFERENCES `taller_gen` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `taller_grupos`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `taller_grupos` WRITE;
/*!40000 ALTER TABLE `taller_grupos` DISABLE KEYS */;
INSERT INTO `taller_grupos` VALUES
(1,1,0),
(4,1,0),
(2,2,0),
(5,2,0),
(3,3,0),
(4,3,0),
(1,4,0),
(5,4,1),
(2,5,0),
(4,5,0),
(3,6,1),
(5,6,0),
(1,7,1),
(4,7,0),
(2,8,0),
(6,8,0),
(3,9,0),
(4,9,0),
(1,10,0),
(6,10,0),
(2,11,1),
(4,11,0),
(3,12,0),
(6,12,0),
(1,13,0),
(4,13,1),
(3,14,0),
(6,14,0),
(3,15,1),
(6,15,0);
/*!40000 ALTER TABLE `taller_grupos` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `taller_institucion`
--

DROP TABLE IF EXISTS `taller_institucion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `taller_institucion` (
  `taller_id` int(10) unsigned NOT NULL,
  `institucion_id` int(10) unsigned NOT NULL,
  `rol` enum('responsable_en_meneses','docente','líder_comunitario','vecino','estudiante','voluntario','institución','otro') NOT NULL,
  `otros` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`taller_id`,`institucion_id`),
  KEY `institucion_id` (`institucion_id`),
  CONSTRAINT `1` FOREIGN KEY (`taller_id`) REFERENCES `taller` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `2` FOREIGN KEY (`institucion_id`) REFERENCES `instituciones` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `taller_institucion`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `taller_institucion` WRITE;
/*!40000 ALTER TABLE `taller_institucion` DISABLE KEYS */;
INSERT INTO `taller_institucion` VALUES
(1,1,'institución',NULL),
(3,3,'institución',NULL);
/*!40000 ALTER TABLE `taller_institucion` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `talleres_proc_grup`
--

DROP TABLE IF EXISTS `talleres_proc_grup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `talleres_proc_grup` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `proc_grup_id` int(10) unsigned NOT NULL,
  `temporada` enum('primavera','otoño') NOT NULL,
  `anio` year(4) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `proc_grup_id` (`proc_grup_id`),
  CONSTRAINT `1` FOREIGN KEY (`proc_grup_id`) REFERENCES `proc_grup` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `talleres_proc_grup`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `talleres_proc_grup` WRITE;
/*!40000 ALTER TABLE `talleres_proc_grup` DISABLE KEYS */;
/*!40000 ALTER TABLE `talleres_proc_grup` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `talleres_proc_grup_grupos`
--

DROP TABLE IF EXISTS `talleres_proc_grup_grupos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `talleres_proc_grup_grupos` (
  `taller_proc_grup` int(10) unsigned NOT NULL,
  `comunidad_id` int(10) unsigned NOT NULL,
  `baja` tinyint(1) NOT NULL,
  PRIMARY KEY (`comunidad_id`,`taller_proc_grup`),
  KEY `taller_proc_grup` (`taller_proc_grup`),
  CONSTRAINT `1` FOREIGN KEY (`taller_proc_grup`) REFERENCES `talleres_proc_grup` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `2` FOREIGN KEY (`comunidad_id`) REFERENCES `p_comunidad` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `talleres_proc_grup_grupos`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `talleres_proc_grup_grupos` WRITE;
/*!40000 ALTER TABLE `talleres_proc_grup_grupos` DISABLE KEYS */;
/*!40000 ALTER TABLE `talleres_proc_grup_grupos` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `tallerista_centro`
--

DROP TABLE IF EXISTS `tallerista_centro`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `tallerista_centro` (
  `taller_gen_id` int(10) unsigned NOT NULL,
  `centro_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`centro_id`,`taller_gen_id`),
  KEY `taller_gen_id` (`taller_gen_id`),
  CONSTRAINT `1` FOREIGN KEY (`taller_gen_id`) REFERENCES `taller_gen` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `2` FOREIGN KEY (`centro_id`) REFERENCES `p_centro` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tallerista_centro`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `tallerista_centro` WRITE;
/*!40000 ALTER TABLE `tallerista_centro` DISABLE KEYS */;
INSERT INTO `tallerista_centro` VALUES
(1,3),
(2,1),
(3,5),
(4,2),
(5,4);
/*!40000 ALTER TABLE `tallerista_centro` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `tallerista_comunidad`
--

DROP TABLE IF EXISTS `tallerista_comunidad`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `tallerista_comunidad` (
  `taller_gen_id` int(10) unsigned NOT NULL,
  `comunidad_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`comunidad_id`,`taller_gen_id`),
  KEY `taller_gen_id` (`taller_gen_id`),
  CONSTRAINT `1` FOREIGN KEY (`taller_gen_id`) REFERENCES `taller_gen` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `2` FOREIGN KEY (`comunidad_id`) REFERENCES `p_comunidad` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tallerista_comunidad`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `tallerista_comunidad` WRITE;
/*!40000 ALTER TABLE `tallerista_comunidad` DISABLE KEYS */;
INSERT INTO `tallerista_comunidad` VALUES
(6,7),
(6,15);
/*!40000 ALTER TABLE `tallerista_comunidad` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `tallerista_externo`
--

DROP TABLE IF EXISTS `tallerista_externo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `tallerista_externo` (
  `taller_gen_id` int(10) unsigned NOT NULL,
  `participacion_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`participacion_id`,`taller_gen_id`),
  KEY `taller_gen_id` (`taller_gen_id`),
  CONSTRAINT `1` FOREIGN KEY (`taller_gen_id`) REFERENCES `taller_gen` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `2` FOREIGN KEY (`participacion_id`) REFERENCES `participaciones` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tallerista_externo`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `tallerista_externo` WRITE;
/*!40000 ALTER TABLE `tallerista_externo` DISABLE KEYS */;
INSERT INTO `tallerista_externo` VALUES
(2,7),
(3,2),
(4,5),
(6,1);
/*!40000 ALTER TABLE `tallerista_externo` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `tallerista_proc_grup_centro`
--

DROP TABLE IF EXISTS `tallerista_proc_grup_centro`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `tallerista_proc_grup_centro` (
  `taller_proc_grup` int(10) unsigned NOT NULL,
  `centro_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`centro_id`,`taller_proc_grup`),
  KEY `taller_proc_grup` (`taller_proc_grup`),
  CONSTRAINT `1` FOREIGN KEY (`taller_proc_grup`) REFERENCES `talleres_proc_grup` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `2` FOREIGN KEY (`centro_id`) REFERENCES `p_centro` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tallerista_proc_grup_centro`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `tallerista_proc_grup_centro` WRITE;
/*!40000 ALTER TABLE `tallerista_proc_grup_centro` DISABLE KEYS */;
/*!40000 ALTER TABLE `tallerista_proc_grup_centro` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `tallerista_proc_grup_externo`
--

DROP TABLE IF EXISTS `tallerista_proc_grup_externo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `tallerista_proc_grup_externo` (
  `taller_proc_grup` int(10) unsigned NOT NULL,
  `participacion_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`participacion_id`,`taller_proc_grup`),
  KEY `taller_proc_grup` (`taller_proc_grup`),
  CONSTRAINT `1` FOREIGN KEY (`taller_proc_grup`) REFERENCES `talleres_proc_grup` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `2` FOREIGN KEY (`participacion_id`) REFERENCES `participaciones` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tallerista_proc_grup_externo`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `tallerista_proc_grup_externo` WRITE;
/*!40000 ALTER TABLE `tallerista_proc_grup_externo` DISABLE KEYS */;
/*!40000 ALTER TABLE `tallerista_proc_grup_externo` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*M!100616 SET NOTE_VERBOSITY=@OLD_NOTE_VERBOSITY */;

-- Dump completed on 2026-11-28 23:56:55
