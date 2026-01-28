-- MySQL dump 10.13  Distrib 8.4.3, for Win64 (x86_64)
--
-- Host: localhost    Database: tes_fastprint
-- ------------------------------------------------------
-- Server version	8.4.3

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
-- Table structure for table `kategori`
--

DROP TABLE IF EXISTS `kategori`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `kategori` (
  `id_kategori` int NOT NULL AUTO_INCREMENT,
  `nama_kategori` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id_kategori`)
) ENGINE=InnoDB AUTO_INCREMENT=35 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kategori`
--

LOCK TABLES `kategori` WRITE;
/*!40000 ALTER TABLE `kategori` DISABLE KEYS */;
INSERT INTO `kategori` VALUES (1,'L QUEENLY'),(2,'L MTH AKSESORIS (IM)'),(3,'L MTH AKSESORIS (IM)'),(4,'L MTH AKSESORIS (IM)'),(5,'L MTH AKSESORIS (IM)'),(6,'L MTH AKSESORIS (IM)'),(7,'L MTH AKSESORIS (IM)'),(8,'L MTH AKSESORIS (IM)'),(9,'L MTH AKSESORIS (IM)'),(10,'L MTH TABUNG (LK)'),(11,'L MTH AKSESORIS (IM)'),(12,'L MTH TABUNG (LK)'),(13,'L MTH AKSESORIS (IM)'),(14,'L MTH AKSESORIS (IM)'),(15,'L MTH TABUNG (LK)'),(16,'L MTH AKSESORIS (IM)'),(17,'SP MTH SPAREPART (LK)'),(18,'SP MTH SPAREPART (LK)'),(19,'CI MTH TINTA LAIN (IM)'),(20,'CI MTH TINTA LAIN (IM)'),(21,'CI MTH TINTA LAIN (IM)'),(22,'CI MTH TINTA LAIN (IM)'),(23,'CI MTH TINTA LAIN (IM)'),(24,'CI MTH TINTA LAIN (IM)'),(25,'CI MTH TINTA LAIN (IM)'),(26,'CI MTH TINTA LAIN (IM)'),(27,'CI MTH TINTA LAIN (IM)'),(28,'CI MTH TINTA LAIN (IM)'),(29,'L MTH AKSESORIS (LK)'),(30,'S MTH STEMPEL (IM)'),(32,'tes kategori 1'),(34,'tes kategori 2_');
/*!40000 ALTER TABLE `kategori` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `produk`
--

DROP TABLE IF EXISTS `produk`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `produk` (
  `id_produk` int NOT NULL,
  `nama_produk` varchar(255) DEFAULT NULL,
  `harga` int DEFAULT NULL,
  `kategori_id` int DEFAULT NULL,
  `status_id` int DEFAULT NULL,
  PRIMARY KEY (`id_produk`),
  KEY `fk_produk_kategori` (`kategori_id`),
  KEY `fk_produk_status` (`status_id`),
  CONSTRAINT `fk_produk_kategori` FOREIGN KEY (`kategori_id`) REFERENCES `kategori` (`id_kategori`) ON DELETE CASCADE,
  CONSTRAINT `fk_produk_status` FOREIGN KEY (`status_id`) REFERENCES `status` (`id_status`) ON DELETE CASCADE,
  CONSTRAINT `produk_ibfk_1` FOREIGN KEY (`kategori_id`) REFERENCES `kategori` (`id_kategori`),
  CONSTRAINT `produk_ibfk_2` FOREIGN KEY (`status_id`) REFERENCES `status` (`id_status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `produk`
--

LOCK TABLES `produk` WRITE;
/*!40000 ALTER TABLE `produk` DISABLE KEYS */;
INSERT INTO `produk` VALUES (6,'ALCOHOL GEL POLISH CLEANSER GP-CLN01',12500,1,1),(9,'ALUMUNIUM FOIL ALL IN ONE BULAT 23mm IM',1000,2,1),(11,'ALUMUNIUM FOIL ALL IN ONE BULAT 30mm IM',1000,2,1),(12,'ALUMUNIUM FOIL ALL IN ONE SHEET 250mm IM',12500,2,4),(15,'ALUMUNIUM FOIL HDPE/PE BULAT 23mm IM',12500,2,1),(17,'ALUMUNIUM FOIL HDPE/PE BULAT 30mm IM',1000,2,1),(18,'ALUMUNIUM FOIL HDPE/PE SHEET 250mm IM',13000,2,4),(19,'ALUMUNIUM FOIL PET SHEET 250mm IM',1000,2,4),(22,'ARM PENDEK MODEL U',13000,2,1),(23,'ARM SUPPORT KECIL',13000,10,4),(24,'ARM SUPPORT KOTAK PUTIH',13000,2,4),(26,'ARM SUPPORT PENDEK POLOS',13000,10,1),(27,'ARM SUPPORT S IM',1000,2,4),(28,'ARM SUPPORT T (IMPORT)',13000,2,1),(29,'ARM SUPPORT T - MODEL 1 ( LOKAL )',10000,10,1),(50,'BLACK LASER TONER FP-T3 (100gr)',13000,2,4),(56,'BODY PRINTER CANON IP2770',500,17,1),(58,'BODY PRINTER T13X',15000,17,1),(59,'BOTOL 1000ML BLUE KHUSUS UNTUK EPSON R1800/R800 - 4180 IM (T054920)',10000,19,1),(60,'BOTOL 1000ML CYAN KHUSUS UNTUK EPSON R1800/R800/R1900/R2000 - 4120 IM (T054220)',10000,19,4),(61,'BOTOL 1000ML GLOSS OPTIMIZER KHUSUS UNTUK EPSON R1800/R800/R1900/R2000/IX7000/MG6170 - 4100 IM (T054020)',1500,19,1),(62,'BOTOL 1000ML L.LIGHT BLACK KHUSUS UNTUK EPSON 2400 - 0599 IM',1500,19,4),(63,'BOTOL 1000ML LIGHT BLACK KHUSUS UNTUK EPSON 2400 - 0597 IM',1500,19,4),(64,'BOTOL 1000ML MAGENTA KHUSUS UNTUK EPSON R1800/R800/R1900/R2000 - 4140 IM (T054320)',1000,19,1),(65,'BOTOL 1000ML MATTE BLACK KHUSUS UNTUK EPSON R1800/R800/R1900/R2000 - 3503 IM (T054820)',1500,19,4),(66,'BOTOL 1000ML ORANGE KHUSUS UNTUK EPSON R1900/R2000 IM - 4190 (T087920)',1500,19,1),(67,'BOTOL 1000ML RED KHUSUS UNTUK EPSON R1800/R800/R1900/R2000 - 4170 IM (T054720)',1000,19,4),(68,'BOTOL 1000ML YELLOW KHUSUS UNTUK EPSON R1800/R800/R1900/R2000 - 4160 IM (T054420)',1500,19,4),(70,'BOTOL KOTAK 100ML LK',1000,29,1),(72,'BOTOL 10ML IM',1000,30,4),(75,'tes produk 1',10550,32,1),(76,'tes produk 2',1200,34,19);
/*!40000 ALTER TABLE `produk` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `status`
--

DROP TABLE IF EXISTS `status`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `status` (
  `id_status` int NOT NULL AUTO_INCREMENT,
  `nama_status` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id_status`)
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `status`
--

LOCK TABLES `status` WRITE;
/*!40000 ALTER TABLE `status` DISABLE KEYS */;
INSERT INTO `status` VALUES (1,'bisa dijual'),(2,'bisa dijual'),(3,'bisa dijual'),(4,'tidak bisa dijual'),(5,'bisa dijual'),(6,'bisa dijual'),(7,'tidak bisa dijual'),(8,'tidak bisa dijual'),(9,'bisa dijual'),(10,'tidak bisa dijual'),(11,'tidak bisa dijual'),(12,'bisa dijual'),(13,'tidak bisa dijual'),(14,'bisa dijual'),(15,'bisa dijual'),(16,'tidak bisa dijual'),(17,'bisa dijual'),(18,'bisa dijual'),(19,'bisa dijual'),(20,'tidak bisa dijual'),(21,'bisa dijual'),(22,'tidak bisa dijual'),(23,'tidak bisa dijual'),(24,'bisa dijual'),(25,'tidak bisa dijual'),(26,'bisa dijual'),(27,'tidak bisa dijual'),(28,'tidak bisa dijual'),(29,'bisa dijual'),(30,'tidak bisa dijual'),(31,'tes status 1');
/*!40000 ALTER TABLE `status` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-01-28 16:23:21
