-- MySQL dump 10.13  Distrib 8.0.38, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: miseku_demo
-- ------------------------------------------------------
-- Server version	5.5.5-10.4.20-MariaDB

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
-- Table structure for table `address`
--

DROP TABLE IF EXISTS `address`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `address` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL,
  `address_label` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `recipient_name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `recipient_phone` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `full_address` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `rajaongkir_city_id` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `province` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `postal_code` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_primary` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_address_user` (`user_id`),
  CONSTRAINT `fk_address_user` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `address`
--

LOCK TABLES `address` WRITE;
/*!40000 ALTER TABLE `address` DISABLE KEYS */;
INSERT INTO `address` VALUES (1,2,'Studio','Kirara Studio','081234567890','Jl. Dago No. 112, Coblong','23','Jawa Barat','40135',1,'2026-12-06 22:19:56','2026-12-06 22:19:56'),(2,2,'Alamat toko','Kirara Studio','081234567890','Jl. Dago No. 112, Coblong','23','Jawa Barat','40135',0,'2026-12-06 22:19:56','2026-12-06 22:19:56'),(3,3,'Studio','Atelier Nakamura','081234567890','Jl. Raya Darmo No. 45, Wonokromo','444','Jawa Timur','60241',1,'2026-12-06 22:19:56','2026-12-06 22:19:56'),(4,3,'Alamat toko','Atelier Nakamura','081234567890','Jl. Raya Darmo No. 45, Wonokromo','444','Jawa Timur','60241',0,'2026-12-06 22:19:56','2026-12-06 22:19:56'),(5,4,'Studio','Hanabi Works','081234567890','Jl. Kemang Raya No. 8, Mampang Prapatan','153','DKI Jakarta','12730',1,'2026-12-06 22:19:56','2026-12-06 22:19:56'),(6,4,'Alamat toko','Hanabi Works','081234567890','Jl. Kemang Raya No. 8, Mampang Prapatan','153','DKI Jakarta','12730',0,'2026-12-06 22:19:56','2026-12-06 22:19:56'),(7,5,'Rumah','Devina W.','081234567890','Jl. Kaliurang Km 5 No. 21, Sleman','501','DI Yogyakarta','55281',1,'2026-12-06 22:19:56','2026-12-06 22:19:56'),(8,6,'Rumah','Rani Puspita','081234567890','Jl. Cikini Raya No. 73, Menteng','152','DKI Jakarta','10330',1,'2026-12-06 22:19:56','2026-12-06 22:19:56'),(9,7,'Rumah','Bagas Pratama','081234567890','Jl. Setiabudi No. 190, Sukasari','23','Jawa Barat','40154',1,'2026-12-06 22:19:56','2026-12-06 22:19:56'),(10,8,'Rumah','Nadia Salsabila','081234567890','Jl. Mayjen Sungkono No. 9, Dukuh Pakis','444','Jawa Timur','60225',1,'2026-12-06 22:19:56','2026-12-06 22:19:56'),(11,9,'Rumah','Ilham Kurniawan','081234567890','Jl. Gatot Subroto No. 17, Kota Baru','156','Jambi','36129',1,'2026-12-06 22:19:56','2026-12-06 22:19:56'),(12,10,'Rumah','Cindy Halim','081234567890','Jl. Tanjung Duren Raya No. 5, Grogol','151','DKI Jakarta','11470',1,'2026-12-06 22:19:56','2026-12-06 22:19:56'),(13,11,'Rumah','Yoga Mahendra','081234567890','Jl. Raya Abepura No. 30, Abepura','157','Papua','99351',1,'2026-12-06 22:19:56','2026-12-06 22:19:56'),(14,12,'Rumah','Sarah Anindya','081234567890','Jl. Pemuda No. 66, Rawamangun','154','DKI Jakarta','13220',1,'2026-12-06 22:19:56','2026-12-06 22:19:56'),(15,5,'Kos','Devina W.','081234567890','Jl. Tubagus Ismail No. 14, Coblong','23','Jawa Barat','40134',0,'2026-12-06 22:19:56','2026-12-06 22:19:56'),(17,5,'Alamat toko','Dev',NULL,'Jalan Ikan Hiu Toko Mustika','36364','NUSA TENGGARA TIMUR (NTT)','87116',0,'2026-12-08 08:26:34','2026-12-08 08:26:34');
/*!40000 ALTER TABLE `address` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `artist_application`
--

DROP TABLE IF EXISTS `artist_application`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `artist_application` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL,
  `shop_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `shop_description` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bank_name` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bank_account_number` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `social_url` varchar(500) COLLATE utf8mb4_unicode_ci NOT NULL,
  `shop_address` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `shop_city_id` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `shop_province` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `shop_postal_code` varchar(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `reviewed_by` bigint(20) unsigned DEFAULT NULL,
  `reviewed_at` datetime DEFAULT NULL,
  `review_note` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_artist_application_user` (`user_id`),
  KEY `idx_artist_app_status` (`status`,`created_at`),
  KEY `idx_artist_app_admin` (`reviewed_by`),
  CONSTRAINT `fk_artist_app_admin` FOREIGN KEY (`reviewed_by`) REFERENCES `user` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_artist_app_user` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `artist_application`
--

LOCK TABLES `artist_application` WRITE;
/*!40000 ALTER TABLE `artist_application` DISABLE KEYS */;
INSERT INTO `artist_application` VALUES (1,5,'Dev','A','BCA','1234567890','https://instagram.com','Jalan Ikan Hiu Toko Mustika','36364','NUSA TENGGARA TIMUR (NTT)','87116','approved',1,'2026-12-08 08:26:34',NULL,'2026-12-08 08:25:57','2026-12-08 08:26:34');
/*!40000 ALTER TABLE `artist_application` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `artist_profile`
--

DROP TABLE IF EXISTS `artist_profile`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `artist_profile` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `shop_name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `shop_description` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bank_name` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bank_account_number` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `available_balance` decimal(14,2) NOT NULL DEFAULT 0.00,
  `held_balance` decimal(14,2) NOT NULL DEFAULT 0.00,
  `rating` decimal(3,2) NOT NULL DEFAULT 0.00,
  `rating_count` int(10) unsigned NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL,
  `user_id` bigint(20) unsigned NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_artist_profile_user` (`user_id`),
  CONSTRAINT `fk_artist_profile_user1` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `artist_profile`
--

LOCK TABLES `artist_profile` WRITE;
/*!40000 ALTER TABLE `artist_profile` DISABLE KEYS */;
INSERT INTO `artist_profile` VALUES (1,'Kirara Studio','Studio kecil dari Bandung yang fokus ke acrylic charm dan standee. Semua ilustrasi dikerjakan sendiri, produksi dalam batch kecil supaya kualitas cetaknya terjaga.','BCA','123456780',1318450.00,416000.00,5.00,7,'2025-10-06 22:19:54','2026-12-08 07:07:36',2),(2,'Atelier Nakamura','Ilustrator lepas asal Surabaya. Spesialisasi poster art print dan photocard dengan gaya warna lembut. Terbuka untuk request custom lewat fitur custom merchandise.','BCA','123456781',1101700.00,510500.00,4.20,12,'2026-01-06 22:19:54','2026-12-08 07:27:20',3),(3,'Hanabi Works','Duo kreator dari Jakarta yang rutin ikut event Comifuro. Menyediakan ready stock untuk merchandise kecil dan pre-order untuk plushie.','BCA','123456782',2093450.00,271000.00,4.38,21,'2026-04-06 22:19:54','2026-11-26 22:19:57',4),(4,'Dev','A','BCA','1234567890',0.00,0.00,0.00,0,'2026-12-08 08:26:34','2026-12-08 08:26:34',5);
/*!40000 ALTER TABLE `artist_profile` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `balance_transaction`
--

DROP TABLE IF EXISTS `balance_transaction`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `balance_transaction` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `artist_profile_id` bigint(20) unsigned NOT NULL,
  `customer_order_id` bigint(20) unsigned DEFAULT NULL,
  `payment_id` bigint(20) unsigned DEFAULT NULL,
  `withdrawal_id` bigint(20) unsigned DEFAULT NULL,
  `mutation_type` enum('credit','debit') COLLATE utf8mb4_unicode_ci NOT NULL,
  `category` enum('hold','release','forfeiture','refund','withdrawal') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'release',
  `gross_amount` decimal(14,2) DEFAULT NULL,
  `fee_amount` decimal(14,2) DEFAULT NULL,
  `amount` decimal(14,2) NOT NULL,
  `description` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_balance_artist` (`artist_profile_id`,`created_at`),
  KEY `idx_balance_order` (`customer_order_id`),
  KEY `idx_balance_withdrawal` (`withdrawal_id`),
  KEY `idx_balance_payment` (`payment_id`),
  CONSTRAINT `fk_balance_artist` FOREIGN KEY (`artist_profile_id`) REFERENCES `artist_profile` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_balance_order` FOREIGN KEY (`customer_order_id`) REFERENCES `customer_order` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_balance_payment` FOREIGN KEY (`payment_id`) REFERENCES `payment` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_balance_withdrawal` FOREIGN KEY (`withdrawal_id`) REFERENCES `withdrawal` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=122 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `balance_transaction`
--

LOCK TABLES `balance_transaction` WRITE;
/*!40000 ALTER TABLE `balance_transaction` DISABLE KEYS */;
INSERT INTO `balance_transaction` VALUES (1,1,1,1,NULL,'credit','hold',83000.00,0.00,83000.00,'Dana Bayar penuh ORD-20261007-0001 ditahan','2026-09-28 23:19:57'),(2,1,1,NULL,NULL,'credit','release',83000.00,3250.00,79750.00,'Pesanan ORD-20261007-0001 selesai — dana dilepas','2026-10-07 22:19:57'),(3,2,2,2,NULL,'credit','hold',138000.00,0.00,138000.00,'Dana Bayar penuh ORD-20261008-0002 ditahan','2026-09-29 23:19:57'),(4,2,2,NULL,NULL,'credit','release',138000.00,6000.00,132000.00,'Pesanan ORD-20261008-0002 selesai — dana dilepas','2026-10-08 22:19:57'),(5,2,3,3,NULL,'credit','hold',138000.00,0.00,138000.00,'Dana Bayar penuh ORD-20261009-0003 ditahan','2026-09-30 23:19:57'),(6,2,3,NULL,NULL,'credit','release',138000.00,6000.00,132000.00,'Pesanan ORD-20261009-0003 selesai — dana dilepas','2026-10-09 22:19:57'),(7,3,4,4,NULL,'credit','hold',63000.00,0.00,63000.00,'Dana Bayar penuh ORD-20261010-0004 ditahan','2026-10-01 23:19:57'),(8,3,4,NULL,NULL,'credit','release',63000.00,2250.00,60750.00,'Pesanan ORD-20261010-0004 selesai — dana dilepas','2026-10-10 22:19:57'),(9,3,5,5,NULL,'credit','hold',63000.00,0.00,63000.00,'Dana Bayar penuh ORD-20261011-0005 ditahan','2026-10-02 23:19:57'),(10,3,5,NULL,NULL,'credit','release',63000.00,2250.00,60750.00,'Pesanan ORD-20261011-0005 selesai — dana dilepas','2026-10-11 22:19:57'),(11,3,6,6,NULL,'credit','hold',63000.00,0.00,63000.00,'Dana Bayar penuh ORD-20261012-0006 ditahan','2026-10-03 23:19:57'),(12,3,6,NULL,NULL,'credit','release',63000.00,2250.00,60750.00,'Pesanan ORD-20261012-0006 selesai — dana dilepas','2026-10-12 22:19:57'),(13,1,7,7,NULL,'credit','hold',53000.00,0.00,53000.00,'Dana Bayar penuh ORD-20261013-0007 ditahan','2026-10-04 23:19:57'),(14,1,7,NULL,NULL,'credit','release',53000.00,1750.00,51250.00,'Pesanan ORD-20261013-0007 selesai — dana dilepas','2026-10-13 22:19:57'),(15,3,8,8,NULL,'credit','hold',293000.00,0.00,293000.00,'Dana Bayar penuh ORD-20261014-0008 ditahan','2026-10-05 23:19:57'),(16,3,8,NULL,NULL,'credit','release',293000.00,13750.00,279250.00,'Pesanan ORD-20261014-0008 selesai — dana dilepas','2026-10-14 22:19:57'),(17,3,9,9,NULL,'credit','hold',293000.00,0.00,293000.00,'Dana Bayar penuh ORD-20261015-0009 ditahan','2026-10-06 23:19:57'),(18,3,9,NULL,NULL,'credit','release',293000.00,13750.00,279250.00,'Pesanan ORD-20261015-0009 selesai — dana dilepas','2026-10-15 22:19:57'),(19,3,10,10,NULL,'credit','hold',293000.00,0.00,293000.00,'Dana Bayar penuh ORD-20261016-0010 ditahan','2026-10-07 23:19:57'),(20,3,10,NULL,NULL,'credit','release',293000.00,13750.00,279250.00,'Pesanan ORD-20261016-0010 selesai — dana dilepas','2026-10-16 22:19:57'),(21,1,11,11,NULL,'credit','hold',106000.00,0.00,106000.00,'Dana Bayar penuh ORD-20261017-0011 ditahan','2026-10-08 23:19:57'),(22,1,11,NULL,NULL,'credit','release',106000.00,4400.00,101600.00,'Pesanan ORD-20261017-0011 selesai — dana dilepas','2026-10-17 22:19:57'),(23,2,12,12,NULL,'credit','hold',43000.00,0.00,43000.00,'Dana Bayar penuh ORD-20261018-0012 ditahan','2026-10-09 23:19:57'),(24,2,12,NULL,NULL,'credit','release',43000.00,1250.00,41750.00,'Pesanan ORD-20261018-0012 selesai — dana dilepas','2026-10-18 22:19:57'),(25,2,13,13,NULL,'credit','hold',43000.00,0.00,43000.00,'Dana Bayar penuh ORD-20261019-0013 ditahan','2026-10-10 23:19:57'),(26,2,13,NULL,NULL,'credit','release',43000.00,1250.00,41750.00,'Pesanan ORD-20261019-0013 selesai — dana dilepas','2026-10-19 22:19:57'),(27,3,14,14,NULL,'credit','hold',113000.00,0.00,113000.00,'Dana Bayar penuh ORD-20261020-0014 ditahan','2026-10-11 23:19:57'),(28,3,14,NULL,NULL,'credit','release',113000.00,4750.00,108250.00,'Pesanan ORD-20261020-0014 selesai — dana dilepas','2026-10-20 22:19:57'),(29,3,15,15,NULL,'credit','hold',113000.00,0.00,113000.00,'Dana Bayar penuh ORD-20261021-0015 ditahan','2026-10-12 23:19:57'),(30,3,15,NULL,NULL,'credit','release',113000.00,4750.00,108250.00,'Pesanan ORD-20261021-0015 selesai — dana dilepas','2026-10-21 22:19:57'),(31,3,16,16,NULL,'credit','hold',113000.00,0.00,113000.00,'Dana Bayar penuh ORD-20261022-0016 ditahan','2026-10-13 23:19:57'),(32,3,16,NULL,NULL,'credit','release',113000.00,4750.00,108250.00,'Pesanan ORD-20261022-0016 selesai — dana dilepas','2026-10-22 22:19:57'),(33,2,17,17,NULL,'credit','hold',60000.00,0.00,60000.00,'Dana Bayar penuh ORD-20261023-0017 ditahan','2026-10-14 23:19:57'),(34,2,17,NULL,NULL,'credit','release',60000.00,2100.00,57900.00,'Pesanan ORD-20261023-0017 selesai — dana dilepas','2026-10-23 22:19:57'),(35,2,18,18,NULL,'credit','hold',60000.00,0.00,60000.00,'Dana Bayar penuh ORD-20261024-0018 ditahan','2026-10-15 23:19:57'),(36,2,18,NULL,NULL,'credit','release',60000.00,2100.00,57900.00,'Pesanan ORD-20261024-0018 selesai — dana dilepas','2026-10-24 22:19:57'),(37,3,19,19,NULL,'credit','hold',76000.00,0.00,76000.00,'Dana Bayar penuh ORD-20261025-0019 ditahan','2026-10-16 23:19:57'),(38,3,19,NULL,NULL,'credit','release',76000.00,2900.00,73100.00,'Pesanan ORD-20261025-0019 selesai — dana dilepas','2026-10-25 22:19:57'),(39,3,20,20,NULL,'credit','hold',76000.00,0.00,76000.00,'Dana Bayar penuh ORD-20261026-0020 ditahan','2026-10-17 23:19:57'),(40,3,20,NULL,NULL,'credit','release',76000.00,2900.00,73100.00,'Pesanan ORD-20261026-0020 selesai — dana dilepas','2026-10-26 22:19:57'),(41,3,21,21,NULL,'credit','hold',76000.00,0.00,76000.00,'Dana Bayar penuh ORD-20261027-0021 ditahan','2026-10-18 23:19:57'),(42,3,21,NULL,NULL,'credit','release',76000.00,2900.00,73100.00,'Pesanan ORD-20261027-0021 selesai — dana dilepas','2026-10-27 22:19:57'),(43,1,22,22,NULL,'credit','hold',86000.00,0.00,86000.00,'Dana Bayar penuh ORD-20261028-0022 ditahan','2026-10-19 23:19:57'),(44,1,22,NULL,NULL,'credit','release',86000.00,3400.00,82600.00,'Pesanan ORD-20261028-0022 selesai — dana dilepas','2026-10-28 22:19:57'),(45,2,23,23,NULL,'credit','hold',140000.00,0.00,140000.00,'Dana Bayar penuh ORD-20261029-0023 ditahan','2026-10-20 23:19:57'),(46,2,23,NULL,NULL,'credit','release',140000.00,6100.00,133900.00,'Pesanan ORD-20261029-0023 selesai — dana dilepas','2026-10-29 22:19:57'),(47,2,24,24,NULL,'credit','hold',140000.00,0.00,140000.00,'Dana Bayar penuh ORD-20261030-0024 ditahan','2026-10-21 23:19:57'),(48,2,24,NULL,NULL,'credit','release',140000.00,6100.00,133900.00,'Pesanan ORD-20261030-0024 selesai — dana dilepas','2026-10-30 22:19:57'),(49,1,25,25,NULL,'credit','hold',97000.00,0.00,97000.00,'Dana Bayar penuh ORD-20261031-0025 ditahan','2026-10-22 23:19:57'),(50,1,25,NULL,NULL,'credit','release',97000.00,3950.00,93050.00,'Pesanan ORD-20261031-0025 selesai — dana dilepas','2026-10-31 22:19:57'),(51,2,26,26,NULL,'credit','hold',56000.00,0.00,56000.00,'Dana Bayar penuh ORD-20261101-0026 ditahan','2026-10-23 23:19:57'),(52,2,26,NULL,NULL,'credit','release',56000.00,1900.00,54100.00,'Pesanan ORD-20261101-0026 selesai — dana dilepas','2026-11-01 22:19:57'),(53,2,27,27,NULL,'credit','hold',56000.00,0.00,56000.00,'Dana Bayar penuh ORD-20261102-0027 ditahan','2026-10-24 23:19:57'),(54,2,27,NULL,NULL,'credit','release',56000.00,1900.00,54100.00,'Pesanan ORD-20261102-0027 selesai — dana dilepas','2026-11-02 22:19:57'),(55,3,28,28,NULL,'credit','hold',45000.00,0.00,45000.00,'Dana Bayar penuh ORD-20261103-0028 ditahan','2026-10-25 23:19:57'),(56,3,28,NULL,NULL,'credit','release',45000.00,1350.00,43650.00,'Pesanan ORD-20261103-0028 selesai — dana dilepas','2026-11-03 22:19:57'),(57,3,29,29,NULL,'credit','hold',45000.00,0.00,45000.00,'Dana Bayar penuh ORD-20261104-0029 ditahan','2026-10-26 23:19:57'),(58,3,29,NULL,NULL,'credit','release',45000.00,1350.00,43650.00,'Pesanan ORD-20261104-0029 selesai — dana dilepas','2026-11-04 22:19:57'),(59,3,30,30,NULL,'credit','hold',45000.00,0.00,45000.00,'Dana Bayar penuh ORD-20261105-0030 ditahan','2026-10-27 23:19:57'),(60,3,30,NULL,NULL,'credit','release',45000.00,1350.00,43650.00,'Pesanan ORD-20261105-0030 selesai — dana dilepas','2026-11-05 22:19:57'),(61,1,31,31,NULL,'credit','hold',318000.00,0.00,318000.00,'Dana Bayar penuh ORD-20261106-0031 ditahan','2026-10-28 23:19:57'),(62,1,31,NULL,NULL,'credit','release',318000.00,15000.00,303000.00,'Pesanan ORD-20261106-0031 selesai — dana dilepas','2026-11-06 22:19:57'),(63,3,32,32,NULL,'credit','hold',110000.00,0.00,110000.00,'Dana Bayar penuh ORD-20261107-0032 ditahan','2026-10-29 23:19:57'),(64,3,32,NULL,NULL,'credit','release',110000.00,4600.00,105400.00,'Pesanan ORD-20261107-0032 selesai — dana dilepas','2026-11-07 22:19:57'),(65,3,33,33,NULL,'credit','hold',110000.00,0.00,110000.00,'Dana Bayar penuh ORD-20261108-0033 ditahan','2026-10-30 23:19:57'),(66,3,33,NULL,NULL,'credit','release',110000.00,4600.00,105400.00,'Pesanan ORD-20261108-0033 selesai — dana dilepas','2026-11-08 22:19:57'),(67,3,34,34,NULL,'credit','hold',110000.00,0.00,110000.00,'Dana Bayar penuh ORD-20261109-0034 ditahan','2026-10-31 23:19:57'),(68,3,34,NULL,NULL,'credit','release',110000.00,4600.00,105400.00,'Pesanan ORD-20261109-0034 selesai — dana dilepas','2026-11-09 22:19:57'),(69,1,35,35,NULL,'credit','hold',146000.00,0.00,146000.00,'Dana Bayar penuh ORD-20261110-0035 ditahan','2026-11-01 23:19:57'),(70,1,35,NULL,NULL,'credit','release',146000.00,6400.00,139600.00,'Pesanan ORD-20261110-0035 selesai — dana dilepas','2026-11-10 22:19:57'),(71,2,36,36,NULL,'credit','hold',70000.00,0.00,70000.00,'Dana Bayar penuh ORD-20261111-0036 ditahan','2026-11-02 23:19:57'),(72,2,36,NULL,NULL,'credit','release',70000.00,2600.00,67400.00,'Pesanan ORD-20261111-0036 selesai — dana dilepas','2026-11-11 22:19:57'),(73,2,37,37,NULL,'credit','hold',70000.00,0.00,70000.00,'Dana Bayar penuh ORD-20261112-0037 ditahan','2026-11-03 23:19:57'),(74,2,37,NULL,NULL,'credit','release',70000.00,2600.00,67400.00,'Pesanan ORD-20261112-0037 selesai — dana dilepas','2026-11-12 22:19:57'),(75,3,38,38,NULL,'credit','hold',63000.00,0.00,63000.00,'Dana Bayar penuh ORD-20261113-0038 ditahan','2026-11-04 23:19:57'),(76,3,38,NULL,NULL,'credit','release',63000.00,2250.00,60750.00,'Pesanan ORD-20261113-0038 selesai — dana dilepas','2026-11-13 22:19:57'),(77,3,39,39,NULL,'credit','hold',63000.00,0.00,63000.00,'Dana Bayar penuh ORD-20261114-0039 ditahan','2026-11-05 23:19:57'),(78,3,39,NULL,NULL,'credit','release',63000.00,2250.00,60750.00,'Pesanan ORD-20261114-0039 selesai — dana dilepas','2026-11-14 22:19:57'),(79,3,40,40,NULL,'credit','hold',63000.00,0.00,63000.00,'Dana Bayar penuh ORD-20261115-0040 ditahan','2026-11-06 23:19:57'),(80,3,40,NULL,NULL,'credit','release',63000.00,2250.00,60750.00,'Pesanan ORD-20261115-0040 selesai — dana dilepas','2026-11-15 22:19:57'),(81,2,42,42,NULL,'credit','hold',131500.00,0.00,131500.00,'Dana Bayar penuh ORD-20261205-0001 ditahan','2026-12-05 22:19:57'),(82,3,43,43,NULL,'credit','hold',148000.00,0.00,148000.00,'Dana Bayar penuh ORD-20261202-0001 ditahan','2026-12-02 22:19:57'),(83,1,44,44,NULL,'credit','hold',100000.00,0.00,100000.00,'Dana Bayar penuh ORD-20261130-0001 ditahan','2026-11-30 22:19:57'),(84,1,44,NULL,NULL,'credit','release',100000.00,4400.00,95600.00,'Pesanan ORD-20261130-0001 selesai — dana dilepas','2026-12-05 22:19:57'),(85,3,45,45,NULL,'credit','hold',123000.00,0.00,123000.00,'Dana DP ORD-20261204-0001 ditahan','2026-12-04 22:19:57'),(86,1,46,46,NULL,'credit','hold',68000.00,0.00,68000.00,'Dana Bayar penuh ORD-20261203-0001 ditahan','2026-12-03 22:19:57'),(87,1,47,47,NULL,'credit','hold',65000.00,0.00,65000.00,'Dana Bayar penuh ORD-20261203-0002 ditahan','2026-12-03 22:19:57'),(88,1,48,48,NULL,'credit','hold',80000.00,0.00,80000.00,'Dana Bayar penuh ORD-20261205-0002 ditahan','2026-12-05 22:19:57'),(89,2,49,49,NULL,'credit','hold',64000.00,0.00,64000.00,'Dana Bayar penuh ORD-20261201-0001 ditahan','2026-12-01 22:19:57'),(90,2,49,NULL,NULL,'credit','release',64000.00,2500.00,61500.00,'Pesanan ORD-20261201-0001 selesai — dana dilepas','2026-12-05 17:19:57'),(91,1,50,50,NULL,'credit','hold',62000.00,0.00,62000.00,'Dana DP ORD-20261111-0037 ditahan','2026-11-11 22:19:57'),(92,1,51,51,NULL,'credit','hold',60000.00,0.00,60000.00,'Dana DP ORD-20261112-0038 ditahan','2026-11-12 22:19:57'),(93,1,52,52,NULL,'credit','hold',139000.00,0.00,139000.00,'Dana Bayar penuh ORD-20261113-0039 ditahan','2026-11-13 22:19:57'),(94,1,51,54,NULL,'credit','hold',75000.00,0.00,75000.00,'Dana Pelunasan ORD-20261112-0038 ditahan','2026-12-05 22:19:57'),(95,2,53,55,NULL,'credit','hold',119000.00,0.00,119000.00,'Dana Bayar penuh ORD-20261121-0001 ditahan','2026-11-21 22:19:57'),(96,2,54,56,NULL,'credit','hold',89500.00,0.00,89500.00,'Dana Bayar penuh ORD-20261122-0001 ditahan','2026-11-22 22:19:57'),(97,2,53,57,NULL,'debit','refund',119000.00,0.00,119000.00,'Refund ORD-20261121-0001 — PO tidak mencapai minimum produksi','2026-11-26 22:19:57'),(98,2,54,58,NULL,'debit','refund',89500.00,0.00,89500.00,'Refund ORD-20261122-0001 — PO tidak mencapai minimum produksi','2026-11-26 22:19:57'),(99,2,55,59,NULL,'credit','hold',139000.00,0.00,139000.00,'Dana Bayar penuh ORD-20261203-0003 ditahan','2026-12-03 22:19:57'),(100,2,56,60,NULL,'credit','hold',240000.00,0.00,240000.00,'Dana Bayar penuh ORD-20261129-0001 ditahan','2026-11-29 23:19:57'),(101,3,NULL,NULL,1,'debit','withdrawal',100000.00,0.00,100000.00,'Pengajuan penarikan dana #1','2026-11-26 22:19:57'),(102,2,NULL,NULL,2,'debit','withdrawal',75000.00,0.00,75000.00,'Pengajuan penarikan dana #2','2026-11-30 22:19:57'),(103,2,NULL,NULL,2,'credit','withdrawal',75000.00,0.00,75000.00,'Penarikan #2 ditolak — saldo dikembalikan','2026-12-01 22:19:57'),(104,1,NULL,NULL,3,'debit','withdrawal',150000.00,0.00,150000.00,'Pengajuan penarikan dana #3','2026-12-06 22:19:57'),(105,1,46,NULL,NULL,'credit','forfeiture',68000.00,0.00,68000.00,'Pesanan ORD-20261203-0001 tidak diambil sampai event berakhir','2026-12-08 06:39:42'),(106,1,47,NULL,NULL,'credit','forfeiture',65000.00,0.00,65000.00,'Pesanan ORD-20261203-0002 tidak diambil sampai event berakhir','2026-12-08 06:39:42'),(107,1,57,61,NULL,'credit','hold',134000.00,0.00,134000.00,'Dana DP ORD-20261208-0001 ditahan','2026-12-08 06:51:20'),(108,1,57,62,NULL,'debit','refund',134000.00,0.00,134000.00,'Refund ORD-20261208-0001 — PO tidak mencapai minimum produksi','2026-12-08 06:54:29'),(109,1,58,63,NULL,'credit','hold',114000.00,0.00,114000.00,'Dana Bayar penuh ORD-20261208-0002 ditahan','2026-12-08 07:01:55'),(110,1,58,NULL,NULL,'credit','release',114000.00,5000.00,109000.00,'Pesanan ORD-20261208-0002 selesai — dana dilepas','2026-12-08 07:03:57'),(111,1,59,64,NULL,'credit','hold',174000.00,0.00,174000.00,'Dana DP ORD-20261208-0003 ditahan','2026-12-08 07:05:17'),(112,1,59,65,NULL,'credit','hold',120000.00,0.00,120000.00,'Dana Pelunasan ORD-20261208-0003 ditahan','2026-12-08 07:06:34'),(113,1,59,NULL,NULL,'credit','release',294000.00,14000.00,280000.00,'Pesanan ORD-20261208-0003 selesai — dana dilepas','2026-12-08 07:07:36'),(114,2,61,67,NULL,'credit','hold',99000.00,0.00,99000.00,'Dana Bayar penuh ORD-20261208-0005 ditahan','2026-12-08 07:14:37'),(115,2,61,68,NULL,'debit','refund',99000.00,0.00,99000.00,'Refund ORD-20261208-0005 — PO tidak mencapai minimum produksi','2026-12-08 07:15:08'),(116,2,62,69,NULL,'credit','hold',55000.00,0.00,55000.00,'Dana Bayar penuh ORD-20261208-0006 ditahan','2026-12-08 07:16:49'),(117,2,63,70,NULL,'credit','hold',30000.00,0.00,30000.00,'Dana DP ORD-20261208-0007 ditahan','2026-12-08 07:18:00'),(118,2,62,72,NULL,'debit','refund',55000.00,0.00,55000.00,'Refund ORD-20261208-0006 — Batal otomatis — lewat tenggat kirim','2026-12-08 07:19:39'),(119,2,63,NULL,NULL,'credit','forfeiture',30000.00,0.00,30000.00,'DP ORD-20261208-0007 hangus (lewat tenggat pelunasan)','2026-12-08 07:23:19'),(120,2,64,73,NULL,'credit','hold',38000.00,0.00,38000.00,'Dana Bayar penuh ORD-20261208-0008 ditahan','2026-12-08 07:26:27'),(121,2,64,NULL,NULL,'credit','release',38000.00,1900.00,36100.00,'Pesanan ORD-20261208-0008 selesai — dana dilepas','2026-12-08 07:27:20');
/*!40000 ALTER TABLE `balance_transaction` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cancellation`
--

DROP TABLE IF EXISTS `cancellation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cancellation` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `customer_order_id` bigint(20) unsigned NOT NULL,
  `requester_id` bigint(20) unsigned DEFAULT NULL,
  `cancellation_type` enum('voluntary','settlement_timeout','shipping_timeout','payment_timeout') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'voluntary',
  `reason` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `cancellation_status` enum('submitted','in_discussion','approved','rejected') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'submitted',
  `artist_response` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `resolved_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `penalty_exempt` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `idx_cancellation_order` (`customer_order_id`),
  KEY `idx_cancellation_requester` (`requester_id`),
  CONSTRAINT `fk_cancellation_order` FOREIGN KEY (`customer_order_id`) REFERENCES `customer_order` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_cancellation_requester` FOREIGN KEY (`requester_id`) REFERENCES `user` (`id`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cancellation`
--

LOCK TABLES `cancellation` WRITE;
/*!40000 ALTER TABLE `cancellation` DISABLE KEYS */;
INSERT INTO `cancellation` VALUES (1,48,6,'voluntary','Salah pilih varian, mau ganti ke karakter lain.','submitted',NULL,'2026-12-06 22:19:57',NULL,'2026-12-06 22:19:57',0),(2,41,NULL,'payment_timeout','Pesanan hangus karena tidak dibayar dalam 24 jam.','approved',NULL,'2026-12-08 06:39:33','2026-12-08 06:39:33','2026-12-08 06:39:33',1),(3,60,NULL,'payment_timeout','Pesanan hangus karena tidak dibayar dalam 24 jam.','approved',NULL,'2026-12-08 07:11:28','2026-12-08 07:11:28','2026-12-08 07:11:28',1),(4,62,NULL,'shipping_timeout','Artis tidak mengirim pesanan sampai tenggat 14 hari.','approved',NULL,'2026-12-08 07:19:39','2026-12-08 07:19:39','2026-12-08 07:19:39',0),(5,63,NULL,'settlement_timeout','Pelunasan tidak dibayar sampai tenggat 14 hari.','approved',NULL,'2026-12-08 07:23:19','2026-12-08 07:23:19','2026-12-08 07:23:19',0);
/*!40000 ALTER TABLE `cancellation` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cart_item`
--

DROP TABLE IF EXISTS `cart_item`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cart_item` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL,
  `product_id` bigint(20) unsigned NOT NULL,
  `quantity` int(10) unsigned NOT NULL DEFAULT 1,
  `added_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL,
  `product_variant_id` bigint(20) unsigned DEFAULT NULL,
  `variant_key` bigint(20) unsigned GENERATED ALWAYS AS (ifnull(`product_variant_id`,0)) STORED,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_cart_user_product_variant` (`user_id`,`product_id`,`variant_key`),
  KEY `idx_cart_product` (`product_id`),
  KEY `fk_cart_variant` (`product_variant_id`),
  CONSTRAINT `fk_cart_product` FOREIGN KEY (`product_id`) REFERENCES `product` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_cart_user` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_cart_variant` FOREIGN KEY (`product_variant_id`) REFERENCES `product_variant` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cart_item`
--

LOCK TABLES `cart_item` WRITE;
/*!40000 ALTER TABLE `cart_item` DISABLE KEYS */;
/*!40000 ALTER TABLE `cart_item` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `chat_message`
--

DROP TABLE IF EXISTS `chat_message`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chat_message` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `sender_id` bigint(20) unsigned NOT NULL,
  `receiver_id` bigint(20) unsigned NOT NULL,
  `customer_order_id` bigint(20) unsigned DEFAULT NULL,
  `custom_request_id` bigint(20) unsigned DEFAULT NULL,
  `product_id` bigint(20) unsigned DEFAULT NULL,
  `message_body` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `sent_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_chat_sender` (`sender_id`),
  KEY `idx_chat_receiver` (`receiver_id`),
  KEY `idx_chat_order` (`customer_order_id`),
  KEY `idx_chat_request` (`custom_request_id`),
  KEY `idx_chat_product` (`product_id`),
  CONSTRAINT `fk_chat_order` FOREIGN KEY (`customer_order_id`) REFERENCES `customer_order` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_chat_product` FOREIGN KEY (`product_id`) REFERENCES `product` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_chat_receiver` FOREIGN KEY (`receiver_id`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_chat_request` FOREIGN KEY (`custom_request_id`) REFERENCES `custom_request` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_chat_sender` FOREIGN KEY (`sender_id`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chat_message`
--

LOCK TABLES `chat_message` WRITE;
/*!40000 ALTER TABLE `chat_message` DISABLE KEYS */;
INSERT INTO `chat_message` VALUES (1,5,2,NULL,NULL,1,'Halo kak, charm Furina ini double print kan?','2026-12-05 20:19:57'),(2,2,5,NULL,NULL,NULL,'Halo! Iya double print + epoxy di kedua sisi ya.','2026-12-05 21:19:57'),(3,5,2,NULL,NULL,NULL,'Oke kak, aku ambil di booth Comifuro aja ya nanti.','2026-12-06 19:19:57'),(4,6,3,NULL,NULL,NULL,'Kak, untuk poster custom-nya boleh request font judul?','2026-12-01 02:19:57'),(5,3,6,NULL,NULL,NULL,'Boleh banget, kirim referensinya di sini ya.','2026-12-01 04:19:57'),(6,2,5,NULL,4,NULL,'a','2026-12-08 06:58:29');
/*!40000 ALTER TABLE `chat_message` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `community_report`
--

DROP TABLE IF EXISTS `community_report`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `community_report` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `reporter_id` bigint(20) unsigned NOT NULL COMMENT 'pengguna yang melapor',
  `reported_user_id` bigint(20) unsigned DEFAULT NULL COMMENT 'penulis konten yang dilaporkan',
  `discussion_topic_id` bigint(20) unsigned DEFAULT NULL COMMENT 'topik yang dilaporkan / tempat pesan berada',
  `topic_message_id` bigint(20) unsigned DEFAULT NULL COMMENT 'NULL = yang dilaporkan topiknya',
  `reason_category` enum('spam','sara','pornografi','penipuan','pelecehan','lainnya') COLLATE utf8mb4_unicode_ci NOT NULL,
  `reason_note` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'keterangan tambahan dari pelapor',
  `reported_content` text COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'salinan isi konten saat dilaporkan (tetap ada walau konten dihapus)',
  `report_status` enum('pending','removed','dismissed') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending' COMMENT 'removed = konten dihapus admin, dismissed = laporan ditolak',
  `handled_by` bigint(20) unsigned DEFAULT NULL COMMENT 'admin yang menindaklanjuti',
  `admin_note` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'alasan penghapusan / alasan laporan ditolak',
  `handled_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_report_status` (`report_status`,`created_at`),
  KEY `idx_report_reporter` (`reporter_id`),
  KEY `idx_report_reported_user` (`reported_user_id`),
  KEY `idx_report_topic` (`discussion_topic_id`),
  KEY `idx_report_message` (`topic_message_id`),
  KEY `idx_report_handler` (`handled_by`),
  CONSTRAINT `fk_report_handler` FOREIGN KEY (`handled_by`) REFERENCES `user` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_report_message` FOREIGN KEY (`topic_message_id`) REFERENCES `topic_message` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_report_reported_user` FOREIGN KEY (`reported_user_id`) REFERENCES `user` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_report_reporter` FOREIGN KEY (`reporter_id`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_report_topic` FOREIGN KEY (`discussion_topic_id`) REFERENCES `discussion_topic` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `community_report`
--

LOCK TABLES `community_report` WRITE;
/*!40000 ALTER TABLE `community_report` DISABLE KEYS */;
INSERT INTO `community_report` VALUES (1,7,9,2,8,'penipuan','Minta transfer di luar Miseku, bukan soal meet-up.','Jual akun Genshin AR 60 murah meriah, transfer dulu ya. DM WA 0812-xxxx-xxxx','pending',NULL,NULL,NULL,'2026-12-06 22:19:57');
/*!40000 ALTER TABLE `community_report` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `custom_offer`
--

DROP TABLE IF EXISTS `custom_offer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `custom_offer` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `custom_request_id` bigint(20) unsigned NOT NULL,
  `artist_profile_id` bigint(20) unsigned NOT NULL,
  `offer_price` decimal(12,2) NOT NULL,
  `estimated_days` int(10) unsigned NOT NULL,
  `estimated_completion_date` date DEFAULT NULL,
  `note` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `offer_status` enum('pending','selected','rejected','cancelled') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL,
  `payment_scheme` enum('full','dp') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'full',
  `dp_amount` decimal(12,2) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_offer_request_artist` (`custom_request_id`,`artist_profile_id`),
  KEY `idx_offer_artist` (`artist_profile_id`),
  CONSTRAINT `fk_offer_artist` FOREIGN KEY (`artist_profile_id`) REFERENCES `artist_profile` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_offer_request` FOREIGN KEY (`custom_request_id`) REFERENCES `custom_request` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `custom_offer`
--

LOCK TABLES `custom_offer` WRITE;
/*!40000 ALTER TABLE `custom_offer` DISABLE KEYS */;
INSERT INTO `custom_offer` VALUES (1,1,1,280000.00,14,'2026-12-22','Bisa revisi sketsa 2x. Sudah termasuk dudukan.','selected','2026-12-06 22:19:57','2026-12-08 07:04:53','dp',160000.00),(2,1,2,320000.00,10,NULL,'Akrilik 5 mm, cetak UV dua sisi.','cancelled','2026-12-06 22:19:57','2026-12-08 07:04:53','full',NULL),(3,3,2,225000.00,12,NULL,'Termasuk 1x revisi warna.','selected','2026-11-28 22:19:57','2026-11-29 22:19:57','full',NULL),(4,4,1,110000.00,1,'2026-12-09','aaaaaaaaaaaa','rejected','2026-12-08 06:58:21','2026-12-08 06:58:52','dp',50000.00),(5,6,1,100000.00,1,'2026-12-09',NULL,'selected','2026-12-08 07:01:22','2026-12-08 07:01:35','dp',50000.00);
/*!40000 ALTER TABLE `custom_offer` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `custom_request`
--

DROP TABLE IF EXISTS `custom_request`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `custom_request` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `buyer_id` bigint(20) unsigned NOT NULL,
  `merchandise_type_id` bigint(20) unsigned NOT NULL,
  `design_character` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `quantity` int(10) unsigned NOT NULL DEFAULT 1,
  `specification` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `budget_price` decimal(12,2) DEFAULT NULL,
  `request_status` enum('open','offered','selected','completed','cancelled') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'open',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_request_buyer` (`buyer_id`),
  KEY `idx_request_type` (`merchandise_type_id`),
  CONSTRAINT `fk_request_buyer` FOREIGN KEY (`buyer_id`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_request_type` FOREIGN KEY (`merchandise_type_id`) REFERENCES `merchandise_type` (`id`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `custom_request`
--

LOCK TABLES `custom_request` WRITE;
/*!40000 ALTER TABLE `custom_request` DISABLE KEYS */;
INSERT INTO `custom_request` VALUES (1,5,2,'Furina & Neuvillette (couple)',2,'Standee akrilik 15 cm, pose berdampingan, background panggung opera.\nWarna dominan biru-putih.',300000.00,'completed','2026-12-04 22:19:57','2026-12-08 07:07:36'),(2,7,1,'Kafka versi chibi',5,'Keychain akrilik 5 cm, chibi Kafka pegang gunting. Untuk souvenir ulang tahun teman.',200000.00,'open','2026-12-06 16:19:57','2026-12-06 16:19:57'),(3,6,3,'Gojo Satoru — ilustrasi pesanan',1,'Poster A3 Gojo dengan latar Shibuya malam hari.',250000.00,'selected','2026-11-27 22:19:57','2026-11-29 22:19:57'),(4,5,11,'Gojo',1,'aaaaaaaaaaaaaaaaaaa',111111.00,'open','2026-12-08 06:57:48','2026-12-08 06:58:52'),(5,5,7,'A',1,'aaaaaaaaaaaaaaaaaaa',120000.00,'cancelled','2026-12-08 06:59:12','2026-12-08 06:59:21'),(6,5,7,'aaaaaaa',1,'aaaaaaaaaaaaaaaaaaaa',10000.00,'completed','2026-12-08 07:00:50','2026-12-08 07:03:57');
/*!40000 ALTER TABLE `custom_request` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `customer_order`
--

DROP TABLE IF EXISTS `customer_order`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customer_order` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `order_code` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `buyer_id` bigint(20) unsigned NOT NULL,
  `artist_profile_id` bigint(20) unsigned NOT NULL,
  `address_id` bigint(20) unsigned DEFAULT NULL,
  `event_booth_id` bigint(20) unsigned DEFAULT NULL,
  `order_type` enum('ready_stock','pre_order','custom','ots_event') COLLATE utf8mb4_unicode_ci NOT NULL,
  `shipping_method` enum('courier','event_pickup') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `payment_scheme` enum('full','dp') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'full',
  `product_subtotal` decimal(14,2) NOT NULL DEFAULT 0.00,
  `shipping_cost` decimal(12,2) NOT NULL DEFAULT 0.00,
  `admin_fee` decimal(12,2) NOT NULL DEFAULT 0.00,
  `total_amount` decimal(14,2) NOT NULL DEFAULT 0.00,
  `order_status` enum('awaiting_payment','paid','awaiting_production','in_production','production_completed','awaiting_settlement','shipped','ready_for_pickup','completed','cancelled','failed') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'awaiting_payment',
  `courier` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tracking_number` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `settlement_deadline` datetime DEFAULT NULL,
  `settlement_reminder_stage` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `shipping_deadline` datetime DEFAULT NULL,
  `shipping_reminder_stage` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `completed_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL,
  `custom_request_id` bigint(20) unsigned DEFAULT NULL,
  `delivered_at` datetime DEFAULT NULL,
  `auto_complete_hold` tinyint(1) NOT NULL DEFAULT 0,
  `custom_estimate_at` datetime DEFAULT NULL,
  `custom_estimate_reason` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `custom_late_at` datetime DEFAULT NULL,
  `shipped_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_order_code` (`order_code`),
  UNIQUE KEY `uq_order_request` (`custom_request_id`),
  KEY `idx_order_buyer` (`buyer_id`),
  KEY `idx_order_artist` (`artist_profile_id`),
  KEY `idx_order_address` (`address_id`),
  KEY `idx_order_booth` (`event_booth_id`),
  KEY `idx_order_status` (`order_status`,`created_at`),
  KEY `idx_order_settlement_due` (`order_status`,`settlement_deadline`),
  KEY `idx_order_shipping_due` (`order_status`,`shipping_deadline`),
  CONSTRAINT `fk_order_address` FOREIGN KEY (`address_id`) REFERENCES `address` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_order_artist` FOREIGN KEY (`artist_profile_id`) REFERENCES `artist_profile` (`id`) ON UPDATE CASCADE,
  CONSTRAINT `fk_order_booth` FOREIGN KEY (`event_booth_id`) REFERENCES `event_booth` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_order_buyer` FOREIGN KEY (`buyer_id`) REFERENCES `user` (`id`) ON UPDATE CASCADE,
  CONSTRAINT `fk_order_request_custom` FOREIGN KEY (`custom_request_id`) REFERENCES `custom_request` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=65 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customer_order`
--

LOCK TABLES `customer_order` WRITE;
/*!40000 ALTER TABLE `customer_order` DISABLE KEYS */;
INSERT INTO `customer_order` VALUES (1,'ORD-20261007-0001',5,1,7,NULL,'ready_stock','courier','full',65000.00,18000.00,3250.00,83000.00,'completed','JNE REG','JNE0000880001',NULL,0,NULL,0,'2026-10-07 22:19:57','2026-09-28 22:19:57','2026-12-06 22:19:57',NULL,NULL,0,NULL,NULL,NULL,NULL),(2,'ORD-20261008-0002',6,2,8,NULL,'ready_stock','courier','full',120000.00,18000.00,6000.00,138000.00,'completed','JNE REG','JNE0000880002',NULL,0,NULL,0,'2026-10-08 22:19:57','2026-09-29 22:19:57','2026-12-06 22:19:57',NULL,NULL,0,NULL,NULL,NULL,NULL),(3,'ORD-20261009-0003',7,2,9,NULL,'ready_stock','courier','full',120000.00,18000.00,6000.00,138000.00,'completed','JNE REG','JNE0000880003',NULL,0,NULL,0,'2026-10-09 22:19:57','2026-09-30 22:19:57','2026-12-06 22:19:57',NULL,NULL,0,NULL,NULL,NULL,NULL),(4,'ORD-20261010-0004',8,3,10,NULL,'ready_stock','courier','full',45000.00,18000.00,2250.00,63000.00,'completed','JNE REG','JNE0000880004',NULL,0,NULL,0,'2026-10-10 22:19:57','2026-10-01 22:19:57','2026-12-06 22:19:57',NULL,NULL,0,NULL,NULL,NULL,NULL),(5,'ORD-20261011-0005',9,3,11,NULL,'ready_stock','courier','full',45000.00,18000.00,2250.00,63000.00,'completed','JNE REG','JNE0000880005',NULL,0,NULL,0,'2026-10-11 22:19:57','2026-10-02 22:19:57','2026-12-06 22:19:57',NULL,NULL,0,NULL,NULL,NULL,NULL),(6,'ORD-20261012-0006',10,3,12,NULL,'ready_stock','courier','full',45000.00,18000.00,2250.00,63000.00,'completed','JNE REG','JNE0000880006',NULL,0,NULL,0,'2026-10-12 22:19:57','2026-10-03 22:19:57','2026-12-06 22:19:57',NULL,NULL,0,NULL,NULL,NULL,NULL),(7,'ORD-20261013-0007',11,1,13,NULL,'ready_stock','courier','full',35000.00,18000.00,1750.00,53000.00,'completed','JNE REG','JNE0000880007',NULL,0,NULL,0,'2026-10-13 22:19:57','2026-10-04 22:19:57','2026-12-06 22:19:57',NULL,NULL,0,NULL,NULL,NULL,NULL),(8,'ORD-20261014-0008',12,3,14,NULL,'pre_order','courier','full',275000.00,18000.00,13750.00,293000.00,'completed','JNE REG','JNE0000880008',NULL,0,NULL,0,'2026-10-14 22:19:57','2026-10-05 22:19:57','2026-12-06 22:19:57',NULL,NULL,0,NULL,NULL,NULL,NULL),(9,'ORD-20261015-0009',5,3,7,NULL,'pre_order','courier','full',275000.00,18000.00,13750.00,293000.00,'completed','JNE REG','JNE0000880009',NULL,0,NULL,0,'2026-10-15 22:19:57','2026-10-06 22:19:57','2026-12-06 22:19:57',NULL,NULL,0,NULL,NULL,NULL,NULL),(10,'ORD-20261016-0010',6,3,8,NULL,'pre_order','courier','full',275000.00,18000.00,13750.00,293000.00,'completed','JNE REG','JNE0000880010',NULL,0,NULL,0,'2026-10-16 22:19:57','2026-10-07 22:19:57','2026-12-06 22:19:57',NULL,NULL,0,NULL,NULL,NULL,NULL),(11,'ORD-20261017-0011',7,1,9,NULL,'ready_stock','courier','full',88000.00,18000.00,4400.00,106000.00,'completed','JNE REG','JNE0000880011',NULL,0,NULL,0,'2026-10-17 22:19:57','2026-10-08 22:19:57','2026-12-06 22:19:57',NULL,NULL,0,NULL,NULL,NULL,NULL),(12,'ORD-20261018-0012',8,2,10,NULL,'ready_stock','courier','full',25000.00,18000.00,1250.00,43000.00,'completed','JNE REG','JNE0000880012',NULL,0,NULL,0,'2026-10-18 22:19:57','2026-10-09 22:19:57','2026-12-06 22:19:57',NULL,NULL,0,NULL,NULL,NULL,NULL),(13,'ORD-20261019-0013',9,2,11,NULL,'ready_stock','courier','full',25000.00,18000.00,1250.00,43000.00,'completed','JNE REG','JNE0000880013',NULL,0,NULL,0,'2026-10-19 22:19:57','2026-10-10 22:19:57','2026-12-06 22:19:57',NULL,NULL,0,NULL,NULL,NULL,NULL),(14,'ORD-20261020-0014',10,3,12,NULL,'ready_stock','courier','full',95000.00,18000.00,4750.00,113000.00,'completed','JNE REG','JNE0000880014',NULL,0,NULL,0,'2026-10-20 22:19:57','2026-10-11 22:19:57','2026-12-06 22:19:57',NULL,NULL,0,NULL,NULL,NULL,NULL),(15,'ORD-20261021-0015',11,3,13,NULL,'ready_stock','courier','full',95000.00,18000.00,4750.00,113000.00,'completed','JNE REG','JNE0000880015',NULL,0,NULL,0,'2026-10-21 22:19:57','2026-10-12 22:19:57','2026-12-06 22:19:57',NULL,NULL,0,NULL,NULL,NULL,NULL),(16,'ORD-20261022-0016',12,3,14,NULL,'ready_stock','courier','full',95000.00,18000.00,4750.00,113000.00,'completed','JNE REG','JNE0000880016',NULL,0,NULL,0,'2026-10-22 22:19:57','2026-10-13 22:19:57','2026-12-06 22:19:57',NULL,NULL,0,NULL,NULL,NULL,NULL),(17,'ORD-20261023-0017',5,2,7,NULL,'ready_stock','courier','full',42000.00,18000.00,2100.00,60000.00,'completed','JNE REG','JNE0000880017',NULL,0,NULL,0,'2026-10-23 22:19:57','2026-10-14 22:19:57','2026-12-06 22:19:57',NULL,NULL,0,NULL,NULL,NULL,NULL),(18,'ORD-20261024-0018',6,2,8,NULL,'ready_stock','courier','full',42000.00,18000.00,2100.00,60000.00,'completed','JNE REG','JNE0000880018',NULL,0,NULL,0,'2026-10-24 22:19:57','2026-10-15 22:19:57','2026-12-06 22:19:57',NULL,NULL,0,NULL,NULL,NULL,NULL),(19,'ORD-20261025-0019',7,3,9,NULL,'ready_stock','courier','full',58000.00,18000.00,2900.00,76000.00,'completed','JNE REG','JNE0000880019',NULL,0,NULL,0,'2026-10-25 22:19:57','2026-10-16 22:19:57','2026-12-06 22:19:57',NULL,NULL,0,NULL,NULL,NULL,NULL),(20,'ORD-20261026-0020',8,3,10,NULL,'ready_stock','courier','full',58000.00,18000.00,2900.00,76000.00,'completed','JNE REG','JNE0000880020',NULL,0,NULL,0,'2026-10-26 22:19:57','2026-10-17 22:19:57','2026-12-06 22:19:57',NULL,NULL,0,NULL,NULL,NULL,NULL),(21,'ORD-20261027-0021',9,3,11,NULL,'ready_stock','courier','full',58000.00,18000.00,2900.00,76000.00,'completed','JNE REG','JNE0000880021',NULL,0,NULL,0,'2026-10-27 22:19:57','2026-10-18 22:19:57','2026-12-06 22:19:57',NULL,NULL,0,NULL,NULL,NULL,NULL),(22,'ORD-20261028-0022',10,1,12,NULL,'ready_stock','courier','full',68000.00,18000.00,3400.00,86000.00,'completed','JNE REG','JNE0000880022',NULL,0,NULL,0,'2026-10-28 22:19:57','2026-10-19 22:19:57','2026-12-06 22:19:57',NULL,NULL,0,NULL,NULL,NULL,NULL),(23,'ORD-20261029-0023',11,2,13,NULL,'pre_order','courier','full',122000.00,18000.00,6100.00,140000.00,'completed','JNE REG','JNE0000880023',NULL,0,NULL,0,'2026-10-29 22:19:57','2026-10-20 22:19:57','2026-12-06 22:19:57',NULL,NULL,0,NULL,NULL,NULL,NULL),(24,'ORD-20261030-0024',12,2,14,NULL,'pre_order','courier','full',122000.00,18000.00,6100.00,140000.00,'completed','JNE REG','JNE0000880024',NULL,0,NULL,0,'2026-10-30 22:19:57','2026-10-21 22:19:57','2026-12-06 22:19:57',NULL,NULL,0,NULL,NULL,NULL,NULL),(25,'ORD-20261031-0025',5,1,7,NULL,'ready_stock','courier','full',79000.00,18000.00,3950.00,97000.00,'completed','JNE REG','JNE0000880025',NULL,0,NULL,0,'2026-10-31 22:19:57','2026-10-22 22:19:57','2026-12-06 22:19:57',NULL,NULL,0,NULL,NULL,NULL,NULL),(26,'ORD-20261101-0026',6,2,8,NULL,'ready_stock','courier','full',38000.00,18000.00,1900.00,56000.00,'completed','JNE REG','JNE0000880026',NULL,0,NULL,0,'2026-11-01 22:19:57','2026-10-23 22:19:57','2026-12-06 22:19:57',NULL,NULL,0,NULL,NULL,NULL,NULL),(27,'ORD-20261102-0027',7,2,9,NULL,'ready_stock','courier','full',38000.00,18000.00,1900.00,56000.00,'completed','JNE REG','JNE0000880027',NULL,0,NULL,0,'2026-11-02 22:19:57','2026-10-24 22:19:57','2026-12-06 22:19:57',NULL,NULL,0,NULL,NULL,NULL,NULL),(28,'ORD-20261103-0028',8,3,10,NULL,'ready_stock','courier','full',27000.00,18000.00,1350.00,45000.00,'completed','JNE REG','JNE0000880028',NULL,0,NULL,0,'2026-11-03 22:19:57','2026-10-25 22:19:57','2026-12-06 22:19:57',NULL,NULL,0,NULL,NULL,NULL,NULL),(29,'ORD-20261104-0029',9,3,11,NULL,'ready_stock','courier','full',27000.00,18000.00,1350.00,45000.00,'completed','JNE REG','JNE0000880029',NULL,0,NULL,0,'2026-11-04 22:19:57','2026-10-26 22:19:57','2026-12-06 22:19:57',NULL,NULL,0,NULL,NULL,NULL,NULL),(30,'ORD-20261105-0030',10,3,12,NULL,'ready_stock','courier','full',27000.00,18000.00,1350.00,45000.00,'completed','JNE REG','JNE0000880030',NULL,0,NULL,0,'2026-11-05 22:19:57','2026-10-27 22:19:57','2026-12-06 22:19:57',NULL,NULL,0,NULL,NULL,NULL,NULL),(31,'ORD-20261106-0031',11,1,13,NULL,'pre_order','courier','full',300000.00,18000.00,15000.00,318000.00,'completed','JNE REG','JNE0000880031',NULL,0,NULL,0,'2026-11-06 22:19:57','2026-10-28 22:19:57','2026-12-06 22:19:57',NULL,NULL,0,NULL,NULL,NULL,NULL),(32,'ORD-20261107-0032',12,3,14,NULL,'ready_stock','courier','full',92000.00,18000.00,4600.00,110000.00,'completed','JNE REG','JNE0000880032',NULL,0,NULL,0,'2026-11-07 22:19:57','2026-10-29 22:19:57','2026-12-06 22:19:57',NULL,NULL,0,NULL,NULL,NULL,NULL),(33,'ORD-20261108-0033',5,3,7,NULL,'ready_stock','courier','full',92000.00,18000.00,4600.00,110000.00,'completed','JNE REG','JNE0000880033',NULL,0,NULL,0,'2026-11-08 22:19:57','2026-10-30 22:19:57','2026-12-06 22:19:57',NULL,NULL,0,NULL,NULL,NULL,NULL),(34,'ORD-20261109-0034',6,3,8,NULL,'ready_stock','courier','full',92000.00,18000.00,4600.00,110000.00,'completed','JNE REG','JNE0000880034',NULL,0,NULL,0,'2026-11-09 22:19:57','2026-10-31 22:19:57','2026-12-06 22:19:57',NULL,NULL,0,NULL,NULL,NULL,NULL),(35,'ORD-20261110-0035',7,1,9,NULL,'ready_stock','courier','full',128000.00,18000.00,6400.00,146000.00,'completed','JNE REG','JNE0000880035',NULL,0,NULL,0,'2026-11-10 22:19:57','2026-11-01 22:19:57','2026-12-06 22:19:57',NULL,NULL,0,NULL,NULL,NULL,NULL),(36,'ORD-20261111-0036',8,2,10,NULL,'pre_order','courier','full',52000.00,18000.00,2600.00,70000.00,'completed','JNE REG','JNE0000880036',NULL,0,NULL,0,'2026-11-11 22:19:57','2026-11-02 22:19:57','2026-12-06 22:19:57',NULL,NULL,0,NULL,NULL,NULL,NULL),(37,'ORD-20261112-0037',9,2,11,NULL,'pre_order','courier','full',52000.00,18000.00,2600.00,70000.00,'completed','JNE REG','JNE0000880037',NULL,0,NULL,0,'2026-11-12 22:19:57','2026-11-03 22:19:57','2026-12-06 22:19:57',NULL,NULL,0,NULL,NULL,NULL,NULL),(38,'ORD-20261113-0038',10,3,12,NULL,'ready_stock','courier','full',45000.00,18000.00,2250.00,63000.00,'completed','JNE REG','JNE0000880038',NULL,0,NULL,0,'2026-11-13 22:19:57','2026-11-04 22:19:57','2026-12-06 22:19:57',NULL,NULL,0,NULL,NULL,NULL,NULL),(39,'ORD-20261114-0039',11,3,13,NULL,'ready_stock','courier','full',45000.00,18000.00,2250.00,63000.00,'completed','JNE REG','JNE0000880039',NULL,0,NULL,0,'2026-11-14 22:19:57','2026-11-05 22:19:57','2026-12-06 22:19:57',NULL,NULL,0,NULL,NULL,NULL,NULL),(40,'ORD-20261115-0040',12,3,14,NULL,'ready_stock','courier','full',45000.00,18000.00,2250.00,63000.00,'completed','JNE REG','JNE0000880040',NULL,0,NULL,0,'2026-11-15 22:19:57','2026-11-06 22:19:57','2026-12-06 22:19:57',NULL,NULL,0,NULL,NULL,NULL,NULL),(41,'ORD-20261206-0001',5,1,7,NULL,'ready_stock','courier','full',130000.00,12000.00,0.00,142000.00,'failed','JNE REG',NULL,NULL,0,NULL,0,NULL,'2026-12-06 21:19:57','2026-12-08 06:39:33',NULL,NULL,0,NULL,NULL,NULL,NULL),(42,'ORD-20261205-0001',5,2,7,NULL,'ready_stock','courier','full',120000.00,11500.00,0.00,131500.00,'paid','JNE REG',NULL,NULL,0,'2026-12-19 22:19:57',53,NULL,'2026-12-05 22:19:57','2026-12-08 08:01:20',NULL,NULL,0,NULL,NULL,NULL,NULL),(43,'ORD-20261202-0001',5,3,7,NULL,'ready_stock','courier','full',135000.00,13000.00,0.00,148000.00,'shipped','JNE REG','JNE0012345678',NULL,0,'2026-12-16 22:19:57',0,NULL,'2026-12-02 22:19:57','2026-12-04 22:19:57',NULL,NULL,0,NULL,NULL,NULL,'2026-12-04 22:19:57'),(44,'ORD-20261130-0001',5,1,7,NULL,'ready_stock','courier','full',88000.00,12000.00,4400.00,100000.00,'completed','SiCepat REG','SCP7781230011',NULL,0,'2026-12-14 22:19:57',0,'2026-12-05 22:19:57','2026-11-30 22:19:57','2026-12-05 22:19:57',NULL,NULL,0,NULL,NULL,NULL,'2026-12-02 22:19:57'),(45,'ORD-20261204-0001',5,3,7,NULL,'pre_order','courier','dp',275000.00,13000.00,0.00,288000.00,'paid','JNE REG',NULL,NULL,0,NULL,0,NULL,'2026-12-04 22:19:57','2026-12-04 22:19:57',NULL,NULL,0,NULL,NULL,NULL,NULL),(46,'ORD-20261203-0001',5,1,NULL,3,'ready_stock','event_pickup','full',68000.00,0.00,0.00,68000.00,'failed',NULL,NULL,NULL,0,NULL,0,NULL,'2026-12-03 22:19:57','2026-12-08 06:39:42',NULL,NULL,0,NULL,NULL,NULL,NULL),(47,'ORD-20261203-0002',7,1,NULL,3,'ready_stock','event_pickup','full',65000.00,0.00,0.00,65000.00,'failed',NULL,NULL,NULL,0,NULL,0,NULL,'2026-12-03 22:19:57','2026-12-08 06:39:42',NULL,NULL,0,NULL,NULL,NULL,NULL),(48,'ORD-20261205-0002',6,1,8,NULL,'ready_stock','courier','full',70000.00,10000.00,0.00,80000.00,'paid','JNE REG',NULL,NULL,0,'2026-12-19 22:19:57',53,NULL,'2026-12-05 22:19:57','2026-12-08 08:01:20',NULL,NULL,0,NULL,NULL,NULL,NULL),(49,'ORD-20261201-0001',7,2,9,NULL,'ready_stock','courier','full',50000.00,14000.00,2500.00,64000.00,'completed','JNE REG','JNE0098765432',NULL,0,'2026-12-15 22:19:57',0,'2026-12-05 17:19:57','2026-12-01 22:19:57','2026-12-05 17:19:57',NULL,NULL,0,NULL,NULL,NULL,'2026-12-03 22:19:57'),(50,'ORD-20261111-0037',5,1,7,NULL,'pre_order','courier','dp',125000.00,12000.00,0.00,137000.00,'awaiting_settlement','JNE REG',NULL,'2026-12-18 22:19:57',54,NULL,0,NULL,'2026-11-11 22:19:57','2026-12-08 08:01:20',NULL,NULL,0,NULL,NULL,NULL,NULL),(51,'ORD-20261112-0038',6,1,8,NULL,'pre_order','courier','dp',125000.00,10000.00,0.00,135000.00,'shipped','JNE REG','JNE0055511122','2026-12-18 22:19:57',0,'2026-12-19 22:19:57',0,NULL,'2026-11-12 22:19:57','2026-12-06 22:19:57',NULL,NULL,0,NULL,NULL,NULL,'2026-12-06 22:19:57'),(52,'ORD-20261113-0039',8,1,10,NULL,'pre_order','courier','full',125000.00,14000.00,0.00,139000.00,'production_completed','JNE REG',NULL,NULL,0,'2026-12-18 22:19:57',54,NULL,'2026-11-13 22:19:57','2026-12-08 08:01:20',NULL,NULL,0,NULL,NULL,NULL,NULL),(53,'ORD-20261121-0001',10,2,12,NULL,'pre_order','courier','full',104000.00,15000.00,0.00,119000.00,'cancelled','JNE REG',NULL,NULL,0,NULL,0,NULL,'2026-11-21 22:19:57','2026-11-26 22:19:57',NULL,NULL,0,NULL,NULL,NULL,NULL),(54,'ORD-20261122-0001',11,2,13,NULL,'pre_order','courier','full',52000.00,37500.00,0.00,89500.00,'cancelled','JNE REG',NULL,NULL,0,NULL,0,NULL,'2026-11-22 22:19:57','2026-11-26 22:19:57',NULL,NULL,0,NULL,NULL,NULL,NULL),(55,'ORD-20261203-0003',8,2,10,NULL,'pre_order','courier','full',130000.00,9000.00,0.00,139000.00,'paid','JNE REG',NULL,NULL,0,NULL,0,NULL,'2026-12-03 22:19:57','2026-12-03 22:19:57',NULL,NULL,0,NULL,NULL,NULL,NULL),(56,'ORD-20261129-0001',6,2,8,NULL,'custom','courier','full',225000.00,15000.00,0.00,240000.00,'in_production','JNE REG',NULL,NULL,0,NULL,0,NULL,'2026-11-29 22:19:57','2026-11-30 22:19:57',3,NULL,0,'2026-12-11 23:19:57',NULL,NULL,NULL),(57,'ORD-20261208-0001',5,1,7,NULL,'pre_order','courier','dp',300000.00,14000.00,0.00,314000.00,'cancelled','JNE REG',NULL,NULL,0,NULL,0,NULL,'2026-12-08 06:50:39','2026-12-08 06:54:29',NULL,NULL,0,NULL,NULL,NULL,NULL),(58,'ORD-20261208-0002',5,1,7,NULL,'custom','courier','full',100000.00,14000.00,5000.00,114000.00,'completed','JNE REG','11234567890',NULL,0,'2026-12-22 07:02:20',0,'2026-12-08 07:03:57','2026-12-08 07:01:36','2026-12-08 07:03:57',6,NULL,0,'2026-12-09 16:59:59',NULL,NULL,'2026-12-08 07:02:31'),(59,'ORD-20261208-0003',5,1,7,NULL,'custom','courier','dp',280000.00,14000.00,14000.00,294000.00,'completed','JNE REG','12345','2026-12-22 07:06:05',0,'2026-12-22 07:06:35',0,'2026-12-08 07:07:36','2026-12-08 07:04:53','2026-12-08 07:07:36',1,NULL,0,'2026-12-22 16:59:59',NULL,NULL,'2026-12-08 07:07:11'),(60,'ORD-20261208-0004',5,2,7,NULL,'pre_order','courier','full',89000.00,10000.00,0.00,99000.00,'failed','JNE REG',NULL,NULL,0,NULL,0,NULL,'2026-12-06 07:09:23','2026-12-08 07:11:28',NULL,NULL,0,NULL,NULL,NULL,NULL),(61,'ORD-20261208-0005',5,2,7,NULL,'pre_order','courier','full',89000.00,10000.00,0.00,99000.00,'cancelled','JNE REG',NULL,NULL,0,NULL,0,NULL,'2026-12-08 07:14:16','2026-12-08 07:15:08',NULL,NULL,0,NULL,NULL,NULL,NULL),(62,'ORD-20261208-0006',5,2,7,NULL,'pre_order','courier','full',45000.00,10000.00,0.00,55000.00,'cancelled','JNE REG',NULL,NULL,0,'2026-12-06 07:18:32',0,NULL,'2026-12-08 07:16:32','2026-12-08 07:19:39',NULL,NULL,0,NULL,NULL,NULL,NULL),(63,'ORD-20261208-0007',5,2,7,NULL,'pre_order','courier','dp',45000.00,10000.00,0.00,55000.00,'failed','JNE REG',NULL,'2026-12-03 07:18:46',0,NULL,0,NULL,'2026-12-08 07:17:36','2026-12-08 07:23:19',NULL,NULL,0,NULL,NULL,NULL,NULL),(64,'ORD-20261208-0008',5,2,NULL,8,'ready_stock','event_pickup','full',38000.00,0.00,1900.00,38000.00,'completed',NULL,NULL,NULL,0,NULL,0,'2026-12-08 07:27:20','2026-12-08 07:26:09','2026-12-08 07:27:20',NULL,NULL,0,NULL,NULL,NULL,NULL);
/*!40000 ALTER TABLE `customer_order` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `design_option`
--

DROP TABLE IF EXISTS `design_option`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `design_option` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `design_poll_id` bigint(20) unsigned NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_option_poll` (`design_poll_id`),
  CONSTRAINT `fk_option_poll` FOREIGN KEY (`design_poll_id`) REFERENCES `design_poll` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `design_option`
--

LOCK TABLES `design_option` WRITE;
/*!40000 ALTER TABLE `design_option` DISABLE KEYS */;
INSERT INTO `design_option` VALUES (1,1,'Pose duduk di panggung opera'),(2,1,'Pose menari dengan Fontaine'),(3,1,'Chibi dengan Mademoiselle Crabaletta'),(4,2,'Palet biru malam'),(5,2,'Palet senja oranye'),(6,3,'A'),(7,3,'A'),(8,4,'A'),(9,4,'A'),(10,5,'A'),(11,5,'A');
/*!40000 ALTER TABLE `design_option` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `design_poll`
--

DROP TABLE IF EXISTS `design_poll`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `design_poll` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `artist_profile_id` bigint(20) unsigned NOT NULL,
  `poll_title` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `start_date` datetime NOT NULL,
  `end_date` datetime NOT NULL,
  `poll_status` enum('running','completed','cancelled') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'running',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL,
  `fandom_id` bigint(20) unsigned DEFAULT NULL,
  `open_notified_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_poll_artist` (`artist_profile_id`),
  KEY `idx_poll_period` (`end_date`,`poll_status`),
  CONSTRAINT `fk_poll_artist` FOREIGN KEY (`artist_profile_id`) REFERENCES `artist_profile` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `design_poll`
--

LOCK TABLES `design_poll` WRITE;
/*!40000 ALTER TABLE `design_poll` DISABLE KEYS */;
INSERT INTO `design_poll` VALUES (1,1,'Desain acrylic stand Furina edisi ulang tahun','Pilih pose favoritmu! Desain pemenang akan dibuka sebagai pre-order bulan depan.','2026-12-03 22:19:57','2026-12-10 22:19:57','running','2026-12-06 22:19:57','2026-12-06 22:19:57',NULL,NULL),(2,2,'Art print Gojo — pilih palet warnanya','Dua palet warna untuk art print A4 berikutnya.','2026-11-21 22:19:57','2026-11-28 22:19:57','completed','2026-11-21 22:19:57','2026-11-28 22:19:57',NULL,NULL),(3,2,'A','A','2026-12-08 07:29:00','2026-12-07 07:29:00','completed','2026-12-08 07:30:25','2026-12-08 07:31:10',1,NULL),(4,2,'AA','A','2026-12-08 07:31:00','2026-12-06 06:31:00','completed','2026-12-08 07:31:47','2026-12-08 07:33:38',4,'2026-12-08 07:32:35'),(5,2,'AAA','A','2026-12-08 07:33:00','2026-12-15 07:33:00','completed','2026-12-08 07:34:01','2026-12-08 07:34:04',1,NULL);
/*!40000 ALTER TABLE `design_poll` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `design_vote`
--

DROP TABLE IF EXISTS `design_vote`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `design_vote` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `design_poll_id` bigint(20) unsigned NOT NULL,
  `design_option_id` bigint(20) unsigned NOT NULL,
  `user_id` bigint(20) unsigned NOT NULL,
  `voted_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_vote_poll_user` (`design_poll_id`,`user_id`),
  UNIQUE KEY `uq_vote_option_user` (`design_option_id`,`user_id`),
  KEY `idx_vote_user` (`user_id`),
  CONSTRAINT `fk_vote_option` FOREIGN KEY (`design_option_id`) REFERENCES `design_option` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_vote_poll` FOREIGN KEY (`design_poll_id`) REFERENCES `design_poll` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_vote_user` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `design_vote`
--

LOCK TABLES `design_vote` WRITE;
/*!40000 ALTER TABLE `design_vote` DISABLE KEYS */;
INSERT INTO `design_vote` VALUES (1,1,1,6,'2026-12-06 22:19:57'),(2,1,2,7,'2026-12-06 22:19:57'),(3,1,1,8,'2026-12-06 22:19:57'),(4,1,1,9,'2026-12-06 22:19:57'),(5,1,1,10,'2026-12-06 22:19:57'),(6,2,4,5,'2026-11-24 22:19:57'),(7,2,4,7,'2026-11-24 22:19:57'),(8,2,4,8,'2026-11-24 22:19:57'),(9,2,5,11,'2026-11-24 22:19:57'),(10,2,5,12,'2026-11-24 22:19:57'),(11,4,9,5,'2026-12-08 07:32:39');
/*!40000 ALTER TABLE `design_vote` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `discussion_topic`
--

DROP TABLE IF EXISTS `discussion_topic`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `discussion_topic` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `fandom_id` bigint(20) unsigned NOT NULL,
  `creator_id` bigint(20) unsigned NOT NULL,
  `title` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_topic_fandom` (`fandom_id`,`created_at`),
  KEY `idx_topic_creator` (`creator_id`),
  CONSTRAINT `fk_topic_creator` FOREIGN KEY (`creator_id`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_topic_fandom` FOREIGN KEY (`fandom_id`) REFERENCES `fandom` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `discussion_topic`
--

LOCK TABLES `discussion_topic` WRITE;
/*!40000 ALTER TABLE `discussion_topic` DISABLE KEYS */;
INSERT INTO `discussion_topic` VALUES (1,1,5,'Rekomendasi artis lokal buat merch Furina?','2026-12-01 22:19:57','2026-12-01 22:19:57'),(2,1,7,'Jadwal meet-up fans di Comifuro 20','2026-12-04 22:19:57','2026-12-04 22:19:57'),(3,3,6,'Pamer koleksi merch Gojo kalian!','2026-11-28 22:19:57','2026-11-28 22:19:57');
/*!40000 ALTER TABLE `discussion_topic` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `event`
--

DROP TABLE IF EXISTS `event`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `event` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `event_name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `location` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `created_by` bigint(20) unsigned DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_event_period` (`start_date`,`end_date`),
  KEY `fk_event_creator` (`created_by`),
  CONSTRAINT `fk_event_creator` FOREIGN KEY (`created_by`) REFERENCES `user` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `event`
--

LOCK TABLES `event` WRITE;
/*!40000 ALTER TABLE `event` DISABLE KEYS */;
INSERT INTO `event` VALUES (1,'Comifuro 19','ICE BSD Hall 7–8, Tangerang','2026-10-07','2026-10-08',1,'2026-12-06 22:19:57','2026-12-06 22:19:57'),(2,'Comifuro 20','ICE BSD Hall 5–6, Tangerang','2026-12-05','2026-12-07',1,'2026-12-06 22:19:57','2026-12-06 22:19:57'),(3,'Indonesia Comic Con 2026','JCC Senayan, Jakarta','2026-12-07','2026-12-28',1,'2026-12-06 22:19:57','2026-12-08 07:24:54');
/*!40000 ALTER TABLE `event` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `event_booth`
--

DROP TABLE IF EXISTS `event_booth`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `event_booth` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `event_id` bigint(20) unsigned NOT NULL,
  `artist_profile_id` bigint(20) unsigned NOT NULL,
  `booth_number` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `operating_hours` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `attend_days` set('1','2','3','4','5','6','7') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '1',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_booth_event_artist` (`event_id`,`artist_profile_id`,`booth_number`),
  KEY `idx_booth_artist` (`artist_profile_id`),
  CONSTRAINT `fk_booth_artist` FOREIGN KEY (`artist_profile_id`) REFERENCES `artist_profile` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_booth_event` FOREIGN KEY (`event_id`) REFERENCES `event` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `event_booth`
--

LOCK TABLES `event_booth` WRITE;
/*!40000 ALTER TABLE `event_booth` DISABLE KEYS */;
INSERT INTO `event_booth` VALUES (1,1,1,'K-14','10:00-20:00','1,2','2026-12-06 22:19:57','2026-12-06 22:19:57'),(2,1,3,'K-15','10:00-20:00','2','2026-12-06 22:19:57','2026-12-06 22:19:57'),(3,2,1,'A-12','10:00-21:00','1,2,3','2026-12-06 22:19:57','2026-12-06 22:19:57'),(4,2,2,'B-03','10:00-21:00','1,2,3','2026-12-06 22:19:57','2026-12-06 22:19:57'),(5,2,3,'C-21','10:00-21:00','1,2,3','2026-12-06 22:19:57','2026-12-06 22:19:57'),(6,3,1,'D-07','10:00-21:00','1,2','2026-12-06 22:19:57','2026-12-06 22:19:57'),(7,3,3,'D-08','12:00-21:00','2','2026-12-06 22:19:57','2026-12-06 22:19:57'),(8,3,2,'B-12','10:00-21:00','1,2,3,4,5,6,7','2026-12-08 07:25:57','2026-12-08 07:25:57');
/*!40000 ALTER TABLE `event_booth` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `event_pickup`
--

DROP TABLE IF EXISTS `event_pickup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `event_pickup` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `event_booth_id` bigint(20) unsigned NOT NULL,
  `qr_code` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `pickup_status` enum('not_picked_up','picked_up','forfeited') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'not_picked_up',
  `picked_up_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL,
  `customer_order_id` bigint(20) unsigned NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_pickup_code_qr` (`qr_code`),
  UNIQUE KEY `uq_pickup_order` (`customer_order_id`),
  KEY `idx_pickup_booth` (`event_booth_id`),
  CONSTRAINT `fk_event_pickup_customer_order1` FOREIGN KEY (`customer_order_id`) REFERENCES `customer_order` (`id`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `fk_pickup_booth` FOREIGN KEY (`event_booth_id`) REFERENCES `event_booth` (`id`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `event_pickup`
--

LOCK TABLES `event_pickup` WRITE;
/*!40000 ALTER TABLE `event_pickup` DISABLE KEYS */;
INSERT INTO `event_pickup` VALUES (1,3,'MSK-XRIWZAOQDTSM','forfeited',NULL,'2026-12-06 22:19:57','2026-12-08 06:39:42',46),(2,3,'MSK-CHMIWRQLPIVU','forfeited',NULL,'2026-12-06 22:19:57','2026-12-08 06:39:42',47),(3,8,'MSK-Y6BI2OMZNUVA','picked_up','2026-12-08 07:27:20','2026-12-08 07:26:39','2026-12-08 07:27:20',64);
/*!40000 ALTER TABLE `event_pickup` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `event_proposal`
--

DROP TABLE IF EXISTS `event_proposal`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `event_proposal` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `artist_profile_id` bigint(20) unsigned NOT NULL,
  `event_name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `location` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `reviewed_by` bigint(20) unsigned DEFAULT NULL,
  `reviewed_at` datetime DEFAULT NULL,
  `review_note` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `event_id` bigint(20) unsigned DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_eventproposal_status` (`status`,`created_at`),
  KEY `idx_eventproposal_artist` (`artist_profile_id`),
  KEY `idx_eventproposal_admin` (`reviewed_by`),
  KEY `idx_eventproposal_event` (`event_id`),
  CONSTRAINT `fk_eventproposal_admin` FOREIGN KEY (`reviewed_by`) REFERENCES `user` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_eventproposal_artist` FOREIGN KEY (`artist_profile_id`) REFERENCES `artist_profile` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_eventproposal_event` FOREIGN KEY (`event_id`) REFERENCES `event` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `event_proposal`
--

LOCK TABLES `event_proposal` WRITE;
/*!40000 ALTER TABLE `event_proposal` DISABLE KEYS */;
/*!40000 ALTER TABLE `event_proposal` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fandom`
--

DROP TABLE IF EXISTS `fandom`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fandom` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `fandom_name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('active','pending','rejected') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `proposed_by` bigint(20) unsigned DEFAULT NULL,
  `review_note` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_fandom_name` (`fandom_name`),
  KEY `idx_fandom_status` (`status`),
  KEY `idx_fandom_proposer` (`proposed_by`),
  CONSTRAINT `fk_fandom_proposer` FOREIGN KEY (`proposed_by`) REFERENCES `user` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fandom`
--

LOCK TABLES `fandom` WRITE;
/*!40000 ALTER TABLE `fandom` DISABLE KEYS */;
INSERT INTO `fandom` VALUES (1,'Genshin Impact','active',NULL,NULL),(2,'Honkai: Star Rail','active',NULL,NULL),(3,'Jujutsu Kaisen','active',NULL,NULL),(4,'Project Sekai','active',NULL,NULL),(5,'Blue Lock','active',NULL,NULL),(6,'Identity V','active',NULL,NULL),(7,'Wind Breaker','pending',2,NULL);
/*!40000 ALTER TABLE `fandom` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fandom_character`
--

DROP TABLE IF EXISTS `fandom_character`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fandom_character` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `fandom_id` bigint(20) unsigned NOT NULL,
  `character_name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('active','pending','rejected') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `proposed_by` bigint(20) unsigned DEFAULT NULL,
  `review_note` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_character_fandom_name` (`fandom_id`,`character_name`),
  KEY `idx_character_status` (`status`),
  KEY `idx_character_proposer` (`proposed_by`),
  CONSTRAINT `fk_character_fandom` FOREIGN KEY (`fandom_id`) REFERENCES `fandom` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_character_proposer` FOREIGN KEY (`proposed_by`) REFERENCES `user` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fandom_character`
--

LOCK TABLES `fandom_character` WRITE;
/*!40000 ALTER TABLE `fandom_character` DISABLE KEYS */;
INSERT INTO `fandom_character` VALUES (1,1,'Furina','active',NULL,NULL),(2,1,'Raiden Shogun','active',NULL,NULL),(3,1,'Nahida','active',NULL,NULL),(4,1,'Xiao','active',NULL,NULL),(5,2,'Kafka','active',NULL,NULL),(6,2,'Firefly','active',NULL,NULL),(7,2,'Robin','active',NULL,NULL),(8,3,'Gojo Satoru','active',NULL,NULL),(9,3,'Nobara Kugisaki','active',NULL,NULL),(10,3,'Megumi Fushiguro','active',NULL,NULL),(11,4,'Kaito','active',NULL,NULL),(12,4,'Miku Hatsune','active',NULL,NULL),(13,4,'Kanade Yoisaki','active',NULL,NULL),(14,5,'Isagi Yoichi','active',NULL,NULL),(15,5,'Bachira Meguru','active',NULL,NULL),(16,6,'Fiona Gilman','active',NULL,NULL),(17,6,'Vera Nair','active',NULL,NULL),(18,5,'Aku','active',3,NULL);
/*!40000 ALTER TABLE `fandom_character` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fandom_member`
--

DROP TABLE IF EXISTS `fandom_member`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fandom_member` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `fandom_id` bigint(20) unsigned NOT NULL,
  `user_id` bigint(20) unsigned NOT NULL,
  `role` enum('member','moderator') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'member',
  `joined_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_member_fandom_user` (`fandom_id`,`user_id`),
  KEY `idx_member_user` (`user_id`),
  CONSTRAINT `fk_member_fandom` FOREIGN KEY (`fandom_id`) REFERENCES `fandom` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_member_user` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fandom_member`
--

LOCK TABLES `fandom_member` WRITE;
/*!40000 ALTER TABLE `fandom_member` DISABLE KEYS */;
INSERT INTO `fandom_member` VALUES (1,1,5,'member','2026-10-27 22:19:57'),(2,1,6,'member','2026-11-07 22:19:57'),(3,1,7,'member','2026-11-08 22:19:57'),(4,1,9,'member','2026-11-10 22:19:57'),(5,1,2,'member','2026-11-01 22:19:57'),(6,3,6,'member','2026-11-03 22:19:57'),(7,3,8,'member','2026-11-16 22:19:57'),(8,3,3,'member','2026-11-16 22:19:57'),(9,2,7,'member','2026-11-21 22:19:57'),(10,4,5,'member','2026-11-24 22:19:57');
/*!40000 ALTER TABLE `fandom_member` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fandom_theming`
--

DROP TABLE IF EXISTS `fandom_theming`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fandom_theming` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `fandom_id` bigint(20) unsigned NOT NULL,
  `theming_name` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `primary_color` char(7) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'hex warna utama',
  `secondary_color` char(7) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'hex ujung gradasi',
  `accent_color` char(7) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'hex aksen (opsional)',
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_by` bigint(20) unsigned DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_theming_fandom_name` (`fandom_id`,`theming_name`),
  KEY `idx_theming_active` (`is_active`),
  KEY `idx_theming_created_by` (`created_by`),
  CONSTRAINT `fk_theming_created_by` FOREIGN KEY (`created_by`) REFERENCES `user` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_theming_fandom` FOREIGN KEY (`fandom_id`) REFERENCES `fandom` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fandom_theming`
--

LOCK TABLES `fandom_theming` WRITE;
/*!40000 ALTER TABLE `fandom_theming` DISABLE KEYS */;
INSERT INTO `fandom_theming` VALUES (1,1,'Teyvat Starlight','#2f5d9e','#d4a64a','#5fc4c9',1,1,'2026-12-06 22:19:57','2026-12-06 22:19:57'),(2,1,'Fontaine Hydro','#1d6fb8','#5cc8d8','#f2c14e',1,1,'2026-12-06 22:19:57','2026-12-06 22:19:57'),(3,2,'Astral Express','#4b3a8f','#e2a75c','#8bd3f7',1,1,'2026-12-06 22:19:57','2026-12-06 22:19:57'),(4,3,'Cursed Energy','#2a3a8f','#b91c5c','#38bdf8',1,1,'2026-12-06 22:19:57','2026-12-06 22:19:57'),(5,4,'Miku Teal','#0f9e99','#e85fa5','#ffd166',1,1,'2026-12-06 22:19:57','2026-12-06 22:19:57'),(6,5,'Egoist Blue','#1d4ed8','#22d3ee','#a3e635',1,1,'2026-12-06 22:19:57','2026-12-06 22:19:57'),(7,6,'Manor Night','#5b3a29','#9b2c2c','#d6b370',1,1,'2026-12-06 22:19:57','2026-12-06 22:19:57');
/*!40000 ALTER TABLE `fandom_theming` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `favorite_fandom`
--

DROP TABLE IF EXISTS `favorite_fandom`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `favorite_fandom` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL,
  `fandom_id` bigint(20) unsigned NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_favorite_user_fandom` (`user_id`,`fandom_id`),
  KEY `idx_favorite_fandom` (`fandom_id`),
  CONSTRAINT `fk_favorite_fandom` FOREIGN KEY (`fandom_id`) REFERENCES `fandom` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_favorite_user` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `favorite_fandom`
--

LOCK TABLES `favorite_fandom` WRITE;
/*!40000 ALTER TABLE `favorite_fandom` DISABLE KEYS */;
INSERT INTO `favorite_fandom` VALUES (1,5,1,'2026-11-16 22:19:57'),(2,5,4,'2026-11-16 22:19:57'),(3,6,3,'2026-11-16 22:19:57'),(4,7,2,'2026-11-16 22:19:57'),(5,7,1,'2026-11-16 22:19:57');
/*!40000 ALTER TABLE `favorite_fandom` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `file_upload`
--

DROP TABLE IF EXISTS `file_upload`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `file_upload` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `url` varchar(500) COLLATE utf8mb4_unicode_ci NOT NULL,
  `source_table` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `source_id` bigint(20) unsigned NOT NULL,
  `uploaded_by` bigint(20) unsigned DEFAULT NULL,
  `sort_order` tinyint(3) unsigned NOT NULL DEFAULT 1,
  `uploaded_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_file_source` (`source_table`,`source_id`),
  KEY `idx_file_uploader` (`uploaded_by`),
  CONSTRAINT `fk_file_uploader` FOREIGN KEY (`uploaded_by`) REFERENCES `user` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=70 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `file_upload`
--

LOCK TABLES `file_upload` WRITE;
/*!40000 ALTER TABLE `file_upload` DISABLE KEYS */;
INSERT INTO `file_upload` VALUES (1,'/img/dummy/avatar-1.jpg','user_profile_photo',2,NULL,1,'2026-12-06 22:19:54'),(2,'/img/dummy/banner-1.jpg','artist_profile',1,2,1,'2026-12-06 22:19:54'),(3,'/img/dummy/avatar-2.jpg','user_profile_photo',3,NULL,1,'2026-12-06 22:19:54'),(4,'/img/dummy/banner-2.jpg','artist_profile',2,3,1,'2026-12-06 22:19:54'),(5,'/img/dummy/avatar-3.jpg','user_profile_photo',4,NULL,1,'2026-12-06 22:19:55'),(6,'/img/dummy/banner-3.jpg','artist_profile',3,4,1,'2026-12-06 22:19:55'),(7,'/img/products/product-1.jpg','product',1,2,1,'2026-12-06 22:19:56'),(8,'/img/products/product-2.jpg','product',2,3,1,'2026-12-06 22:19:56'),(9,'/img/products/product-3.jpg','product',3,4,1,'2026-12-06 22:19:56'),(10,'/img/products/product-4.jpg','product',4,2,1,'2026-12-06 22:19:56'),(11,'/img/products/product-5.jpg','product',5,3,1,'2026-12-06 22:19:56'),(12,'/img/products/product-6.jpg','product',6,4,1,'2026-12-06 22:19:56'),(13,'/img/products/product-7.jpg','product',7,2,1,'2026-12-06 22:19:56'),(14,'/img/products/product-8.jpg','product',8,3,1,'2026-12-06 22:19:56'),(15,'/img/products/product-9.jpg','product',9,4,1,'2026-12-06 22:19:56'),(16,'/img/products/product-10.jpg','product',10,2,1,'2026-12-06 22:19:56'),(17,'/img/products/product-11.jpg','product',11,3,1,'2026-12-06 22:19:56'),(18,'/img/products/product-12.jpg','product',12,4,1,'2026-12-06 22:19:56'),(19,'/img/products/product-13.jpg','product',13,2,1,'2026-12-06 22:19:56'),(20,'/img/products/product-14.jpg','product',14,3,1,'2026-12-06 22:19:56'),(21,'/img/products/product-15.jpg','product',15,4,1,'2026-12-06 22:19:56'),(22,'/img/products/product-16.jpg','product',16,2,1,'2026-12-06 22:19:56'),(23,'/img/products/product-17.jpg','product',17,3,1,'2026-12-06 22:19:56'),(24,'/img/products/product-18.jpg','product',18,4,1,'2026-12-06 22:19:56'),(25,'/img/products/product-19.jpg','product',19,2,1,'2026-12-06 22:19:56'),(26,'/img/products/product-20.jpg','product',20,3,1,'2026-12-06 22:19:56'),(27,'/img/products/product-21.jpg','product',21,4,1,'2026-12-06 22:19:57'),(28,'/img/products/product-22.jpg','product',22,2,1,'2026-12-06 22:19:57'),(29,'/img/products/product-23.jpg','product',23,3,1,'2026-12-06 22:19:57'),(30,'/img/products/product-24.jpg','product',24,4,1,'2026-12-06 22:19:57'),(31,'/img/dummy/banner-1.jpg','fandom_theming_banner',1,NULL,1,'2026-12-06 22:19:57'),(32,'/img/dummy/banner-2.jpg','fandom_theming_banner',2,NULL,1,'2026-12-06 22:19:57'),(33,'/img/dummy/banner-3.jpg','fandom_theming_banner',3,NULL,1,'2026-12-06 22:19:57'),(34,'/img/dummy/banner-2.jpg','fandom_theming_banner',4,NULL,1,'2026-12-06 22:19:57'),(35,'/img/dummy/banner-1.jpg','fandom_theming_banner',5,NULL,1,'2026-12-06 22:19:57'),(36,'/img/dummy/banner-3.jpg','fandom_theming_banner',6,NULL,1,'2026-12-06 22:19:57'),(37,'/img/dummy/banner-2.jpg','fandom_theming_banner',7,NULL,1,'2026-12-06 22:19:57'),(38,'order-proofs/demo-paket.jpg','order_shipping_proof',43,4,1,'2026-12-06 22:19:57'),(39,'order-proofs/demo-paket.jpg','order_shipping_proof',44,2,1,'2026-12-06 22:19:57'),(40,'order-proofs/demo-paket.jpg','order_shipping_proof',49,3,1,'2026-12-06 22:19:57'),(41,'/img/products/product-8.jpg','order_return',1,7,1,'2026-12-06 22:19:57'),(42,'order-proofs/demo-paket.jpg','order_shipping_proof',51,2,1,'2026-12-06 22:19:57'),(43,'/img/products/product-1.jpg','design_option_image',1,NULL,1,'2026-12-06 22:19:57'),(44,'/img/products/product-13.jpg','design_option_image',2,NULL,1,'2026-12-06 22:19:57'),(45,'/img/products/product-19.jpg','design_option_image',3,NULL,1,'2026-12-06 22:19:57'),(46,'/img/products/product-5.jpg','design_option_image',4,NULL,1,'2026-12-06 22:19:57'),(47,'/img/products/product-11.jpg','design_option_image',5,NULL,1,'2026-12-06 22:19:57'),(48,'/img/products/product-5.jpg','product',25,3,1,'2026-12-06 22:19:57'),(49,'/img/products/product-2.jpg','custom_request',1,5,1,'2026-12-06 22:19:57'),(50,'/img/dummy/banner-3.jpg','withdrawal_transfer_proof',1,NULL,1,'2026-12-06 22:19:57'),(51,'/uploads/withdrawals/d7KMahSNAmQ65Bv5oG92zDjyqo78mI1MGflPCqse.png','withdrawal_transfer_proof',3,1,1,'2026-12-08 13:44:12'),(52,'/uploads/custom/RTNLAL7cSITH8UROeMZZx7cixTEgxHda89ocRygB.png','custom_request',6,5,1,'2026-12-08 14:00:50'),(53,'order-proofs/ePILi9UKcvAeRo4EBxhwdjYKkUih2JGPNZ0M4A6P.png','order_custom_product',58,2,1,'2026-12-08 14:02:20'),(54,'order-proofs/hxQJb9puiU2QbmVuPLV14aD4uj36txyRD27WASLc.png','order_shipping_proof',58,2,1,'2026-12-08 14:02:31'),(55,'order-proofs/MK3ZNSQVJAX30BJKrfMrA2dICLGkkqIlpUPnE5EF.png','order_custom_product',59,2,1,'2026-12-08 14:06:05'),(56,'order-proofs/O4z5yBouvkMcSRlU3HgrXftWgNNioIwYF9rQPVBy.png','order_shipping_proof',59,2,1,'2026-12-08 14:07:11'),(57,'/uploads/products/8qyCn6WOCyzXRVKVPjQgCQC7aQ2I1vCCf1tV1dYK.png','product',26,3,1,'2026-12-08 14:16:06'),(58,'/uploads/products/variants/c2bf9bd4-7ae1-41a7-8226-d9a6ec920c64.png','product_variant_image',1,3,1,'2026-12-08 14:16:06'),(59,'/uploads/products/variants/oYmuMoa4izDNOwzJztpZbeuxl6EiW2e4AJ6FwpCg.png','product_variant_image',2,3,1,'2026-12-08 14:16:07'),(60,'/uploads/products/variants/oYmuMoa4izDNOwzJztpZbeuxl6EiW2e4AJ6FwpCg.png','order_item_variant_image',59,5,1,'2026-12-08 14:16:32'),(61,'/uploads/products/variants/c2bf9bd4-7ae1-41a7-8226-d9a6ec920c64.png','order_item_variant_image',60,5,1,'2026-12-08 14:17:36'),(62,'/uploads/products/b6np7bk8ZyKle1PmeqHeLh0S0MZncUdfAdaMMmx9.png','product',27,3,1,'2026-12-08 14:28:52'),(63,'/uploads/polls/0tHw6wDFHAc9FX8ihAsIVPH8OJJZIKWfcAmvfqyP.png','design_option_image',6,3,1,'2026-12-08 14:30:25'),(64,'/uploads/polls/KVkRd6akg8kwicVpIuPhiuuu2habJRuw9PjwDOaG.png','design_option_image',7,3,1,'2026-12-08 14:30:25'),(65,'/uploads/polls/bsnNo33JZajA9K85sSzkC49rVjXYYmDQKbGFQljg.png','design_option_image',8,3,1,'2026-12-08 14:31:47'),(66,'/uploads/polls/6a3LXuv5I0PdWLiYhgDaUeYXibSGQXY4HJOGJHOd.png','design_option_image',9,3,1,'2026-12-08 14:31:47'),(67,'/uploads/polls/ARDRmSM0sy1QoOnzMEWEaAwKtdrAmwGBah7AbG0Z.png','design_option_image',10,3,1,'2026-12-08 14:34:01'),(68,'/uploads/polls/2HrmdqI79UVhW2JCjaTdw0yTb30HAiuTiKoZU5fP.png','design_option_image',11,3,1,'2026-12-08 14:34:01'),(69,'/uploads/refunds/6xWbY5DIVPvTIzhmbSPtgw5lYwy5IRaBu3QMHgut.png','payment_refund_proof',58,1,1,'2026-12-08 15:23:41');
/*!40000 ALTER TABLE `file_upload` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `merchandise_type`
--

DROP TABLE IF EXISTS `merchandise_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `merchandise_type` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `type_name` varchar(80) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('active','pending','rejected') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `proposed_by` bigint(20) unsigned DEFAULT NULL,
  `review_note` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_type_name` (`type_name`),
  KEY `idx_type_status` (`status`),
  KEY `idx_type_proposer` (`proposed_by`),
  CONSTRAINT `fk_type_proposer` FOREIGN KEY (`proposed_by`) REFERENCES `user` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `merchandise_type`
--

LOCK TABLES `merchandise_type` WRITE;
/*!40000 ALTER TABLE `merchandise_type` DISABLE KEYS */;
INSERT INTO `merchandise_type` VALUES (1,'Keychain','active',NULL,NULL),(2,'Standee','active',NULL,NULL),(3,'Poster','active',NULL,NULL),(4,'Sticker Set','active',NULL,NULL),(5,'Acrylic Charm','active',NULL,NULL),(6,'Enamel Pin','active',NULL,NULL),(7,'Tote Bag','active',NULL,NULL),(8,'Photocard','active',NULL,NULL),(9,'Plushie','active',NULL,NULL),(10,'Art Print','active',NULL,NULL),(11,'Washi Tape','active',NULL,NULL),(12,'Badge Set','active',NULL,NULL),(13,'Mousepad','pending',1,NULL),(14,'Acrylic Stand','active',3,NULL);
/*!40000 ALTER TABLE `merchandise_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_item`
--

DROP TABLE IF EXISTS `order_item`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_item` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `customer_order_id` bigint(20) unsigned NOT NULL,
  `product_id` bigint(20) unsigned NOT NULL,
  `po_batch_id` bigint(20) unsigned DEFAULT NULL,
  `quantity` int(10) unsigned NOT NULL DEFAULT 1,
  `unit_price` decimal(12,2) NOT NULL,
  `subtotal` decimal(14,2) NOT NULL,
  `product_variant_id` bigint(20) unsigned DEFAULT NULL,
  `variant_name` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_item_order` (`customer_order_id`),
  KEY `idx_item_product` (`product_id`),
  KEY `idx_item_batch` (`po_batch_id`),
  KEY `idx_item_variant` (`product_variant_id`),
  CONSTRAINT `fk_item_batch` FOREIGN KEY (`po_batch_id`) REFERENCES `po_batch` (`id`) ON UPDATE CASCADE,
  CONSTRAINT `fk_item_order` FOREIGN KEY (`customer_order_id`) REFERENCES `customer_order` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_item_product` FOREIGN KEY (`product_id`) REFERENCES `product` (`id`) ON UPDATE CASCADE,
  CONSTRAINT `fk_item_variant` FOREIGN KEY (`product_variant_id`) REFERENCES `product_variant` (`id`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=62 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_item`
--

LOCK TABLES `order_item` WRITE;
/*!40000 ALTER TABLE `order_item` DISABLE KEYS */;
INSERT INTO `order_item` VALUES (1,1,1,NULL,1,65000.00,65000.00,NULL,NULL),(2,2,2,NULL,1,120000.00,120000.00,NULL,NULL),(3,3,2,NULL,1,120000.00,120000.00,NULL,NULL),(4,4,3,NULL,1,45000.00,45000.00,NULL,NULL),(5,5,3,NULL,1,45000.00,45000.00,NULL,NULL),(6,6,3,NULL,1,45000.00,45000.00,NULL,NULL),(7,7,4,NULL,1,35000.00,35000.00,NULL,NULL),(8,8,6,NULL,1,275000.00,275000.00,NULL,NULL),(9,9,6,NULL,1,275000.00,275000.00,NULL,NULL),(10,10,6,NULL,1,275000.00,275000.00,NULL,NULL),(11,11,7,NULL,1,88000.00,88000.00,NULL,NULL),(12,12,8,NULL,1,25000.00,25000.00,NULL,NULL),(13,13,8,NULL,1,25000.00,25000.00,NULL,NULL),(14,14,9,NULL,1,95000.00,95000.00,NULL,NULL),(15,15,9,NULL,1,95000.00,95000.00,NULL,NULL),(16,16,9,NULL,1,95000.00,95000.00,NULL,NULL),(17,17,11,NULL,1,42000.00,42000.00,NULL,NULL),(18,18,11,NULL,1,42000.00,42000.00,NULL,NULL),(19,19,12,NULL,1,58000.00,58000.00,NULL,NULL),(20,20,12,NULL,1,58000.00,58000.00,NULL,NULL),(21,21,12,NULL,1,58000.00,58000.00,NULL,NULL),(22,22,13,NULL,1,68000.00,68000.00,NULL,NULL),(23,23,14,NULL,1,122000.00,122000.00,NULL,NULL),(24,24,14,NULL,1,122000.00,122000.00,NULL,NULL),(25,25,16,NULL,1,79000.00,79000.00,NULL,NULL),(26,26,17,NULL,1,38000.00,38000.00,NULL,NULL),(27,27,17,NULL,1,38000.00,38000.00,NULL,NULL),(28,28,18,NULL,1,27000.00,27000.00,NULL,NULL),(29,29,18,NULL,1,27000.00,27000.00,NULL,NULL),(30,30,18,NULL,1,27000.00,27000.00,NULL,NULL),(31,31,19,NULL,1,300000.00,300000.00,NULL,NULL),(32,32,21,NULL,1,92000.00,92000.00,NULL,NULL),(33,33,21,NULL,1,92000.00,92000.00,NULL,NULL),(34,34,21,NULL,1,92000.00,92000.00,NULL,NULL),(35,35,22,NULL,1,128000.00,128000.00,NULL,NULL),(36,36,23,NULL,1,52000.00,52000.00,NULL,NULL),(37,37,23,NULL,1,52000.00,52000.00,NULL,NULL),(38,38,24,NULL,1,45000.00,45000.00,NULL,NULL),(39,39,24,NULL,1,45000.00,45000.00,NULL,NULL),(40,40,24,NULL,1,45000.00,45000.00,NULL,NULL),(41,41,1,NULL,2,65000.00,130000.00,NULL,NULL),(42,42,2,NULL,1,120000.00,120000.00,NULL,NULL),(43,43,3,NULL,3,45000.00,135000.00,NULL,NULL),(44,44,7,NULL,1,88000.00,88000.00,NULL,NULL),(45,45,6,2,1,275000.00,275000.00,NULL,NULL),(46,46,13,NULL,1,68000.00,68000.00,NULL,NULL),(47,47,1,NULL,1,65000.00,65000.00,NULL,NULL),(48,48,4,NULL,2,35000.00,70000.00,NULL,NULL),(49,49,8,NULL,2,25000.00,50000.00,NULL,NULL),(50,50,10,3,1,125000.00,125000.00,NULL,NULL),(51,51,10,3,1,125000.00,125000.00,NULL,NULL),(52,52,10,3,1,125000.00,125000.00,NULL,NULL),(53,53,23,6,2,52000.00,104000.00,NULL,NULL),(54,54,23,6,1,52000.00,52000.00,NULL,NULL),(55,55,5,1,2,65000.00,130000.00,NULL,NULL),(56,57,19,5,1,300000.00,300000.00,NULL,NULL),(57,60,25,9,1,89000.00,89000.00,NULL,NULL),(58,61,25,9,1,89000.00,89000.00,NULL,NULL),(59,62,26,10,1,45000.00,45000.00,2,'Raiden'),(60,63,26,10,1,45000.00,45000.00,1,'Furina'),(61,64,17,NULL,1,38000.00,38000.00,NULL,NULL);
/*!40000 ALTER TABLE `order_item` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_return`
--

DROP TABLE IF EXISTS `order_return`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_return` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `customer_order_id` bigint(20) unsigned NOT NULL,
  `buyer_id` bigint(20) unsigned NOT NULL,
  `reason` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `return_status` enum('submitted','processing','approved','rejected','completed') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'submitted',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL,
  `return_address` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `return_courier` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `return_tracking` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `return_sent_at` datetime DEFAULT NULL,
  `artist_response` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_return_order` (`customer_order_id`),
  KEY `idx_return_buyer` (`buyer_id`),
  CONSTRAINT `fk_return_buyer` FOREIGN KEY (`buyer_id`) REFERENCES `user` (`id`) ON UPDATE CASCADE,
  CONSTRAINT `fk_return_order` FOREIGN KEY (`customer_order_id`) REFERENCES `customer_order` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_return`
--

LOCK TABLES `order_return` WRITE;
/*!40000 ALTER TABLE `order_return` DISABLE KEYS */;
INSERT INTO `order_return` VALUES (1,49,7,'Satu photocard sudut kanannya terlipat saat sampai.','submitted','2026-12-06 22:19:57','2026-12-06 22:19:57',NULL,NULL,NULL,NULL,NULL);
/*!40000 ALTER TABLE `order_return` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ots_stock_log`
--

DROP TABLE IF EXISTS `ots_stock_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ots_stock_log` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `artist_profile_id` bigint(20) unsigned NOT NULL,
  `event_booth_id` bigint(20) unsigned DEFAULT NULL,
  `product_id` bigint(20) unsigned DEFAULT NULL,
  `event_name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `booth_name` varchar(40) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `product_name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `quantity` int(10) unsigned NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `product_variant_id` bigint(20) unsigned DEFAULT NULL,
  `variant_name` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_otslog_artist` (`artist_profile_id`,`created_at`),
  KEY `idx_otslog_booth` (`event_booth_id`),
  KEY `idx_otslog_product` (`product_id`),
  KEY `idx_ots_variant` (`product_variant_id`),
  CONSTRAINT `fk_ots_variant` FOREIGN KEY (`product_variant_id`) REFERENCES `product_variant` (`id`) ON UPDATE CASCADE,
  CONSTRAINT `fk_otslog_artist` FOREIGN KEY (`artist_profile_id`) REFERENCES `artist_profile` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_otslog_booth` FOREIGN KEY (`event_booth_id`) REFERENCES `event_booth` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_otslog_product` FOREIGN KEY (`product_id`) REFERENCES `product` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ots_stock_log`
--

LOCK TABLES `ots_stock_log` WRITE;
/*!40000 ALTER TABLE `ots_stock_log` DISABLE KEYS */;
INSERT INTO `ots_stock_log` VALUES (1,3,5,3,'Comifuro 20','C-21','Keychain Nahida',2,'2026-12-06 22:19:57',NULL,NULL),(2,3,5,9,'Comifuro 20','C-21','Art Print Nobara Kugisaki',1,'2026-12-06 22:19:57',NULL,NULL),(3,3,5,15,'Comifuro 20','C-21','Keychain Bachira Meguru',1,'2026-12-06 22:19:57',NULL,NULL),(4,2,8,20,'Indonesia Comic Con 2026','B-12','Art Print Raiden Shogun',12,'2026-12-08 07:28:02',NULL,NULL);
/*!40000 ALTER TABLE `ots_stock_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payment`
--

DROP TABLE IF EXISTS `payment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `customer_order_id` bigint(20) unsigned NOT NULL,
  `payment_type` enum('dp','settlement','full','refund') COLLATE utf8mb4_unicode_ci NOT NULL,
  `amount` decimal(14,2) NOT NULL,
  `payment_method` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `midtrans_order_id` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `midtrans_transaction_id` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `refund_method` enum('midtrans_api','manual_transfer') COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `payment_status` enum('pending','success','failed','expired','refunded') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `paid_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL,
  `snap_token` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `snap_token_expires_at` datetime DEFAULT NULL,
  `midtrans_settled_at` datetime DEFAULT NULL,
  `source_payment_id` bigint(20) unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_payment_midtrans_order` (`midtrans_order_id`),
  UNIQUE KEY `uq_payment_midtrans_trx` (`midtrans_transaction_id`),
  UNIQUE KEY `uq_refund_source_payment` (`source_payment_id`),
  KEY `idx_payment_order` (`customer_order_id`,`payment_type`),
  CONSTRAINT `fk_payment_order` FOREIGN KEY (`customer_order_id`) REFERENCES `customer_order` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_refund_source_payment` FOREIGN KEY (`source_payment_id`) REFERENCES `payment` (`id`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=74 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payment`
--

LOCK TABLES `payment` WRITE;
/*!40000 ALTER TABLE `payment` DISABLE KEYS */;
INSERT INTO `payment` VALUES (1,1,'full',83000.00,'QRIS (simulasi)','ORD-20261007-0001-FULL','SIM-IK06PES9V8',NULL,'success','2026-09-28 23:19:57','2026-09-28 23:19:57','2026-09-28 23:19:57',NULL,NULL,NULL,NULL),(2,2,'full',138000.00,'QRIS (simulasi)','ORD-20261008-0002-FULL','SIM-67NLKXOMKQ',NULL,'success','2026-09-29 23:19:57','2026-09-29 23:19:57','2026-09-29 23:19:57',NULL,NULL,NULL,NULL),(3,3,'full',138000.00,'QRIS (simulasi)','ORD-20261009-0003-FULL','SIM-QWOWRF8EC7',NULL,'success','2026-09-30 23:19:57','2026-09-30 23:19:57','2026-09-30 23:19:57',NULL,NULL,NULL,NULL),(4,4,'full',63000.00,'QRIS (simulasi)','ORD-20261010-0004-FULL','SIM-FOAK7VKOKT',NULL,'success','2026-10-01 23:19:57','2026-10-01 23:19:57','2026-10-01 23:19:57',NULL,NULL,NULL,NULL),(5,5,'full',63000.00,'QRIS (simulasi)','ORD-20261011-0005-FULL','SIM-ZI6VZWLUSV',NULL,'success','2026-10-02 23:19:57','2026-10-02 23:19:57','2026-10-02 23:19:57',NULL,NULL,NULL,NULL),(6,6,'full',63000.00,'QRIS (simulasi)','ORD-20261012-0006-FULL','SIM-BDDE1FS09F',NULL,'success','2026-10-03 23:19:57','2026-10-03 23:19:57','2026-10-03 23:19:57',NULL,NULL,NULL,NULL),(7,7,'full',53000.00,'QRIS (simulasi)','ORD-20261013-0007-FULL','SIM-ASFQWL4TCV',NULL,'success','2026-10-04 23:19:57','2026-10-04 23:19:57','2026-10-04 23:19:57',NULL,NULL,NULL,NULL),(8,8,'full',293000.00,'QRIS (simulasi)','ORD-20261014-0008-FULL','SIM-8HT3DGL0QS',NULL,'success','2026-10-05 23:19:57','2026-10-05 23:19:57','2026-10-05 23:19:57',NULL,NULL,NULL,NULL),(9,9,'full',293000.00,'QRIS (simulasi)','ORD-20261015-0009-FULL','SIM-D9PBUIVSZS',NULL,'success','2026-10-06 23:19:57','2026-10-06 23:19:57','2026-10-06 23:19:57',NULL,NULL,NULL,NULL),(10,10,'full',293000.00,'QRIS (simulasi)','ORD-20261016-0010-FULL','SIM-AHDIA2GKXO',NULL,'success','2026-10-07 23:19:57','2026-10-07 23:19:57','2026-10-07 23:19:57',NULL,NULL,NULL,NULL),(11,11,'full',106000.00,'QRIS (simulasi)','ORD-20261017-0011-FULL','SIM-ESRVKEEEI2',NULL,'success','2026-10-08 23:19:57','2026-10-08 23:19:57','2026-10-08 23:19:57',NULL,NULL,NULL,NULL),(12,12,'full',43000.00,'QRIS (simulasi)','ORD-20261018-0012-FULL','SIM-5BCNQ6CLKP',NULL,'success','2026-10-09 23:19:57','2026-10-09 23:19:57','2026-10-09 23:19:57',NULL,NULL,NULL,NULL),(13,13,'full',43000.00,'QRIS (simulasi)','ORD-20261019-0013-FULL','SIM-UJ36HRYCEJ',NULL,'success','2026-10-10 23:19:57','2026-10-10 23:19:57','2026-10-10 23:19:57',NULL,NULL,NULL,NULL),(14,14,'full',113000.00,'QRIS (simulasi)','ORD-20261020-0014-FULL','SIM-NRH7U2NHUT',NULL,'success','2026-10-11 23:19:57','2026-10-11 23:19:57','2026-10-11 23:19:57',NULL,NULL,NULL,NULL),(15,15,'full',113000.00,'QRIS (simulasi)','ORD-20261021-0015-FULL','SIM-ZRPGEC2TGB',NULL,'success','2026-10-12 23:19:57','2026-10-12 23:19:57','2026-10-12 23:19:57',NULL,NULL,NULL,NULL),(16,16,'full',113000.00,'QRIS (simulasi)','ORD-20261022-0016-FULL','SIM-36H6QIJYAG',NULL,'success','2026-10-13 23:19:57','2026-10-13 23:19:57','2026-10-13 23:19:57',NULL,NULL,NULL,NULL),(17,17,'full',60000.00,'QRIS (simulasi)','ORD-20261023-0017-FULL','SIM-ED1M7MYMNR',NULL,'success','2026-10-14 23:19:57','2026-10-14 23:19:57','2026-10-14 23:19:57',NULL,NULL,NULL,NULL),(18,18,'full',60000.00,'QRIS (simulasi)','ORD-20261024-0018-FULL','SIM-FO0VQ78VAX',NULL,'success','2026-10-15 23:19:57','2026-10-15 23:19:57','2026-10-15 23:19:57',NULL,NULL,NULL,NULL),(19,19,'full',76000.00,'QRIS (simulasi)','ORD-20261025-0019-FULL','SIM-ERCB5HAJQL',NULL,'success','2026-10-16 23:19:57','2026-10-16 23:19:57','2026-10-16 23:19:57',NULL,NULL,NULL,NULL),(20,20,'full',76000.00,'QRIS (simulasi)','ORD-20261026-0020-FULL','SIM-GC5JXQP5IA',NULL,'success','2026-10-17 23:19:57','2026-10-17 23:19:57','2026-10-17 23:19:57',NULL,NULL,NULL,NULL),(21,21,'full',76000.00,'QRIS (simulasi)','ORD-20261027-0021-FULL','SIM-G5SG2Q4SOE',NULL,'success','2026-10-18 23:19:57','2026-10-18 23:19:57','2026-10-18 23:19:57',NULL,NULL,NULL,NULL),(22,22,'full',86000.00,'QRIS (simulasi)','ORD-20261028-0022-FULL','SIM-YTFMT3AWYV',NULL,'success','2026-10-19 23:19:57','2026-10-19 23:19:57','2026-10-19 23:19:57',NULL,NULL,NULL,NULL),(23,23,'full',140000.00,'QRIS (simulasi)','ORD-20261029-0023-FULL','SIM-MKPEJXKVNQ',NULL,'success','2026-10-20 23:19:57','2026-10-20 23:19:57','2026-10-20 23:19:57',NULL,NULL,NULL,NULL),(24,24,'full',140000.00,'QRIS (simulasi)','ORD-20261030-0024-FULL','SIM-ZTLV7XBBVM',NULL,'success','2026-10-21 23:19:57','2026-10-21 23:19:57','2026-10-21 23:19:57',NULL,NULL,NULL,NULL),(25,25,'full',97000.00,'QRIS (simulasi)','ORD-20261031-0025-FULL','SIM-K6SFKLDSFE',NULL,'success','2026-10-22 23:19:57','2026-10-22 23:19:57','2026-10-22 23:19:57',NULL,NULL,NULL,NULL),(26,26,'full',56000.00,'QRIS (simulasi)','ORD-20261101-0026-FULL','SIM-BMO11T6KIR',NULL,'success','2026-10-23 23:19:57','2026-10-23 23:19:57','2026-10-23 23:19:57',NULL,NULL,NULL,NULL),(27,27,'full',56000.00,'QRIS (simulasi)','ORD-20261102-0027-FULL','SIM-IJDOEQROYB',NULL,'success','2026-10-24 23:19:57','2026-10-24 23:19:57','2026-10-24 23:19:57',NULL,NULL,NULL,NULL),(28,28,'full',45000.00,'QRIS (simulasi)','ORD-20261103-0028-FULL','SIM-VKKQFXUKUH',NULL,'success','2026-10-25 23:19:57','2026-10-25 23:19:57','2026-10-25 23:19:57',NULL,NULL,NULL,NULL),(29,29,'full',45000.00,'QRIS (simulasi)','ORD-20261104-0029-FULL','SIM-V9TOPMGTZR',NULL,'success','2026-10-26 23:19:57','2026-10-26 23:19:57','2026-10-26 23:19:57',NULL,NULL,NULL,NULL),(30,30,'full',45000.00,'QRIS (simulasi)','ORD-20261105-0030-FULL','SIM-RM1HAMBA3Z',NULL,'success','2026-10-27 23:19:57','2026-10-27 23:19:57','2026-10-27 23:19:57',NULL,NULL,NULL,NULL),(31,31,'full',318000.00,'QRIS (simulasi)','ORD-20261106-0031-FULL','SIM-CEGNRPHJZF',NULL,'success','2026-10-28 23:19:57','2026-10-28 23:19:57','2026-10-28 23:19:57',NULL,NULL,NULL,NULL),(32,32,'full',110000.00,'QRIS (simulasi)','ORD-20261107-0032-FULL','SIM-5TFEA2EAS2',NULL,'success','2026-10-29 23:19:57','2026-10-29 23:19:57','2026-10-29 23:19:57',NULL,NULL,NULL,NULL),(33,33,'full',110000.00,'QRIS (simulasi)','ORD-20261108-0033-FULL','SIM-VOUILSKCOA',NULL,'success','2026-10-30 23:19:57','2026-10-30 23:19:57','2026-10-30 23:19:57',NULL,NULL,NULL,NULL),(34,34,'full',110000.00,'QRIS (simulasi)','ORD-20261109-0034-FULL','SIM-NSCITGCEH8',NULL,'success','2026-10-31 23:19:57','2026-10-31 23:19:57','2026-10-31 23:19:57',NULL,NULL,NULL,NULL),(35,35,'full',146000.00,'QRIS (simulasi)','ORD-20261110-0035-FULL','SIM-ABS47YNDJY',NULL,'success','2026-11-01 23:19:57','2026-11-01 23:19:57','2026-11-01 23:19:57',NULL,NULL,NULL,NULL),(36,36,'full',70000.00,'QRIS (simulasi)','ORD-20261111-0036-FULL','SIM-MS079FOICW',NULL,'success','2026-11-02 23:19:57','2026-11-02 23:19:57','2026-11-02 23:19:57',NULL,NULL,NULL,NULL),(37,37,'full',70000.00,'QRIS (simulasi)','ORD-20261112-0037-FULL','SIM-9IARHNOH6F',NULL,'success','2026-11-03 23:19:57','2026-11-03 23:19:57','2026-11-03 23:19:57',NULL,NULL,NULL,NULL),(38,38,'full',63000.00,'QRIS (simulasi)','ORD-20261113-0038-FULL','SIM-AMJMCKLL8M',NULL,'success','2026-11-04 23:19:57','2026-11-04 23:19:57','2026-11-04 23:19:57',NULL,NULL,NULL,NULL),(39,39,'full',63000.00,'QRIS (simulasi)','ORD-20261114-0039-FULL','SIM-ZY74QCX15A',NULL,'success','2026-11-05 23:19:57','2026-11-05 23:19:57','2026-11-05 23:19:57',NULL,NULL,NULL,NULL),(40,40,'full',63000.00,'QRIS (simulasi)','ORD-20261115-0040-FULL','SIM-JMS7PHQSOH',NULL,'success','2026-11-06 23:19:57','2026-11-06 23:19:57','2026-11-06 23:19:57',NULL,NULL,NULL,NULL),(41,41,'full',142000.00,NULL,'ORD-20261206-0001-FULL',NULL,NULL,'expired',NULL,'2026-12-06 21:19:57','2026-12-08 06:39:33',NULL,NULL,NULL,NULL),(42,42,'full',131500.00,'QRIS (simulasi)','ORD-20261205-0001-FULL','SIM-Y7GJBVHZ4A',NULL,'success','2026-12-05 22:19:57','2026-12-05 22:19:57','2026-12-05 22:19:57',NULL,NULL,NULL,NULL),(43,43,'full',148000.00,'QRIS (simulasi)','ORD-20261202-0001-FULL','SIM-Q4QULOQH4U',NULL,'success','2026-12-02 22:19:57','2026-12-02 22:19:57','2026-12-02 22:19:57',NULL,NULL,NULL,NULL),(44,44,'full',100000.00,'QRIS (simulasi)','ORD-20261130-0001-FULL','SIM-TORZKBRKK1',NULL,'success','2026-11-30 22:19:57','2026-11-30 22:19:57','2026-11-30 22:19:57',NULL,NULL,NULL,NULL),(45,45,'dp',123000.00,'QRIS (simulasi)','ORD-20261204-0001-DP','SIM-WOF1QKFP5R',NULL,'success','2026-12-04 22:19:57','2026-12-04 22:19:57','2026-12-04 22:19:57',NULL,NULL,NULL,NULL),(46,46,'full',68000.00,'QRIS (simulasi)','ORD-20261203-0001-FULL','SIM-UDLP5UIX1P',NULL,'success','2026-12-03 22:19:57','2026-12-03 22:19:57','2026-12-03 22:19:57',NULL,NULL,NULL,NULL),(47,47,'full',65000.00,'QRIS (simulasi)','ORD-20261203-0002-FULL','SIM-SXYI9GKQAT',NULL,'success','2026-12-03 22:19:57','2026-12-03 22:19:57','2026-12-03 22:19:57',NULL,NULL,NULL,NULL),(48,48,'full',80000.00,'QRIS (simulasi)','ORD-20261205-0002-FULL','SIM-RDM7HE09HX',NULL,'success','2026-12-05 22:19:57','2026-12-05 22:19:57','2026-12-05 22:19:57',NULL,NULL,NULL,NULL),(49,49,'full',64000.00,'QRIS (simulasi)','ORD-20261201-0001-FULL','SIM-RN964GNA6O',NULL,'success','2026-12-01 22:19:57','2026-12-01 22:19:57','2026-12-01 22:19:57',NULL,NULL,NULL,NULL),(50,50,'dp',62000.00,'QRIS (simulasi)','ORD-20261111-0037-DP','SIM-JPLCEOCEXR',NULL,'success','2026-11-11 22:19:57','2026-11-11 22:19:57','2026-11-11 22:19:57',NULL,NULL,NULL,NULL),(51,51,'dp',60000.00,'QRIS (simulasi)','ORD-20261112-0038-DP','SIM-85UJVOIXTU',NULL,'success','2026-11-12 22:19:57','2026-11-12 22:19:57','2026-11-12 22:19:57',NULL,NULL,NULL,NULL),(52,52,'full',139000.00,'QRIS (simulasi)','ORD-20261113-0039-FULL','SIM-SFZXLFKVWP',NULL,'success','2026-11-13 22:19:57','2026-11-13 22:19:57','2026-11-13 22:19:57',NULL,NULL,NULL,NULL),(53,50,'settlement',75000.00,NULL,'ORD-20261111-0037-LUNAS',NULL,NULL,'expired',NULL,'2026-12-04 22:19:57','2026-12-08 06:39:41',NULL,NULL,NULL,NULL),(54,51,'settlement',75000.00,'QRIS (simulasi)','ORD-20261112-0038-LUNAS','SIM-A2AUZKPP3I',NULL,'success','2026-12-05 22:19:57','2026-12-04 22:19:57','2026-12-05 22:19:57',NULL,NULL,NULL,NULL),(55,53,'full',119000.00,'QRIS (simulasi)','ORD-20261121-0001-FULL','SIM-T35ZSTOG11',NULL,'success','2026-11-21 22:19:57','2026-11-21 22:19:57','2026-11-21 22:19:57',NULL,NULL,NULL,NULL),(56,54,'full',89500.00,'QRIS (simulasi)','ORD-20261122-0001-FULL','SIM-4R6SKJ9VRI',NULL,'refunded','2026-11-22 22:19:57','2026-11-22 22:19:57','2026-12-08 08:23:41',NULL,NULL,NULL,NULL),(57,53,'refund',119000.00,'QRIS (simulasi)',NULL,NULL,'manual_transfer','pending',NULL,'2026-11-26 22:19:57','2026-11-26 22:19:57',NULL,NULL,NULL,55),(58,54,'refund',89500.00,'QRIS (simulasi)',NULL,NULL,'manual_transfer','success','2026-12-08 08:23:41','2026-11-26 22:19:57','2026-12-08 08:23:41',NULL,NULL,NULL,56),(59,55,'full',139000.00,'QRIS (simulasi)','ORD-20261203-0003-FULL','SIM-G8HPALDN4G',NULL,'success','2026-12-03 22:19:57','2026-12-03 22:19:57','2026-12-03 22:19:57',NULL,NULL,NULL,NULL),(60,56,'full',240000.00,'BCA Virtual Account (simulasi)','ORD-20261129-0001-FULL','SIM-NCWHCGXM0V',NULL,'success','2026-11-29 23:19:57','2026-11-29 22:19:57','2026-11-29 23:19:57',NULL,NULL,NULL,NULL),(61,57,'dp',134000.00,'QRIS','ORD-20261208-0001-DP','3f314d37-b1b3-4907-848b-af67c257dc03',NULL,'success','2026-12-08 06:51:14','2026-12-08 06:50:39','2026-12-08 06:51:20','eyJpdiI6IkF5UUZ5VjdpVkRQeDJpdEFvWitET2c9PSIsInZhbHVlIjoiVEFSTTMzZU9HaC82N2ZHR29kWnRXZGs4WUR0S3ZWMXNzU0lSVEZGcW11VEM0eS9JMFhaYUV3S2NRNUtSZ2ZobiIsIm1hYyI6IjI2NTcyNzM0M2NkZTU2OGY2MDMyYTE5Y2EwZDZmNGY5MzEyZWM0MDY1MTg1NzZlMjRmOGI3NzlmZGYwNmY4MWQiLCJ0YWciOiIifQ==','2026-12-09 06:50:39','2026-12-08 06:51:14',NULL),(62,57,'refund',134000.00,'QRIS',NULL,NULL,'manual_transfer','pending',NULL,'2026-12-08 06:54:29','2026-12-08 06:54:29',NULL,NULL,NULL,61),(63,58,'full',114000.00,'QRIS','ORD-20261208-0002-FULL','5c2b1a5d-c83d-4ec5-a3e0-db5e50a9d4a0',NULL,'success','2026-12-08 07:01:49','2026-12-08 07:01:36','2026-12-08 07:01:55','eyJpdiI6IkhTU2x3cEdqZmtNa2tZbE16cm8wa3c9PSIsInZhbHVlIjoiQTVpM3JvS1lISEQxenNxZ2ZZc0M2Tis2dHY3ejZlbGJHS01qMkVHbzMzcHQxdTVVUEVua2hiQ1FXd0U0NFV4YyIsIm1hYyI6IjY1Y2U4ZDJmMGRkM2VkNWZkMzdiYzBiNzlmYTJlNmNhZmZhYTZkYWNlNzU3YzVlYjUyNmVjZmI1YjhiODI4NGYiLCJ0YWciOiIifQ==','2026-12-09 07:01:36','2026-12-08 07:01:49',NULL),(64,59,'dp',174000.00,'VA BCA','ORD-20261208-0003-DP','84f6fea8-9630-4f33-8d8b-9f44ca56dc3c',NULL,'success','2026-12-02 07:05:10','2026-12-08 07:04:53','2026-12-08 07:05:17','eyJpdiI6Ii9wRFBzRmNDeGhtQ04zMzJ4ZzJLMGc9PSIsInZhbHVlIjoiTnplOUZrWEhadWRYb1RwWlZURDd0TFBRblAwU0lIYWlQQkd0M2YydG5UeWlZOEdXUEdVaW9kOHlFMVowRTMvSyIsIm1hYyI6IjQ3MTA2NjYxYzFkNTI2MTI0MjA0NjcxZDBkZDViNDk2YmU5MjcwNmQ5Mjk1YjY5MjkxOWY3MWFlZTlkNzE5NDYiLCJ0YWciOiIifQ==','2026-12-09 07:04:53','2026-12-08 07:05:10',NULL),(65,59,'settlement',120000.00,'VA BCA','ORD-20261208-0003-LUNAS','c3e30f58-67d1-40fe-8542-d34f78060edb',NULL,'success','2026-12-02 07:06:29','2026-12-08 07:06:05','2026-12-08 07:06:34','eyJpdiI6ImhGUGhPT0Q2ZVFud2ZqQVdVR2o2Snc9PSIsInZhbHVlIjoiYW9oVnBuNXdjdUErN21McWkwY1ZERnUwVFU3TkMzYkpLTEF5NXpUSUZ1ODlFckcxOVM5a2p1S0Nod3BBK3BEZiIsIm1hYyI6IjQyZGEzNmIwNDRiNzg3NzEzMzc5MWZjZGIyZThkMTAyZDA4MTdlZWI4NzBlNTg5ZDYwY2RlMDZlYzAxZWQzN2IiLCJ0YWciOiIifQ==','2026-12-09 07:06:05','2026-12-08 07:06:29',NULL),(66,60,'full',99000.00,NULL,'ORD-20261208-0004-FULL',NULL,NULL,'expired',NULL,'2026-12-06 07:09:23','2026-12-08 07:11:28','eyJpdiI6IndMZjFka3IwNW9JVWs5NTk2c1pHdEE9PSIsInZhbHVlIjoiWlJRMnZ2UDBFZ0M3Y1RZU0U1Q3ZwaVhvZ0wwN3diUUhhTU5nTDIrQWc1V3A3M0NpZlZRWVpDS0NqZ0RvQjNzMyIsIm1hYyI6IjZiMDk3MmQ3MmNiYTY4ZGEyNWQ2MmQwZWI1NzI3ODZlNWMxY2EwYWMxOGIxYjRlYmNlYjA1ODdkYWJjZjk1NTkiLCJ0YWciOiIifQ==','2026-12-09 07:09:23',NULL,NULL),(67,61,'full',99000.00,'VA BCA','ORD-20261208-0005-FULL','daf4bfaf-4807-4aef-b923-8229605a3a33',NULL,'success','2026-12-08 07:14:30','2026-12-08 07:14:16','2026-12-08 07:14:37','eyJpdiI6Im5FMXhOTVhUbjh2R2VLOTRnMlBNZGc9PSIsInZhbHVlIjoiZHhzZXRydVE1UUI4d3lRWjdsTE9Xd24vaHMrL1huRklMLzhQZm90MkU5RzlxQ2RyT3pYQ2h2dFdzWWxYVnlCeiIsIm1hYyI6IjRhODZkY2UzZWMyMTE4YTkzOTRkZTRjN2M4NmJmODcxMjJlNDJhMzhjOTZiZmY0MzA0YTIwZmI4YWNmMDMyNTgiLCJ0YWciOiIifQ==','2026-12-09 07:14:16','2026-12-08 07:14:30',NULL),(68,61,'refund',99000.00,'VA BCA',NULL,NULL,'manual_transfer','pending',NULL,'2026-12-08 07:15:08','2026-12-08 07:15:08',NULL,NULL,NULL,67),(69,62,'full',55000.00,'VA BCA','ORD-20261208-0006-FULL','02fd0232-d81a-4908-8bf5-2d9513ce9206',NULL,'success','2026-12-08 07:16:43','2026-12-08 07:16:32','2026-12-08 07:16:49','eyJpdiI6IlRURWlhZFNiSzhpeEpKK0RlUVRhNVE9PSIsInZhbHVlIjoiZDRObTVFRWdLQURRV3dpcXczZVh5T1lZRGpVTzcwS3RKdGpmdUEwYlVab3NxaUNTTmZLVHh5QnJ0NkZyTFJpZSIsIm1hYyI6IjVkZWY2ZTRiYzdlYjMxYzQ1MjNmODc3YWViNTg5ODJiNTBiMWJkN2UzMGQ4YmUxNWExNTVhOGY2Mzg1NGE5MTkiLCJ0YWciOiIifQ==','2026-12-09 07:16:32','2026-12-08 07:16:43',NULL),(70,63,'dp',30000.00,'VA BCA','ORD-20261208-0007-DP','e1ccce76-7109-479f-a555-8d22503aa0fe',NULL,'success','2026-12-08 07:17:51','2026-12-08 07:17:36','2026-12-08 07:18:00','eyJpdiI6Ijhpa1pFanlpYU5FQVpuVVIxTEJhMXc9PSIsInZhbHVlIjoiaHZoSm93T1N3bW1HdDJ0WkVrUmxCSVlnWDZRZlJ0ekVNa3RtYTlhcERRYmcxUU1CQ1RuNytISnBtZXdhTXViUyIsIm1hYyI6IjVlNDgxZTQyMTVmMjE5MDI2NGYyZTcwNDZmNzUwNmRhYThlZTJhMjZjMDY3MmQ2OTI3M2IzYTBiYzc5MGU0MTciLCJ0YWciOiIifQ==','2026-12-09 07:17:36','2026-12-08 07:17:51',NULL),(71,63,'settlement',25000.00,NULL,'ORD-20261208-0007-LUNAS',NULL,NULL,'expired',NULL,'2026-12-08 07:18:46','2026-12-08 07:23:19',NULL,NULL,NULL,NULL),(72,62,'refund',55000.00,'VA BCA',NULL,NULL,'manual_transfer','pending',NULL,'2026-12-08 07:19:39','2026-12-08 07:19:39',NULL,NULL,NULL,69),(73,64,'full',38000.00,'VA BCA','ORD-20261208-0008-FULL','413339f0-4404-4b5d-a171-38175633fa6b',NULL,'success','2026-12-08 07:26:21','2026-12-08 07:26:09','2026-12-08 07:26:27','eyJpdiI6IitiY1hkZGphU0NlUTFGeXJJK0hBcUE9PSIsInZhbHVlIjoibmNWUVpIMis5OUVFeEluS1cySTZnZ3V6SkVkV3NYaXVHY1hGY0xFMng1NnlBOTA4dVJiVHJveDRFNSsxOFZ0aCIsIm1hYyI6IjkzYzAzZDFkNmE4ODg3NzI0ZjAzMmEyYmRmZDQzMWE3MDdiY2M3NjBhZTdmNjYwNzhhNDgwZGZjMTQ0YTZlMjkiLCJ0YWciOiIifQ==','2026-12-09 07:26:09','2026-12-08 07:26:21',NULL);
/*!40000 ALTER TABLE `payment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `platform_setting`
--

DROP TABLE IF EXISTS `platform_setting`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `platform_setting` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `fee_percentage` decimal(5,2) NOT NULL,
  `fee_minimum` decimal(12,2) NOT NULL DEFAULT 0.00,
  `penalty_voluntary` decimal(3,2) NOT NULL DEFAULT 0.20,
  `penalty_settlement_timeout` decimal(3,2) NOT NULL DEFAULT 0.20,
  `penalty_shipping_timeout` decimal(3,2) NOT NULL DEFAULT 0.30,
  `effective_from` datetime NOT NULL,
  `changed_by_id` bigint(20) unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_setting_effective` (`effective_from`),
  KEY `idx_setting_changed_by` (`changed_by_id`),
  CONSTRAINT `fk_setting_changed_by` FOREIGN KEY (`changed_by_id`) REFERENCES `user` (`id`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `platform_setting`
--

LOCK TABLES `platform_setting` WRITE;
/*!40000 ALTER TABLE `platform_setting` DISABLE KEYS */;
INSERT INTO `platform_setting` VALUES (1,5.00,1000.00,0.20,0.20,0.30,'2024-12-06 22:19:56',1);
/*!40000 ALTER TABLE `platform_setting` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `po_batch`
--

DROP TABLE IF EXISTS `po_batch`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `po_batch` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `product_id` bigint(20) unsigned NOT NULL,
  `price_po` decimal(12,2) NOT NULL,
  `payment_scheme` enum('dp','full') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'full',
  `dp_amount` decimal(12,2) DEFAULT NULL,
  `min_order` int(10) unsigned DEFAULT NULL,
  `max_slot` int(10) unsigned DEFAULT NULL,
  `opens_at` datetime NOT NULL,
  `closes_at` datetime NOT NULL,
  `estimated_month` date DEFAULT NULL,
  `batch_status` enum('open','closed','in_production','completed','cancelled') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'open',
  `completed_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL,
  `vote_po_announced_at` datetime DEFAULT NULL,
  `estimate_change_reason` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `estimate_reminded_for` date DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_batch_product` (`product_id`,`batch_status`),
  CONSTRAINT `fk_batch_product` FOREIGN KEY (`product_id`) REFERENCES `product` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `po_batch`
--

LOCK TABLES `po_batch` WRITE;
/*!40000 ALTER TABLE `po_batch` DISABLE KEYS */;
INSERT INTO `po_batch` VALUES (1,5,65000.00,'full',NULL,15,100,'2026-11-29 22:19:56','2026-12-24 22:19:56','2027-03-01','open',NULL,'2026-07-03 22:19:56','2026-12-06 22:19:56',NULL,NULL,NULL),(2,6,275000.00,'dp',110000.00,15,100,'2026-11-29 22:19:56','2026-12-25 22:19:56','2027-03-01','open',NULL,'2026-07-09 22:19:56','2026-12-06 22:19:56',NULL,NULL,NULL),(3,10,125000.00,'dp',50000.00,3,100,'2026-11-06 22:19:57','2026-11-16 22:19:57','2027-03-01','completed','2026-12-04 22:19:57','2026-11-06 22:19:57','2026-12-04 22:19:57',NULL,NULL,NULL),(4,14,122000.00,'full',NULL,15,100,'2026-11-29 22:19:56','2027-01-02 22:19:56','2027-03-01','open',NULL,'2026-08-26 22:19:56','2026-12-06 22:19:56',NULL,NULL,NULL),(5,19,310000.00,'dp',120000.00,15,100,'2026-11-29 22:19:56','2026-12-07 16:59:59','2027-03-01','cancelled',NULL,'2026-09-25 22:19:56','2026-12-08 06:54:29',NULL,NULL,NULL),(6,23,52000.00,'full',NULL,10,100,'2026-11-16 22:19:57','2026-11-26 22:19:57','2027-03-01','cancelled',NULL,'2026-11-16 22:19:57','2026-11-26 22:19:57',NULL,NULL,NULL),(7,10,125000.00,'dp',50000.00,10,60,'2026-12-05 22:19:57','2026-12-26 22:19:57','2027-03-01','open',NULL,'2026-12-06 22:19:57','2026-12-06 22:19:57',NULL,NULL,NULL),(8,23,52000.00,'full',NULL,5,50,'2026-12-04 22:19:57','2026-12-31 22:19:57','2027-02-01','open',NULL,'2026-12-06 22:19:57','2026-12-06 22:19:57',NULL,NULL,NULL),(9,25,89000.00,'full',NULL,10,80,'2026-11-29 22:19:57','2026-12-08 07:15:08','2027-02-01','cancelled',NULL,'2026-11-29 22:19:57','2026-12-08 07:15:08','2026-12-06 22:19:57',NULL,NULL),(10,26,45000.00,'dp',20000.00,NULL,NULL,'2026-12-08 07:16:07','2026-12-08 07:18:19','2027-02-01','closed',NULL,'2026-12-08 07:16:07','2026-12-08 07:18:19',NULL,NULL,NULL);
/*!40000 ALTER TABLE `po_batch` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product`
--

DROP TABLE IF EXISTS `product`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `artist_profile_id` bigint(20) unsigned NOT NULL,
  `fandom_character_id` bigint(20) unsigned NOT NULL,
  `merchandise_type_id` bigint(20) unsigned NOT NULL,
  `design_option_id` bigint(20) unsigned DEFAULT NULL,
  `product_name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `price` decimal(12,2) NOT NULL,
  `size` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `stock` int(10) unsigned NOT NULL DEFAULT 0,
  `availability_type` enum('ready_stock','pre_order') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'ready_stock',
  `allow_event_pickup` tinyint(1) NOT NULL DEFAULT 0,
  `product_status` enum('active','inactive','deleted') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'active',
  `rating` decimal(3,2) NOT NULL DEFAULT 0.00,
  `rating_count` int(10) unsigned NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_product_artist` (`artist_profile_id`),
  KEY `idx_product_character` (`fandom_character_id`),
  KEY `idx_product_type` (`merchandise_type_id`),
  KEY `idx_product_option_design` (`design_option_id`),
  KEY `idx_product_filter` (`availability_type`,`product_status`,`price`),
  CONSTRAINT `fk_product_artist` FOREIGN KEY (`artist_profile_id`) REFERENCES `artist_profile` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_product_character` FOREIGN KEY (`fandom_character_id`) REFERENCES `fandom_character` (`id`) ON UPDATE CASCADE,
  CONSTRAINT `fk_product_option_design` FOREIGN KEY (`design_option_id`) REFERENCES `design_option` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_product_type` FOREIGN KEY (`merchandise_type_id`) REFERENCES `merchandise_type` (`id`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product`
--

LOCK TABLES `product` WRITE;
/*!40000 ALTER TABLE `product` DISABLE KEYS */;
INSERT INTO `product` VALUES (1,1,1,5,NULL,'Acrylic Charm Furina','Acrylic Charm ilustrasi original Furina, digambar ulang khusus untuk rilisan ini.\n\nBahan akrilik 3 mm dengan cetak dua sisi (double print) dan finishing epoxy, dilengkapi rantai stainless.\n\nStok siap kirim — pesanan diproses maksimal 2 hari kerja setelah pembayaran terkonfirmasi.',65000.00,'6 cm',23,'ready_stock',1,'active',5.00,1,'2026-06-09 22:19:56','2026-12-08 06:39:34'),(2,2,2,2,NULL,'Standee Raiden Shogun','Standee ilustrasi original Raiden Shogun, digambar ulang khusus untuk rilisan ini.\n\nAkrilik 4 mm dengan dudukan terpisah, cetak UV tajam sampai bagian detail rambut.\n\nStok siap kirim — pesanan diproses maksimal 2 hari kerja setelah pembayaran terkonfirmasi.',120000.00,'15 cm',11,'ready_stock',0,'active',4.50,2,'2026-06-15 22:19:56','2026-12-06 22:19:57'),(3,3,3,1,NULL,'Keychain Nahida','Keychain ilustrasi original Nahida, digambar ulang khusus untuk rilisan ini.\n\nBahan akrilik 3 mm dengan cetak dua sisi (double print) dan finishing epoxy, dilengkapi rantai stainless.\n\nStok siap kirim — pesanan diproses maksimal 2 hari kerja setelah pembayaran terkonfirmasi.',45000.00,'5 cm',35,'ready_stock',1,'active',4.67,3,'2026-06-21 22:19:56','2026-12-06 22:19:57'),(4,1,4,4,NULL,'Sticker Set Xiao','Sticker Set ilustrasi original Xiao, digambar ulang khusus untuk rilisan ini.\n\nBahan vinyl waterproof, potongan die-cut, aman ditempel di laptop dan tumbler.\n\nStok siap kirim — pesanan diproses maksimal 2 hari kerja setelah pembayaran terkonfirmasi.',35000.00,'A6 · 8 pcs',58,'ready_stock',0,'active',5.00,1,'2026-06-27 22:19:56','2026-12-06 22:19:57'),(5,2,5,3,NULL,'Poster Kafka','Poster ilustrasi original Kafka, digambar ulang khusus untuk rilisan ini.\n\nDicetak di art paper 260 gsm dengan laminasi doff, dikirim dalam tabung agar tidak terlipat.\n\nRilisan ini dibuka sebagai pre-order: produksi baru dimulai setelah periode PO ditutup dan jumlah minimum terpenuhi.',75000.00,'A3',0,'pre_order',1,'active',0.00,0,'2026-07-03 22:19:56','2026-12-06 22:19:57'),(6,3,6,9,NULL,'Plushie Firefly','Plushie ilustrasi original Firefly, digambar ulang khusus untuk rilisan ini.\n\nBahan minky lembut dengan bordir wajah, tinggi sesuai ukuran yang tertera.\n\nRilisan ini dibuka sebagai pre-order: produksi baru dimulai setelah periode PO ditutup dan jumlah minimum terpenuhi.',285000.00,'20 cm',0,'pre_order',0,'active',4.00,3,'2026-07-09 22:19:56','2026-12-06 22:19:57'),(7,1,7,6,NULL,'Enamel Pin Robin','Enamel Pin ilustrasi original Robin, digambar ulang khusus untuk rilisan ini.\n\nHard enamel dengan plating gold, dua kupu pengait di belakang supaya tidak miring.\n\nStok siap kirim — pesanan diproses maksimal 2 hari kerja setelah pembayaran terkonfirmasi.',88000.00,'4 cm',17,'ready_stock',1,'active',5.00,1,'2026-07-15 22:19:56','2026-12-06 22:19:57'),(8,2,8,8,NULL,'Photocard Gojo Satoru','Photocard ilustrasi original Gojo Satoru, digambar ulang khusus untuk rilisan ini.\n\nKertas laminasi glossy, sudah termasuk sleeve pelindung.\n\nStok siap kirim — pesanan diproses maksimal 2 hari kerja setelah pembayaran terkonfirmasi.',25000.00,'5,4 × 8,6 cm',78,'ready_stock',0,'active',4.50,2,'2026-07-21 22:19:56','2026-12-06 22:19:57'),(9,3,9,10,NULL,'Art Print Nobara Kugisaki','Art Print ilustrasi original Nobara Kugisaki, digambar ulang khusus untuk rilisan ini.\n\nDicetak di art paper 260 gsm dengan laminasi doff, dikirim dalam tabung agar tidak terlipat.\n\nStok siap kirim — pesanan diproses maksimal 2 hari kerja setelah pembayaran terkonfirmasi.',95000.00,'A4',14,'ready_stock',1,'active',4.67,3,'2026-07-27 22:19:56','2026-12-06 22:19:57'),(10,1,10,7,NULL,'Tote Bag Megumi Fushiguro','Tote Bag ilustrasi original Megumi Fushiguro, digambar ulang khusus untuk rilisan ini.\n\nKanvas 12 oz dengan sablon plastisol, tali jahit ganda agar kuat dipakai harian.\n\nRilisan ini dibuka sebagai pre-order: produksi baru dimulai setelah periode PO ditutup dan jumlah minimum terpenuhi.',135000.00,'38 × 40 cm',0,'pre_order',0,'active',0.00,0,'2026-08-02 22:19:56','2026-12-06 22:19:57'),(11,2,11,11,NULL,'Washi Tape Kaito','Washi Tape ilustrasi original Kaito, digambar ulang khusus untuk rilisan ini.\n\nPola berulang (seamless) dengan tinta yang tidak tembus saat ditempel di jurnal.\n\nStok siap kirim — pesanan diproses maksimal 2 hari kerja setelah pembayaran terkonfirmasi.',42000.00,'15 mm × 5 m',35,'ready_stock',1,'active',4.50,2,'2026-08-08 22:19:56','2026-12-06 22:19:57'),(12,3,12,12,NULL,'Badge Set Miku Hatsune','Badge Set ilustrasi original Miku Hatsune, digambar ulang khusus untuk rilisan ini.\n\nDikemas rapi dengan bubble wrap dan kardus tambahan sebelum dikirim.\n\nStok siap kirim — pesanan diproses maksimal 2 hari kerja setelah pembayaran terkonfirmasi.',58000.00,'44 mm · 3 pcs',0,'ready_stock',0,'active',4.00,3,'2026-08-14 22:19:56','2026-12-06 22:19:57'),(13,1,13,5,NULL,'Acrylic Charm Kanade Yoisaki','Acrylic Charm ilustrasi original Kanade Yoisaki, digambar ulang khusus untuk rilisan ini.\n\nBahan akrilik 3 mm dengan cetak dua sisi (double print) dan finishing epoxy, dilengkapi rantai stainless.\n\nStok siap kirim — pesanan diproses maksimal 2 hari kerja setelah pembayaran terkonfirmasi.',68000.00,'6 cm',21,'ready_stock',1,'active',5.00,1,'2026-08-20 22:19:56','2026-12-06 22:19:57'),(14,2,14,2,NULL,'Standee Isagi Yoichi','Standee ilustrasi original Isagi Yoichi, digambar ulang khusus untuk rilisan ini.\n\nAkrilik 4 mm dengan dudukan terpisah, cetak UV tajam sampai bagian detail rambut.\n\nRilisan ini dibuka sebagai pre-order: produksi baru dimulai setelah periode PO ditutup dan jumlah minimum terpenuhi.',132000.00,'18 cm',0,'pre_order',0,'active',4.50,2,'2026-08-26 22:19:56','2026-12-06 22:19:57'),(15,3,15,1,NULL,'Keychain Bachira Meguru','Keychain ilustrasi original Bachira Meguru, digambar ulang khusus untuk rilisan ini.\n\nBahan akrilik 3 mm dengan cetak dua sisi (double print) dan finishing epoxy, dilengkapi rantai stainless.\n\nStok siap kirim — pesanan diproses maksimal 2 hari kerja setelah pembayaran terkonfirmasi.',48000.00,'5 cm',29,'ready_stock',1,'active',0.00,0,'2026-09-01 22:19:56','2026-12-06 22:19:57'),(16,1,16,3,NULL,'Poster Fiona Gilman','Poster ilustrasi original Fiona Gilman, digambar ulang khusus untuk rilisan ini.\n\nDicetak di art paper 260 gsm dengan laminasi doff, dikirim dalam tabung agar tidak terlipat.\n\nStok siap kirim — pesanan diproses maksimal 2 hari kerja setelah pembayaran terkonfirmasi.',79000.00,'A3',9,'ready_stock',0,'active',5.00,1,'2026-09-07 22:19:56','2026-12-06 22:19:57'),(17,2,17,4,NULL,'Sticker Set Vera Nair','Sticker Set ilustrasi original Vera Nair, digambar ulang khusus untuk rilisan ini.\n\nBahan vinyl waterproof, potongan die-cut, aman ditempel di laptop dan tumbler.\n\nStok siap kirim — pesanan diproses maksimal 2 hari kerja setelah pembayaran terkonfirmasi.',38000.00,'A6 · 10 pcs',44,'ready_stock',1,'active',4.50,2,'2026-09-13 22:19:56','2026-12-08 07:26:09'),(18,3,1,8,NULL,'Photocard Furina','Photocard ilustrasi original Furina, digambar ulang khusus untuk rilisan ini.\n\nKertas laminasi glossy, sudah termasuk sleeve pelindung.\n\nStok siap kirim — pesanan diproses maksimal 2 hari kerja setelah pembayaran terkonfirmasi.',27000.00,'5,4 × 8,6 cm',70,'ready_stock',0,'active',4.67,3,'2026-09-19 22:19:56','2026-12-06 22:19:57'),(19,1,1,9,NULL,'Plushie Furina','Plushie ilustrasi original Furina, digambar ulang khusus untuk rilisan ini.\n\nBahan minky lembut dengan bordir wajah, tinggi sesuai ukuran yang tertera.\n\nRilisan ini dibuka sebagai pre-order: produksi baru dimulai setelah periode PO ditutup dan jumlah minimum terpenuhi.',310000.00,'25 cm',0,'pre_order',1,'active',5.00,1,'2026-09-25 22:19:56','2026-12-06 22:19:57'),(20,2,2,10,NULL,'Art Print Raiden Shogun','Art Print ilustrasi original Raiden Shogun, digambar ulang khusus untuk rilisan ini.\n\nDicetak di art paper 260 gsm dengan laminasi doff, dikirim dalam tabung agar tidak terlipat.\n\nStok siap kirim — pesanan diproses maksimal 2 hari kerja setelah pembayaran terkonfirmasi.',99000.00,'A4',2,'ready_stock',1,'active',0.00,0,'2026-10-01 22:19:56','2026-12-08 07:28:02'),(21,3,3,6,NULL,'Enamel Pin Nahida','Enamel Pin ilustrasi original Nahida, digambar ulang khusus untuk rilisan ini.\n\nHard enamel dengan plating gold, dua kupu pengait di belakang supaya tidak miring.\n\nStok siap kirim — pesanan diproses maksimal 2 hari kerja setelah pembayaran terkonfirmasi.',92000.00,'4,5 cm',20,'ready_stock',1,'active',4.00,3,'2026-10-07 22:19:57','2026-12-06 22:19:57'),(22,1,4,7,NULL,'Tote Bag Xiao','Tote Bag ilustrasi original Xiao, digambar ulang khusus untuk rilisan ini.\n\nKanvas 12 oz dengan sablon plastisol, tali jahit ganda agar kuat dipakai harian.\n\nStok siap kirim — pesanan diproses maksimal 2 hari kerja setelah pembayaran terkonfirmasi.',128000.00,'38 × 40 cm',8,'ready_stock',0,'active',5.00,1,'2026-10-13 22:19:57','2026-12-06 22:19:57'),(23,2,5,12,NULL,'Badge Set Kafka','Badge Set ilustrasi original Kafka, digambar ulang khusus untuk rilisan ini.\n\nDikemas rapi dengan bubble wrap dan kardus tambahan sebelum dikirim.\n\nRilisan ini dibuka sebagai pre-order: produksi baru dimulai setelah periode PO ditutup dan jumlah minimum terpenuhi.',62000.00,'44 mm · 4 pcs',0,'pre_order',1,'active',4.50,2,'2026-10-19 22:19:57','2026-12-06 22:19:57'),(24,3,6,11,NULL,'Washi Tape Firefly','Washi Tape ilustrasi original Firefly, digambar ulang khusus untuk rilisan ini.\n\nPola berulang (seamless) dengan tinta yang tidak tembus saat ditempel di jurnal.\n\nStok siap kirim — pesanan diproses maksimal 2 hari kerja setelah pembayaran terkonfirmasi.',45000.00,'15 mm × 5 m',28,'ready_stock',0,'active',4.67,3,'2026-10-25 22:19:57','2026-12-06 22:19:57'),(25,2,8,10,4,'Art Print Gojo Satoru — Palet Biru Malam','Desain pemenang voting \"Art print Gojo — pilih palet warnanya\".\n\nDicetak di art paper 260 gsm dengan laminasi doff.',99000.00,'A4',0,'pre_order',0,'active',0.00,0,'2026-11-29 22:19:57','2026-12-06 22:19:57'),(26,2,1,7,NULL,'Furina','a',45000.00,NULL,0,'pre_order',1,'active',0.00,0,'2026-12-08 07:16:06','2026-12-08 07:16:06'),(27,2,18,14,NULL,'Plushie Firefly — pilih warna bajunya','A',34000.00,NULL,1,'ready_stock',0,'active',0.00,0,'2026-12-08 07:28:52','2026-12-08 07:28:52');
/*!40000 ALTER TABLE `product` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_review`
--

DROP TABLE IF EXISTS `product_review`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_review` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `customer_order_id` bigint(20) unsigned NOT NULL,
  `product_id` bigint(20) unsigned NOT NULL,
  `reviewer_id` bigint(20) unsigned NOT NULL,
  `rating` tinyint(3) unsigned NOT NULL,
  `comment` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_preview_order_product` (`customer_order_id`,`product_id`),
  KEY `idx_preview_product` (`product_id`),
  KEY `idx_preview_reviewer` (`reviewer_id`),
  CONSTRAINT `fk_preview_order` FOREIGN KEY (`customer_order_id`) REFERENCES `customer_order` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_preview_product` FOREIGN KEY (`product_id`) REFERENCES `product` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_preview_reviewer` FOREIGN KEY (`reviewer_id`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_review`
--

LOCK TABLES `product_review` WRITE;
/*!40000 ALTER TABLE `product_review` DISABLE KEYS */;
INSERT INTO `product_review` VALUES (1,1,1,5,5,'Pengiriman cepat dan artisnya responsif waktu ditanya soal ukuran. Recommended!','2026-10-07 22:19:57'),(2,2,2,6,5,'Kualitas bagus untuk harganya. Bintang 4 karena sampainya sedikit lebih lama dari estimasi.','2026-10-08 22:19:57'),(3,3,2,7,4,'Suka banget sama finishing-nya, ada bonus sticker kecil juga. Bakal repeat order.','2026-10-09 22:19:57'),(4,4,3,8,5,'Sesuai ekspektasi. Bubble wrap-nya tebal jadi nggak ada yang lecet.','2026-10-10 22:19:57'),(5,5,3,9,4,'Bagus, tapi warnanya sedikit lebih terang dari foto katalog.','2026-10-11 22:19:57'),(6,6,3,10,5,'Artisnya ramah dan updatenya jelas selama proses produksi PO.','2026-10-12 22:19:57'),(7,7,4,11,5,'Barang oke, cuma kemasan luarnya agak penyok waktu sampai.','2026-10-13 22:19:57'),(8,8,6,12,3,'Detail cetakannya rapi banget, warnanya sama seperti di foto. Packing aman sampai rumah.','2026-10-14 22:19:57'),(9,9,6,5,4,'Pengiriman cepat dan artisnya responsif waktu ditanya soal ukuran. Recommended!','2026-10-15 22:19:57'),(10,10,6,6,5,'Kualitas bagus untuk harganya. Bintang 4 karena sampainya sedikit lebih lama dari estimasi.','2026-10-16 22:19:57'),(11,11,7,7,5,'Suka banget sama finishing-nya, ada bonus sticker kecil juga. Bakal repeat order.','2026-10-17 22:19:57'),(12,12,8,8,4,'Sesuai ekspektasi. Bubble wrap-nya tebal jadi nggak ada yang lecet.','2026-10-18 22:19:57'),(13,13,8,9,5,'Bagus, tapi warnanya sedikit lebih terang dari foto katalog.','2026-10-19 22:19:57'),(14,14,9,10,5,'Artisnya ramah dan updatenya jelas selama proses produksi PO.','2026-10-20 22:19:57'),(15,15,9,11,4,'Barang oke, cuma kemasan luarnya agak penyok waktu sampai.','2026-10-21 22:19:57'),(16,16,9,12,5,'Detail cetakannya rapi banget, warnanya sama seperti di foto. Packing aman sampai rumah.','2026-10-22 22:19:57'),(17,17,11,5,4,'Pengiriman cepat dan artisnya responsif waktu ditanya soal ukuran. Recommended!','2026-10-23 22:19:57'),(18,18,11,6,5,'Kualitas bagus untuk harganya. Bintang 4 karena sampainya sedikit lebih lama dari estimasi.','2026-10-24 22:19:57'),(19,19,12,7,5,'Suka banget sama finishing-nya, ada bonus sticker kecil juga. Bakal repeat order.','2026-10-25 22:19:57'),(20,20,12,8,3,'Sesuai ekspektasi. Bubble wrap-nya tebal jadi nggak ada yang lecet.','2026-10-26 22:19:57'),(21,21,12,9,4,'Bagus, tapi warnanya sedikit lebih terang dari foto katalog.','2026-10-27 22:19:57'),(22,22,13,10,5,'Artisnya ramah dan updatenya jelas selama proses produksi PO.','2026-10-28 22:19:57'),(23,23,14,11,5,'Barang oke, cuma kemasan luarnya agak penyok waktu sampai.','2026-10-29 22:19:57'),(24,24,14,12,4,'Detail cetakannya rapi banget, warnanya sama seperti di foto. Packing aman sampai rumah.','2026-10-30 22:19:57'),(25,25,16,5,5,'Pengiriman cepat dan artisnya responsif waktu ditanya soal ukuran. Recommended!','2026-10-31 22:19:57'),(26,26,17,6,5,'Kualitas bagus untuk harganya. Bintang 4 karena sampainya sedikit lebih lama dari estimasi.','2026-11-01 22:19:57'),(27,27,17,7,4,'Suka banget sama finishing-nya, ada bonus sticker kecil juga. Bakal repeat order.','2026-11-02 22:19:57'),(28,28,18,8,5,'Sesuai ekspektasi. Bubble wrap-nya tebal jadi nggak ada yang lecet.','2026-11-03 22:19:57'),(29,29,18,9,4,'Bagus, tapi warnanya sedikit lebih terang dari foto katalog.','2026-11-04 22:19:57'),(30,30,18,10,5,'Artisnya ramah dan updatenya jelas selama proses produksi PO.','2026-11-05 22:19:57'),(31,31,19,11,5,'Barang oke, cuma kemasan luarnya agak penyok waktu sampai.','2026-11-06 22:19:57'),(32,32,21,12,3,'Detail cetakannya rapi banget, warnanya sama seperti di foto. Packing aman sampai rumah.','2026-11-07 22:19:57'),(33,33,21,5,4,'Pengiriman cepat dan artisnya responsif waktu ditanya soal ukuran. Recommended!','2026-11-08 22:19:57'),(34,34,21,6,5,'Kualitas bagus untuk harganya. Bintang 4 karena sampainya sedikit lebih lama dari estimasi.','2026-11-09 22:19:57'),(35,35,22,7,5,'Suka banget sama finishing-nya, ada bonus sticker kecil juga. Bakal repeat order.','2026-11-10 22:19:57'),(36,36,23,8,4,'Sesuai ekspektasi. Bubble wrap-nya tebal jadi nggak ada yang lecet.','2026-11-11 22:19:57'),(37,37,23,9,5,'Bagus, tapi warnanya sedikit lebih terang dari foto katalog.','2026-11-12 22:19:57'),(38,38,24,10,5,'Artisnya ramah dan updatenya jelas selama proses produksi PO.','2026-11-13 22:19:57'),(39,39,24,11,4,'Barang oke, cuma kemasan luarnya agak penyok waktu sampai.','2026-11-14 22:19:57'),(40,40,24,12,5,'Detail cetakannya rapi banget, warnanya sama seperti di foto. Packing aman sampai rumah.','2026-11-15 22:19:57');
/*!40000 ALTER TABLE `product_review` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_variant`
--

DROP TABLE IF EXISTS `product_variant`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_variant` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `product_id` bigint(20) unsigned NOT NULL,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `stock` int(10) unsigned NOT NULL DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_variant_product` (`product_id`,`is_active`),
  CONSTRAINT `fk_variant_product` FOREIGN KEY (`product_id`) REFERENCES `product` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_variant`
--

LOCK TABLES `product_variant` WRITE;
/*!40000 ALTER TABLE `product_variant` DISABLE KEYS */;
INSERT INTO `product_variant` VALUES (1,26,'Furina',1,1,'2026-12-08 07:16:06','2026-12-08 07:16:06'),(2,26,'Raiden',1,1,'2026-12-08 07:16:07','2026-12-08 07:16:07');
/*!40000 ALTER TABLE `product_variant` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_variant_character`
--

DROP TABLE IF EXISTS `product_variant_character`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_variant_character` (
  `product_variant_id` bigint(20) unsigned NOT NULL,
  `fandom_character_id` bigint(20) unsigned NOT NULL,
  PRIMARY KEY (`product_variant_id`,`fandom_character_id`),
  KEY `fk_pvc_character` (`fandom_character_id`),
  CONSTRAINT `fk_pvc_character` FOREIGN KEY (`fandom_character_id`) REFERENCES `fandom_character` (`id`),
  CONSTRAINT `fk_pvc_variant` FOREIGN KEY (`product_variant_id`) REFERENCES `product_variant` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_variant_character`
--

LOCK TABLES `product_variant_character` WRITE;
/*!40000 ALTER TABLE `product_variant_character` DISABLE KEYS */;
INSERT INTO `product_variant_character` VALUES (1,1),(2,2);
/*!40000 ALTER TABLE `product_variant_character` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_variant_fandom`
--

DROP TABLE IF EXISTS `product_variant_fandom`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_variant_fandom` (
  `product_variant_id` bigint(20) unsigned NOT NULL,
  `fandom_id` bigint(20) unsigned NOT NULL,
  PRIMARY KEY (`product_variant_id`,`fandom_id`),
  KEY `fk_pvf_fandom` (`fandom_id`),
  CONSTRAINT `fk_pvf_fandom` FOREIGN KEY (`fandom_id`) REFERENCES `fandom` (`id`),
  CONSTRAINT `fk_pvf_variant` FOREIGN KEY (`product_variant_id`) REFERENCES `product_variant` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_variant_fandom`
--

LOCK TABLES `product_variant_fandom` WRITE;
/*!40000 ALTER TABLE `product_variant_fandom` DISABLE KEYS */;
INSERT INTO `product_variant_fandom` VALUES (1,1),(2,1);
/*!40000 ALTER TABLE `product_variant_fandom` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_view`
--

DROP TABLE IF EXISTS `product_view`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_view` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL,
  `product_id` bigint(20) unsigned NOT NULL,
  `viewed_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_view_user` (`user_id`,`viewed_at`),
  KEY `idx_view_product` (`product_id`),
  CONSTRAINT `fk_view_product` FOREIGN KEY (`product_id`) REFERENCES `product` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_view_user` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_view`
--

LOCK TABLES `product_view` WRITE;
/*!40000 ALTER TABLE `product_view` DISABLE KEYS */;
INSERT INTO `product_view` VALUES (1,5,1,'2026-12-06 21:19:57'),(2,5,2,'2026-12-06 20:19:57'),(3,5,3,'2026-12-06 19:19:57'),(4,5,4,'2026-12-06 18:19:57'),(5,5,6,'2026-12-06 17:19:57'),(6,5,17,'2026-12-06 16:19:57'),(7,6,5,'2026-12-06 21:19:57'),(8,6,6,'2026-12-06 20:19:57'),(9,6,7,'2026-12-06 19:19:57'),(10,6,23,'2026-12-06 18:19:57'),(11,6,16,'2026-12-06 17:19:57'),(12,6,19,'2026-12-06 16:19:57'),(13,7,8,'2026-12-06 21:19:57'),(14,7,9,'2026-12-06 20:19:57'),(15,7,10,'2026-12-06 19:19:57'),(16,7,14,'2026-12-06 18:19:57'),(17,7,1,'2026-12-06 17:19:57'),(18,5,19,'2026-12-08 06:45:53'),(19,5,22,'2026-12-08 06:55:41'),(20,5,23,'2026-12-08 06:57:13'),(21,5,13,'2026-12-08 06:57:22'),(22,5,25,'2026-12-08 07:09:13'),(23,5,26,'2026-12-08 07:16:17'),(24,5,11,'2026-12-08 07:24:29'),(25,5,8,'2026-12-08 07:25:06'),(26,5,20,'2026-12-08 07:25:14'),(27,5,17,'2026-12-08 07:25:17'),(28,5,27,'2026-12-08 08:04:44');
/*!40000 ALTER TABLE `product_view` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `refund_bank_account`
--

DROP TABLE IF EXISTS `refund_bank_account`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `refund_bank_account` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `payment_id` bigint(20) unsigned NOT NULL,
  `bank_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `account_name` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `account_number` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_refund_bank_payment` (`payment_id`),
  CONSTRAINT `fk_refund_bank_payment` FOREIGN KEY (`payment_id`) REFERENCES `payment` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `refund_bank_account`
--

LOCK TABLES `refund_bank_account` WRITE;
/*!40000 ALTER TABLE `refund_bank_account` DISABLE KEYS */;
INSERT INTO `refund_bank_account` VALUES (1,62,'BCA','eyJpdiI6ImVtVGJWYVdHY2lId21yWWZBOVltRHc9PSIsInZhbHVlIjoiWEJNL0hmR3dwVEI2VFFQMkdUK1pRQT09IiwibWFjIjoiNzUyNDQwOTgyZThhNjQyZDRjNWUzNzMwZGQ2Mjg4NjIzZGU0NjQ0ZDFjMDE3NDA1NjY1MDdmNTAzOWUyYTZhNiIsInRhZyI6IiJ9','eyJpdiI6ImFkVlQ1cXNBaFFuT1R5TTlJUm1uNnc9PSIsInZhbHVlIjoiamJRVWtLRmh0QTJQbjhDWmhHM2o3QT09IiwibWFjIjoiNzY2YWQxYzQ5ZmY3YjM1NmYyZTRlZGMyNGQxMTMyNWNlZDFjNWZkNDA5MzRjZDU1ZThiYWU1YTU5Mjc3NTQ1MiIsInRhZyI6IiJ9','2026-12-08 06:55:28','2026-12-08 06:55:28'),(2,58,'BCA','eyJpdiI6ImwvTWJweUd5b1hmQXMyRjVHSEFSL0E9PSIsInZhbHVlIjoiUFlvTVFxOWxuL2R1bFZEYU9xa2EwZz09IiwibWFjIjoiMDI5MzZhZmMyMDM2MzU0NmMxODk1NDdkYjE4ZDgyYTc1NWE0Zjg2MmU5MjM2YWE4YzgwYTFhZDgzMGUzYmQxNyIsInRhZyI6IiJ9','eyJpdiI6Imw3WGI3U3pQM21UaHFVdGMrRm15Y1E9PSIsInZhbHVlIjoiQ2ZOZjJOR25EcEdoZ05sWndjSDJ4UT09IiwibWFjIjoiZGE5ZDliNmI3MTRmMjkzMjZkMDA4MzkyMDZlNzVkYWQwMWJlNTliMzQ5YThlZTVjMDViZmM2Nzg5YjY5NzMyNCIsInRhZyI6IiJ9','2026-12-08 08:23:33','2026-12-08 08:23:33');
/*!40000 ALTER TABLE `refund_bank_account` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `review`
--

DROP TABLE IF EXISTS `review`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `review` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `customer_order_id` bigint(20) unsigned NOT NULL,
  `reviewer_id` bigint(20) unsigned NOT NULL,
  `reviewee_id` bigint(20) unsigned NOT NULL,
  `direction` enum('buyer_to_artist','artist_to_buyer') COLLATE utf8mb4_unicode_ci NOT NULL,
  `rating` tinyint(3) unsigned NOT NULL,
  `comment` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_review_order_reviewer` (`customer_order_id`,`reviewer_id`),
  KEY `idx_review_reviewee` (`reviewee_id`),
  KEY `idx_review_reviewer` (`reviewer_id`),
  CONSTRAINT `fk_review_order` FOREIGN KEY (`customer_order_id`) REFERENCES `customer_order` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_review_reviewee` FOREIGN KEY (`reviewee_id`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_review_reviewer` FOREIGN KEY (`reviewer_id`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=54 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `review`
--

LOCK TABLES `review` WRITE;
/*!40000 ALTER TABLE `review` DISABLE KEYS */;
INSERT INTO `review` VALUES (1,1,5,2,'buyer_to_artist',5,'Sesuai ekspektasi. Bubble wrap-nya tebal jadi nggak ada yang lecet.','2026-10-07 22:19:57'),(2,2,6,3,'buyer_to_artist',5,'Bagus, tapi warnanya sedikit lebih terang dari foto katalog.','2026-10-08 22:19:57'),(3,3,3,7,'artist_to_buyer',5,'Pembeli ramah dan cepat konfirmasi. Terima kasih!','2026-10-10 22:19:57'),(4,3,7,3,'buyer_to_artist',4,'Artisnya ramah dan updatenya jelas selama proses produksi PO.','2026-10-09 22:19:57'),(5,4,8,4,'buyer_to_artist',5,'Barang oke, cuma kemasan luarnya agak penyok waktu sampai.','2026-10-10 22:19:57'),(6,5,9,4,'buyer_to_artist',4,'Detail cetakannya rapi banget, warnanya sama seperti di foto. Packing aman sampai rumah.','2026-10-11 22:19:57'),(7,6,4,10,'artist_to_buyer',5,'Pembeli ramah dan cepat konfirmasi. Terima kasih!','2026-10-13 22:19:57'),(8,6,10,4,'buyer_to_artist',5,'Pengiriman cepat dan artisnya responsif waktu ditanya soal ukuran. Recommended!','2026-10-12 22:19:57'),(9,7,11,2,'buyer_to_artist',5,'Kualitas bagus untuk harganya. Bintang 4 karena sampainya sedikit lebih lama dari estimasi.','2026-10-13 22:19:57'),(10,8,12,4,'buyer_to_artist',3,'Suka banget sama finishing-nya, ada bonus sticker kecil juga. Bakal repeat order.','2026-10-14 22:19:57'),(11,9,4,5,'artist_to_buyer',4,'Pembeli ramah dan cepat konfirmasi. Terima kasih!','2026-10-16 22:19:57'),(12,9,5,4,'buyer_to_artist',4,'Sesuai ekspektasi. Bubble wrap-nya tebal jadi nggak ada yang lecet.','2026-10-15 22:19:57'),(13,10,6,4,'buyer_to_artist',5,'Bagus, tapi warnanya sedikit lebih terang dari foto katalog.','2026-10-16 22:19:57'),(14,11,7,2,'buyer_to_artist',5,'Artisnya ramah dan updatenya jelas selama proses produksi PO.','2026-10-17 22:19:57'),(15,12,3,8,'artist_to_buyer',5,'Pembeli ramah dan cepat konfirmasi. Terima kasih!','2026-10-19 22:19:57'),(16,12,8,3,'buyer_to_artist',4,'Barang oke, cuma kemasan luarnya agak penyok waktu sampai.','2026-10-18 22:19:57'),(17,13,9,3,'buyer_to_artist',5,'Detail cetakannya rapi banget, warnanya sama seperti di foto. Packing aman sampai rumah.','2026-10-19 22:19:57'),(18,14,10,4,'buyer_to_artist',5,'Pengiriman cepat dan artisnya responsif waktu ditanya soal ukuran. Recommended!','2026-10-20 22:19:57'),(19,15,4,11,'artist_to_buyer',5,'Pembeli ramah dan cepat konfirmasi. Terima kasih!','2026-10-22 22:19:57'),(20,15,11,4,'buyer_to_artist',4,'Kualitas bagus untuk harganya. Bintang 4 karena sampainya sedikit lebih lama dari estimasi.','2026-10-21 22:19:57'),(21,16,12,4,'buyer_to_artist',5,'Suka banget sama finishing-nya, ada bonus sticker kecil juga. Bakal repeat order.','2026-10-22 22:19:57'),(22,17,5,3,'buyer_to_artist',4,'Sesuai ekspektasi. Bubble wrap-nya tebal jadi nggak ada yang lecet.','2026-10-23 22:19:57'),(23,18,3,6,'artist_to_buyer',4,'Pembeli ramah dan cepat konfirmasi. Terima kasih!','2026-10-25 22:19:57'),(24,18,6,3,'buyer_to_artist',5,'Bagus, tapi warnanya sedikit lebih terang dari foto katalog.','2026-10-24 22:19:57'),(25,19,7,4,'buyer_to_artist',5,'Artisnya ramah dan updatenya jelas selama proses produksi PO.','2026-10-25 22:19:57'),(26,20,8,4,'buyer_to_artist',3,'Barang oke, cuma kemasan luarnya agak penyok waktu sampai.','2026-10-26 22:19:57'),(27,21,4,9,'artist_to_buyer',5,'Pembeli ramah dan cepat konfirmasi. Terima kasih!','2026-10-28 22:19:57'),(28,21,9,4,'buyer_to_artist',4,'Detail cetakannya rapi banget, warnanya sama seperti di foto. Packing aman sampai rumah.','2026-10-27 22:19:57'),(29,22,10,2,'buyer_to_artist',5,'Pengiriman cepat dan artisnya responsif waktu ditanya soal ukuran. Recommended!','2026-10-28 22:19:57'),(30,23,11,3,'buyer_to_artist',5,'Kualitas bagus untuk harganya. Bintang 4 karena sampainya sedikit lebih lama dari estimasi.','2026-10-29 22:19:57'),(31,24,3,12,'artist_to_buyer',5,'Pembeli ramah dan cepat konfirmasi. Terima kasih!','2026-10-31 22:19:57'),(32,24,12,3,'buyer_to_artist',4,'Suka banget sama finishing-nya, ada bonus sticker kecil juga. Bakal repeat order.','2026-10-30 22:19:57'),(33,25,5,2,'buyer_to_artist',5,'Sesuai ekspektasi. Bubble wrap-nya tebal jadi nggak ada yang lecet.','2026-10-31 22:19:57'),(34,26,6,3,'buyer_to_artist',5,'Bagus, tapi warnanya sedikit lebih terang dari foto katalog.','2026-11-01 22:19:57'),(35,27,3,7,'artist_to_buyer',4,'Pembeli ramah dan cepat konfirmasi. Terima kasih!','2026-11-03 22:19:57'),(36,27,7,3,'buyer_to_artist',4,'Artisnya ramah dan updatenya jelas selama proses produksi PO.','2026-11-02 22:19:57'),(37,28,8,4,'buyer_to_artist',5,'Barang oke, cuma kemasan luarnya agak penyok waktu sampai.','2026-11-03 22:19:57'),(38,29,9,4,'buyer_to_artist',4,'Detail cetakannya rapi banget, warnanya sama seperti di foto. Packing aman sampai rumah.','2026-11-04 22:19:57'),(39,30,4,10,'artist_to_buyer',5,'Pembeli ramah dan cepat konfirmasi. Terima kasih!','2026-11-06 22:19:57'),(40,30,10,4,'buyer_to_artist',5,'Pengiriman cepat dan artisnya responsif waktu ditanya soal ukuran. Recommended!','2026-11-05 22:19:57'),(41,31,11,2,'buyer_to_artist',5,'Kualitas bagus untuk harganya. Bintang 4 karena sampainya sedikit lebih lama dari estimasi.','2026-11-06 22:19:57'),(42,32,12,4,'buyer_to_artist',3,'Suka banget sama finishing-nya, ada bonus sticker kecil juga. Bakal repeat order.','2026-11-07 22:19:57'),(43,33,4,5,'artist_to_buyer',5,'Pembeli ramah dan cepat konfirmasi. Terima kasih!','2026-11-09 22:19:57'),(44,33,5,4,'buyer_to_artist',4,'Sesuai ekspektasi. Bubble wrap-nya tebal jadi nggak ada yang lecet.','2026-11-08 22:19:57'),(45,34,6,4,'buyer_to_artist',5,'Bagus, tapi warnanya sedikit lebih terang dari foto katalog.','2026-11-09 22:19:57'),(46,35,7,2,'buyer_to_artist',5,'Artisnya ramah dan updatenya jelas selama proses produksi PO.','2026-11-10 22:19:57'),(47,36,3,8,'artist_to_buyer',4,'Pembeli ramah dan cepat konfirmasi. Terima kasih!','2026-11-12 22:19:57'),(48,36,8,3,'buyer_to_artist',4,'Barang oke, cuma kemasan luarnya agak penyok waktu sampai.','2026-11-11 22:19:57'),(49,37,9,3,'buyer_to_artist',5,'Detail cetakannya rapi banget, warnanya sama seperti di foto. Packing aman sampai rumah.','2026-11-12 22:19:57'),(50,38,10,4,'buyer_to_artist',5,'Pengiriman cepat dan artisnya responsif waktu ditanya soal ukuran. Recommended!','2026-11-13 22:19:57'),(51,39,4,11,'artist_to_buyer',5,'Pembeli ramah dan cepat konfirmasi. Terima kasih!','2026-11-15 22:19:57'),(52,39,11,4,'buyer_to_artist',4,'Kualitas bagus untuk harganya. Bintang 4 karena sampainya sedikit lebih lama dari estimasi.','2026-11-14 22:19:57'),(53,40,12,4,'buyer_to_artist',5,'Suka banget sama finishing-nya, ada bonus sticker kecil juga. Bakal repeat order.','2026-11-15 22:19:57');
/*!40000 ALTER TABLE `review` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `search_history`
--

DROP TABLE IF EXISTS `search_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `search_history` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL,
  `keyword` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `fandom_id` bigint(20) unsigned DEFAULT NULL,
  `fandom_character_id` bigint(20) unsigned DEFAULT NULL,
  `merchandise_type_id` bigint(20) unsigned DEFAULT NULL,
  `searched_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_history_user` (`user_id`,`searched_at`),
  KEY `idx_history_fandom` (`fandom_id`),
  KEY `idx_history_character` (`fandom_character_id`),
  KEY `idx_history_type` (`merchandise_type_id`),
  CONSTRAINT `fk_history_character` FOREIGN KEY (`fandom_character_id`) REFERENCES `fandom_character` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_history_fandom` FOREIGN KEY (`fandom_id`) REFERENCES `fandom` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_history_type` FOREIGN KEY (`merchandise_type_id`) REFERENCES `merchandise_type` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_history_user` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `search_history`
--

LOCK TABLES `search_history` WRITE;
/*!40000 ALTER TABLE `search_history` DISABLE KEYS */;
INSERT INTO `search_history` VALUES (1,5,'furina',1,1,NULL,'2026-12-05 22:19:57'),(2,5,'acrylic charm',NULL,NULL,5,'2026-12-04 22:19:57'),(3,6,'gojo',3,8,NULL,'2026-12-05 22:19:57'),(4,7,'kafka',2,5,NULL,'2026-12-05 22:19:57'),(5,7,'photocard',NULL,NULL,8,'2026-12-04 22:19:57'),(6,5,'FURINA',6,1,NULL,'2026-12-08 06:56:14'),(7,5,'',NULL,NULL,5,'2026-12-08 06:56:26');
/*!40000 ALTER TABLE `search_history` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `topic_message`
--

DROP TABLE IF EXISTS `topic_message`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `topic_message` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `discussion_topic_id` bigint(20) unsigned NOT NULL,
  `parent_message_id` bigint(20) unsigned DEFAULT NULL,
  `user_id` bigint(20) unsigned NOT NULL,
  `message_body` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `attached_product_id` bigint(20) unsigned DEFAULT NULL,
  `attached_artist_id` bigint(20) unsigned DEFAULT NULL,
  `sent_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_message_topic` (`discussion_topic_id`,`sent_at`),
  KEY `idx_message_parent` (`parent_message_id`),
  KEY `idx_message_group_user` (`user_id`),
  KEY `idx_message_attachment_product` (`attached_product_id`),
  KEY `idx_message_attachment_artist` (`attached_artist_id`),
  CONSTRAINT `fk_message_attachment_artist` FOREIGN KEY (`attached_artist_id`) REFERENCES `artist_profile` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_message_attachment_product` FOREIGN KEY (`attached_product_id`) REFERENCES `product` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_message_group_user` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_message_parent` FOREIGN KEY (`parent_message_id`) REFERENCES `topic_message` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_message_topic` FOREIGN KEY (`discussion_topic_id`) REFERENCES `discussion_topic` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `topic_message`
--

LOCK TABLES `topic_message` WRITE;
/*!40000 ALTER TABLE `topic_message` DISABLE KEYS */;
INSERT INTO `topic_message` VALUES (1,1,NULL,5,'Lagi cari acrylic charm Furina yang cetakannya rapi. Ada rekomendasi artis lokal?',NULL,NULL,'2026-12-01 22:19:57'),(2,1,1,6,'Coba cek Kirara Studio, aku pernah beli dan packing-nya aman banget.',NULL,1,'2026-12-02 08:19:57'),(3,1,1,2,'Halo! Kebetulan charm Furina masih ready, bisa juga ambil di booth Comifuro 20 ya ?',1,NULL,'2026-12-02 18:19:57'),(4,1,NULL,9,'Mau ikut nitip info kalau ada PO plushie-nya juga dong.',NULL,NULL,'2026-12-05 16:19:57'),(5,2,NULL,7,'Ada yang mau meet-up di Comifuro hari kedua? Kumpul dekat booth A-12 jam 13.00.',NULL,NULL,'2026-12-05 06:19:57'),(6,3,NULL,6,'Barusan dapat art print Gojo, warnanya cakep. Kalian koleksi apa aja?',NULL,NULL,'2026-11-29 00:19:57'),(7,3,6,8,'Aku ikut PO poster-nya Atelier Nakamura, nunggu produksi nih.',NULL,2,'2026-11-29 20:19:57'),(8,2,NULL,9,'Jual akun Genshin AR 60 murah meriah, transfer dulu ya. DM WA 0812-xxxx-xxxx',NULL,NULL,'2026-12-06 10:19:57');
/*!40000 ALTER TABLE `topic_message` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `track_transaksi`
--

DROP TABLE IF EXISTS `track_transaksi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `track_transaksi` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL,
  `customer_order_id` bigint(20) unsigned DEFAULT NULL,
  `title` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `body` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `notification_type` enum('order','payment','po_settlement','event_pickup','cancellation','custom','design_poll','withdrawal','attribute','community') COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_read` tinyint(1) NOT NULL DEFAULT 0,
  `email_status` enum('pending','sent','failed') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_track_user` (`user_id`,`is_read`),
  KEY `idx_track_email` (`email_status`),
  KEY `idx_track_order` (`customer_order_id`),
  CONSTRAINT `fk_track_order` FOREIGN KEY (`customer_order_id`) REFERENCES `customer_order` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_track_user` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=173 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `track_transaksi`
--

LOCK TABLES `track_transaksi` WRITE;
/*!40000 ALTER TABLE `track_transaksi` DISABLE KEYS */;
INSERT INTO `track_transaksi` VALUES (1,5,42,'Pembayaran berhasil','Pembayaran untuk ORD-20261205-0001 sebesar Rp131.500 sudah kami terima. Artis wajib mengirim paling lambat 20 Des 2026.','payment',0,'sent','2026-12-05 22:19:57'),(2,3,42,'Pesanan baru masuk','Pesanan ORD-20261205-0001 (Ready stock) dari Devina W. sudah dibayar.','order',0,'sent','2026-12-05 22:19:57'),(3,5,43,'Pembayaran berhasil','Pembayaran untuk ORD-20261202-0001 sebesar Rp148.000 sudah kami terima. Artis wajib mengirim paling lambat 17 Des 2026.','payment',0,'sent','2026-12-02 22:19:57'),(4,4,43,'Pesanan baru masuk','Pesanan ORD-20261202-0001 (Ready stock) dari Devina W. sudah dibayar.','order',0,'sent','2026-12-02 22:19:57'),(5,5,43,'Pesanan dikirim','Pesanan ORD-20261202-0001 dikirim lewat JNE REG, resi JNE0012345678. Konfirmasi setelah barang diterima.','order',0,'sent','2026-12-04 22:19:57'),(6,5,44,'Pembayaran berhasil','Pembayaran untuk ORD-20261130-0001 sebesar Rp100.000 sudah kami terima. Artis wajib mengirim paling lambat 15 Des 2026.','payment',0,'sent','2026-11-30 22:19:57'),(7,2,44,'Pesanan baru masuk','Pesanan ORD-20261130-0001 (Ready stock) dari Devina W. sudah dibayar.','order',0,'sent','2026-11-30 22:19:57'),(8,5,44,'Pesanan dikirim','Pesanan ORD-20261130-0001 dikirim lewat SiCepat REG, resi SCP7781230011. Konfirmasi setelah barang diterima.','order',0,'sent','2026-12-02 22:19:57'),(9,5,44,'Pesanan selesai','Pesanan diterima pembeli: ORD-20261130-0001. Beri ulasan untuk produk & artis dalam 30 hari.','order',0,'sent','2026-12-05 22:19:57'),(10,2,44,'Pesanan selesai — dana dilepas','ORD-20261130-0001 selesai. Dana Rp95.600 (setelah admin fee Rp4.400) masuk ke saldo tersedia.','order',0,'sent','2026-12-05 22:19:57'),(11,5,45,'DP berhasil','DP untuk ORD-20261204-0001 sebesar Rp123.000 sudah kami terima. Produksi dimulai setelah PO ditutup dan target minimum tercapai.','payment',0,'sent','2026-12-04 22:19:57'),(12,4,45,'Pesanan baru masuk','Pesanan ORD-20261204-0001 (Pre-order) dari Devina W. sudah dibayar (DP).','order',0,'sent','2026-12-04 22:19:57'),(13,5,46,'Pembayaran berhasil','Pembayaran untuk ORD-20261203-0001 sebesar Rp68.000 sudah kami terima. Tunggu info pengambilan di booth.','payment',0,'sent','2026-12-03 22:19:57'),(14,2,46,'Pesanan baru masuk','Pesanan ORD-20261203-0001 (Ready stock) dari Devina W. sudah dibayar.','order',0,'sent','2026-12-03 22:19:57'),(15,5,46,'Pesanan siap diambil di booth','Ambil ORD-20261203-0001 di Comifuro 20 (ICE BSD Hall 5–6, Tangerang), booth A-12, 05 Des – 07 Des 2026, jam 10:00-21:00, hari ke-1, 2, 3. Tunjukkan QR di halaman pesanan.','event_pickup',0,'sent','2026-12-06 22:19:57'),(16,7,47,'Pembayaran berhasil','Pembayaran untuk ORD-20261203-0002 sebesar Rp65.000 sudah kami terima. Tunggu info pengambilan di booth.','payment',0,'sent','2026-12-03 22:19:57'),(17,2,47,'Pesanan baru masuk','Pesanan ORD-20261203-0002 (Ready stock) dari Bagas Pratama sudah dibayar.','order',0,'sent','2026-12-03 22:19:57'),(18,7,47,'Pesanan siap diambil di booth','Ambil ORD-20261203-0002 di Comifuro 20 (ICE BSD Hall 5–6, Tangerang), booth A-12, 05 Des – 07 Des 2026, jam 10:00-21:00, hari ke-1, 2, 3. Tunjukkan QR di halaman pesanan.','event_pickup',0,'sent','2026-12-06 22:19:57'),(19,6,48,'Pembayaran berhasil','Pembayaran untuk ORD-20261205-0002 sebesar Rp80.000 sudah kami terima. Artis wajib mengirim paling lambat 20 Des 2026.','payment',0,'sent','2026-12-05 22:19:57'),(20,2,48,'Pesanan baru masuk','Pesanan ORD-20261205-0002 (Ready stock) dari Rani Puspita sudah dibayar.','order',0,'sent','2026-12-05 22:19:57'),(21,2,48,'Ada pengajuan pembatalan','Pembeli mengajukan pembatalan ORD-20261205-0002: \"Salah pilih varian, mau ganti ke karakter lain.\". Tinjau di Studio → Pesanan.','cancellation',0,'sent','2026-12-06 22:19:57'),(22,7,49,'Pembayaran berhasil','Pembayaran untuk ORD-20261201-0001 sebesar Rp64.000 sudah kami terima. Artis wajib mengirim paling lambat 16 Des 2026.','payment',0,'sent','2026-12-01 22:19:57'),(23,3,49,'Pesanan baru masuk','Pesanan ORD-20261201-0001 (Ready stock) dari Bagas Pratama sudah dibayar.','order',0,'sent','2026-12-01 22:19:57'),(24,7,49,'Pesanan dikirim','Pesanan ORD-20261201-0001 dikirim lewat JNE REG, resi JNE0098765432. Konfirmasi setelah barang diterima.','order',0,'sent','2026-12-03 22:19:57'),(25,7,49,'Pesanan selesai','Pesanan diterima pembeli: ORD-20261201-0001. Beri ulasan untuk produk & artis dalam 30 hari.','order',0,'sent','2026-12-05 17:19:57'),(26,3,49,'Pesanan selesai — dana dilepas','ORD-20261201-0001 selesai. Dana Rp61.500 (setelah admin fee Rp2.500) masuk ke saldo tersedia.','order',0,'sent','2026-12-05 17:19:57'),(27,3,49,'Ada pengajuan retur','Pembeli mengajukan retur ORD-20261201-0001: \"Satu photocard sudut kanannya terlipat saat sampai.\". Tinjau bukti foto di Studio → Pesanan.','order',0,'sent','2026-12-06 22:19:57'),(28,5,50,'DP berhasil','DP untuk ORD-20261111-0037 sebesar Rp62.000 sudah kami terima. Produksi dimulai setelah PO ditutup dan target minimum tercapai.','payment',0,'sent','2026-11-11 22:19:57'),(29,2,50,'Pesanan baru masuk','Pesanan ORD-20261111-0037 (Pre-order) dari Devina W. sudah dibayar (DP).','order',0,'sent','2026-11-11 22:19:57'),(30,6,51,'DP berhasil','DP untuk ORD-20261112-0038 sebesar Rp60.000 sudah kami terima. Produksi dimulai setelah PO ditutup dan target minimum tercapai.','payment',0,'sent','2026-11-12 22:19:57'),(31,2,51,'Pesanan baru masuk','Pesanan ORD-20261112-0038 (Pre-order) dari Rani Puspita sudah dibayar (DP).','order',0,'sent','2026-11-12 22:19:57'),(32,8,52,'Pembayaran berhasil','Pembayaran untuk ORD-20261113-0039 sebesar Rp139.000 sudah kami terima. Produksi dimulai setelah PO ditutup dan target minimum tercapai.','payment',0,'sent','2026-11-13 22:19:57'),(33,2,52,'Pesanan baru masuk','Pesanan ORD-20261113-0039 (Pre-order) dari Nadia Salsabila sudah dibayar.','order',0,'sent','2026-11-13 22:19:57'),(34,5,50,'PO ditutup — target tercapai','PO Tote Bag Megumi Fushiguro ditutup dengan 3 pcs. Pesanan ORD-20261111-0037 masuk antrean produksi.','order',0,'sent','2026-11-16 22:19:57'),(35,6,51,'PO ditutup — target tercapai','PO Tote Bag Megumi Fushiguro ditutup dengan 3 pcs. Pesanan ORD-20261112-0038 masuk antrean produksi.','order',0,'sent','2026-11-16 22:19:57'),(36,8,52,'PO ditutup — target tercapai','PO Tote Bag Megumi Fushiguro ditutup dengan 3 pcs. Pesanan ORD-20261113-0039 masuk antrean produksi.','order',0,'sent','2026-11-16 22:19:57'),(37,2,NULL,'PO ditutup — siap produksi','PO Tote Bag Megumi Fushiguro ditutup: 3 pcs (target 3). Mulai produksi dari menu Batch PO.','order',0,'sent','2026-11-16 22:19:57'),(38,5,50,'Pesanan mulai diproduksi','Status ORD-20261111-0037: Sedang diproduksi.','order',0,'sent','2026-11-18 22:19:57'),(39,6,51,'Pesanan mulai diproduksi','Status ORD-20261112-0038: Sedang diproduksi.','order',0,'sent','2026-11-18 22:19:57'),(40,8,52,'Pesanan mulai diproduksi','Status ORD-20261113-0039: Sedang diproduksi.','order',0,'sent','2026-11-18 22:19:57'),(41,5,50,'Tagihan pelunasan terbit','Produksi ORD-20261111-0037 selesai. Lunasi sisa Rp75.000 paling lambat 19 Des 2026 05:19 WIB. Lewat tenggat, pesanan gagal dan DP hangus.','po_settlement',0,'sent','2026-12-04 22:19:57'),(42,6,51,'Tagihan pelunasan terbit','Produksi ORD-20261112-0038 selesai. Lunasi sisa Rp75.000 paling lambat 19 Des 2026 05:19 WIB. Lewat tenggat, pesanan gagal dan DP hangus.','po_settlement',0,'sent','2026-12-04 22:19:57'),(43,8,52,'Produksi selesai','Pesanan ORD-20261113-0039 selesai diproduksi dan segera dikirim.','order',0,'sent','2026-12-04 22:19:57'),(44,6,51,'Pelunasan berhasil','Pelunasan ORD-20261112-0038 sebesar Rp75.000 diterima. Artis akan segera mengirim pesananmu.','po_settlement',0,'sent','2026-12-05 22:19:57'),(45,2,51,'Pesanan sudah lunas — siap dikirim','Pembeli melunasi ORD-20261112-0038. Kirim paling lambat 20 Des 2026.','po_settlement',0,'sent','2026-12-05 22:19:57'),(46,6,51,'Pesanan dikirim','Pesanan ORD-20261112-0038 dikirim lewat JNE REG, resi JNE0055511122. Konfirmasi setelah barang diterima.','order',0,'sent','2026-12-06 22:19:57'),(47,10,53,'Pembayaran berhasil','Pembayaran untuk ORD-20261121-0001 sebesar Rp119.000 sudah kami terima. Produksi dimulai setelah PO ditutup dan target minimum tercapai.','payment',0,'sent','2026-11-21 22:19:57'),(48,3,53,'Pesanan baru masuk','Pesanan ORD-20261121-0001 (Pre-order) dari Cindy Halim sudah dibayar.','order',0,'sent','2026-11-21 22:19:57'),(49,11,54,'Pembayaran berhasil','Pembayaran untuk ORD-20261122-0001 sebesar Rp89.500 sudah kami terima. Produksi dimulai setelah PO ditutup dan target minimum tercapai.','payment',0,'sent','2026-11-22 22:19:57'),(50,3,54,'Pesanan baru masuk','Pesanan ORD-20261122-0001 (Pre-order) dari Yoga Mahendra sudah dibayar.','order',0,'sent','2026-11-22 22:19:57'),(51,10,53,'Refund menunggu proses admin','Refund Rp119.000 untuk ORD-20261121-0001 menunggu rekening dan batas 3 hari kerja sejak tiap pembayaran berhasil.','payment',0,'sent','2026-11-26 22:19:57'),(52,10,53,'PO dibatalkan — target tidak tercapai','PO Badge Set Kafka hanya 3/10 pcs. Pesanan ORD-20261121-0001 dibatalkan dan refund diproses.','order',0,'sent','2026-11-26 22:19:57'),(53,11,54,'Refund menunggu proses admin','Refund Rp89.500 untuk ORD-20261122-0001 menunggu rekening dan batas 3 hari kerja sejak tiap pembayaran berhasil.','payment',1,'sent','2026-11-26 22:19:57'),(54,11,54,'PO dibatalkan — target tidak tercapai','PO Badge Set Kafka hanya 3/10 pcs. Pesanan ORD-20261122-0001 dibatalkan dan refund diproses.','order',0,'sent','2026-11-26 22:19:57'),(55,3,NULL,'PO tidak mencapai target','PO Badge Set Kafka hanya 3/10 pcs — batch dibatalkan dan semua refund pembeli diproses.','order',0,'sent','2026-11-26 22:19:57'),(56,8,55,'Pembayaran berhasil','Pembayaran untuk ORD-20261203-0003 sebesar Rp139.000 sudah kami terima. Produksi dimulai setelah PO ditutup dan target minimum tercapai.','payment',0,'sent','2026-12-03 22:19:57'),(57,3,55,'Pesanan baru masuk','Pesanan ORD-20261203-0003 (Pre-order) dari Nadia Salsabila sudah dibayar.','order',0,'sent','2026-12-03 22:19:57'),(58,3,NULL,'Voting kamu selesai','Voting \"Art print Gojo — pilih palet warnanya\" selesai. Pemenang: Palet biru malam (3 suara). Buka PO desain pemenang dari Studio → Voting.','design_poll',0,'sent','2026-11-28 22:19:57'),(59,5,NULL,'Hasil voting desain','Voting \"Art print Gojo — pilih palet warnanya\" dari Atelier Nakamura selesai. Desain pemenang: Palet biru malam. Pantau PO-nya!','design_poll',0,'pending','2026-11-28 22:19:57'),(60,7,NULL,'Hasil voting desain','Voting \"Art print Gojo — pilih palet warnanya\" dari Atelier Nakamura selesai. Desain pemenang: Palet biru malam. Pantau PO-nya!','design_poll',0,'pending','2026-11-28 22:19:57'),(61,8,NULL,'Hasil voting desain','Voting \"Art print Gojo — pilih palet warnanya\" dari Atelier Nakamura selesai. Desain pemenang: Palet biru malam. Pantau PO-nya!','design_poll',0,'pending','2026-11-28 22:19:57'),(62,11,NULL,'Hasil voting desain','Voting \"Art print Gojo — pilih palet warnanya\" dari Atelier Nakamura selesai. Desain pemenang: Palet biru malam. Pantau PO-nya!','design_poll',0,'pending','2026-11-28 22:19:57'),(63,12,NULL,'Hasil voting desain','Voting \"Art print Gojo — pilih palet warnanya\" dari Atelier Nakamura selesai. Desain pemenang: Palet biru malam. Pantau PO-nya!','design_poll',0,'pending','2026-11-28 22:19:57'),(64,5,NULL,'PO hasil voting dibuka','Atelier Nakamura membuka PO \"Art Print Gojo Satoru — Palet Biru Malam\" dari voting \"Art print Gojo — pilih palet warnanya\". Ikut PO sebelum ditutup!','design_poll',0,'pending','2026-12-06 22:19:57'),(65,7,NULL,'PO hasil voting dibuka','Atelier Nakamura membuka PO \"Art Print Gojo Satoru — Palet Biru Malam\" dari voting \"Art print Gojo — pilih palet warnanya\". Ikut PO sebelum ditutup!','design_poll',0,'pending','2026-12-06 22:19:57'),(66,8,NULL,'PO hasil voting dibuka','Atelier Nakamura membuka PO \"Art Print Gojo Satoru — Palet Biru Malam\" dari voting \"Art print Gojo — pilih palet warnanya\". Ikut PO sebelum ditutup!','design_poll',0,'pending','2026-12-06 22:19:57'),(67,11,NULL,'PO hasil voting dibuka','Atelier Nakamura membuka PO \"Art Print Gojo Satoru — Palet Biru Malam\" dari voting \"Art print Gojo — pilih palet warnanya\". Ikut PO sebelum ditutup!','design_poll',0,'pending','2026-12-06 22:19:57'),(68,12,NULL,'PO hasil voting dibuka','Atelier Nakamura membuka PO \"Art Print Gojo Satoru — Palet Biru Malam\" dari voting \"Art print Gojo — pilih palet warnanya\". Ikut PO sebelum ditutup!','design_poll',0,'pending','2026-12-06 22:19:57'),(69,6,56,'Pembayaran berhasil','Pembayaran untuk ORD-20261129-0001 sebesar Rp240.000 sudah kami terima. Artis akan mulai mengerjakan pesanan custom-mu.','payment',0,'sent','2026-11-29 23:19:57'),(70,3,56,'Pesanan baru masuk','Pesanan ORD-20261129-0001 (Custom) dari Rani Puspita sudah dibayar.','order',0,'sent','2026-11-29 23:19:57'),(71,6,56,'Pesanan mulai diproduksi','Status ORD-20261129-0001: Sedang diproduksi.','order',0,'sent','2026-11-30 22:19:57'),(72,1,NULL,'Laporan komunitas baru','Bagas Pratama melaporkan pesan di \"Jadwal meet-up fans di Comifuro 20\" (Penipuan). Cek di Panel admin → Komunitas.','community',0,'sent','2026-12-06 22:19:57'),(73,1,NULL,'Pengajuan penarikan dana','Hanabi Works mengajukan penarikan Rp100.000 ke BCA 123456782.','withdrawal',0,'sent','2026-11-26 22:19:57'),(74,4,NULL,'Penarikan sedang diproses','Admin sedang memproses penarikan Rp100.000.','withdrawal',0,'sent','2026-11-27 22:19:57'),(75,4,NULL,'Dana sudah ditransfer','Penarikan Rp100.000 ke BCA 123456782 sudah ditransfer. Bukti transfer ada di menu Saldo.','withdrawal',0,'sent','2026-11-28 00:19:57'),(76,1,NULL,'Pengajuan penarikan dana','Atelier Nakamura mengajukan penarikan Rp75.000 ke BCA 123456781.','withdrawal',0,'sent','2026-11-30 22:19:57'),(77,3,NULL,'Penarikan ditolak','Penarikan Rp75.000 ditolak: Nama pemilik rekening tidak sama dengan nama toko. Perbarui rekening di Akun → Toko saya lalu ajukan lagi.. Saldo sudah dikembalikan.','withdrawal',0,'sent','2026-12-01 22:19:57'),(78,1,NULL,'Pengajuan penarikan dana','Kirara Studio mengajukan penarikan Rp150.000 ke BCA 123456780.','withdrawal',0,'sent','2026-12-06 22:19:57'),(79,5,41,'Pesanan gagal','ORD-20261206-0001: Pesanan hangus karena tidak dibayar dalam 24 jam.','payment',0,'sent','2026-12-08 06:39:35'),(80,5,46,'Pengambilan hangus','ORD-20261203-0001 tidak diambil sampai event berakhir. Sesuai ketentuan, pesanan hangus.','event_pickup',0,'sent','2026-12-08 06:39:42'),(81,2,46,'Pesanan tidak diambil','ORD-20261203-0001 tidak diambil sampai event berakhir. Dana pesanan masuk ke saldo tersedia.','event_pickup',0,'sent','2026-12-08 06:39:42'),(82,7,47,'Pengambilan hangus','ORD-20261203-0002 tidak diambil sampai event berakhir. Sesuai ketentuan, pesanan hangus.','event_pickup',0,'sent','2026-12-08 06:39:42'),(83,2,47,'Pesanan tidak diambil','ORD-20261203-0002 tidak diambil sampai event berakhir. Dana pesanan masuk ke saldo tersedia.','event_pickup',0,'sent','2026-12-08 06:39:42'),(84,2,NULL,'Penarikan sedang diproses','Admin sedang memproses penarikan Rp150.000.','withdrawal',0,'sent','2026-12-08 06:43:44'),(85,2,NULL,'Dana sudah ditransfer','Penarikan Rp150.000 ke BCA 123456780 sudah ditransfer. Bukti transfer ada di menu Saldo.','withdrawal',0,'sent','2026-12-08 06:44:12'),(86,5,57,'DP berhasil','DP untuk ORD-20261208-0001 sebesar Rp134.000 sudah kami terima. Produksi dimulai setelah PO ditutup dan target minimum tercapai.','payment',0,'sent','2026-12-08 06:51:20'),(87,2,57,'Pesanan baru masuk','Pesanan ORD-20261208-0001 (Pre-order) dari Devina W. sudah dibayar (DP).','order',0,'sent','2026-12-08 06:51:20'),(88,5,57,'Refund menunggu proses admin','Refund Rp134.000 untuk ORD-20261208-0001 menunggu rekening dan batas 3 hari kerja sejak tiap pembayaran berhasil.','payment',0,'sent','2026-12-08 06:54:29'),(89,5,57,'PO dibatalkan — target tidak tercapai','PO Plushie Furina hanya 1/15 pcs. Pesanan ORD-20261208-0001 dibatalkan dan refund diproses.','order',0,'sent','2026-12-08 06:54:29'),(90,2,NULL,'PO tidak mencapai target','PO Plushie Furina hanya 1/15 pcs — batch dibatalkan dan semua refund pembeli diproses.','order',0,'sent','2026-12-08 06:54:29'),(91,1,NULL,'Rekening refund dikirim','Pembeli mengirim rekening untuk refund ORD-20261208-0001. Periksa pada menu refund admin.','payment',0,'sent','2026-12-08 06:55:28'),(92,2,NULL,'Permintaan custom baru','Ada permintaan custom \"Gojo\" (1 pcs). Beri penawaran di Studio → Custom.','custom',0,'pending','2026-12-08 06:57:48'),(93,3,NULL,'Permintaan custom baru','Ada permintaan custom \"Gojo\" (1 pcs). Beri penawaran di Studio → Custom.','custom',0,'pending','2026-12-08 06:57:48'),(94,4,NULL,'Permintaan custom baru','Ada permintaan custom \"Gojo\" (1 pcs). Beri penawaran di Studio → Custom.','custom',0,'pending','2026-12-08 06:57:48'),(95,5,NULL,'Penawaran custom baru','Kirara Studio menawar \"Gojo\" seharga Rp110.000 (estimasi selesai 2026-12-23 WIB).','custom',0,'sent','2026-12-08 06:58:21'),(96,5,NULL,'Penawaran custom diperbarui','Kirara Studio mengubah penawaran \"Gojo\" menjadi Rp110.000 (estimasi selesai 2026-12-09 WIB).','custom',0,'sent','2026-12-08 06:58:46'),(97,2,NULL,'Penawaran custom ditolak','Pembeli menolak penawaranmu untuk \"Gojo\".','custom',0,'pending','2026-12-08 06:58:52'),(98,2,NULL,'Permintaan custom baru','Ada permintaan custom \"A\" (1 pcs). Beri penawaran di Studio → Custom.','custom',0,'pending','2026-12-08 06:59:13'),(99,3,NULL,'Permintaan custom baru','Ada permintaan custom \"A\" (1 pcs). Beri penawaran di Studio → Custom.','custom',0,'pending','2026-12-08 06:59:13'),(100,4,NULL,'Permintaan custom baru','Ada permintaan custom \"A\" (1 pcs). Beri penawaran di Studio → Custom.','custom',0,'pending','2026-12-08 06:59:13'),(101,2,NULL,'Permintaan custom baru','Ada permintaan custom \"aaaaaaa\" (1 pcs). Beri penawaran di Studio → Custom.','custom',0,'pending','2026-12-08 07:00:50'),(102,3,NULL,'Permintaan custom baru','Ada permintaan custom \"aaaaaaa\" (1 pcs). Beri penawaran di Studio → Custom.','custom',0,'pending','2026-12-08 07:00:50'),(103,4,NULL,'Permintaan custom baru','Ada permintaan custom \"aaaaaaa\" (1 pcs). Beri penawaran di Studio → Custom.','custom',0,'pending','2026-12-08 07:00:50'),(104,5,NULL,'Penawaran custom baru','Kirara Studio menawar \"aaaaaaa\" seharga Rp100.000 (estimasi selesai 2026-12-09 WIB).','custom',0,'sent','2026-12-08 07:01:22'),(105,5,58,'Pembayaran berhasil','Pembayaran untuk ORD-20261208-0002 sebesar Rp114.000 sudah kami terima. Artis akan mulai mengerjakan pesanan custom-mu.','payment',0,'sent','2026-12-08 07:01:55'),(106,2,58,'Pesanan baru masuk','Pesanan ORD-20261208-0002 (Custom) dari Devina W. sudah dibayar.','order',0,'sent','2026-12-08 07:01:55'),(107,5,58,'Pesanan menunggu produksi','Status ORD-20261208-0002: Menunggu produksi.','order',0,'sent','2026-12-08 07:02:12'),(108,5,58,'Pesanan mulai diproduksi','Status ORD-20261208-0002: Sedang diproduksi.','order',0,'sent','2026-12-08 07:02:14'),(109,5,58,'Produksi selesai','Pesanan ORD-20261208-0002 selesai diproduksi dan segera dikirim.','order',0,'sent','2026-12-08 07:02:20'),(110,5,58,'Pesanan dikirim','Pesanan ORD-20261208-0002 dikirim lewat JNE REG, resi 11234567890. Konfirmasi setelah barang diterima.','order',0,'sent','2026-12-08 07:02:31'),(111,5,58,'Pesanan selesai','Pesanan diterima pembeli: ORD-20261208-0002. Beri ulasan untuk produk & artis dalam 30 hari.','order',0,'sent','2026-12-08 07:03:57'),(112,2,58,'Pesanan selesai — dana dilepas','ORD-20261208-0002 selesai. Dana Rp109.000 (setelah admin fee Rp5.000) masuk ke saldo tersedia.','order',0,'sent','2026-12-08 07:03:57'),(113,5,NULL,'Penawaran custom diperbarui','Kirara Studio mengubah penawaran \"Furina & Neuvillette (couple)\" menjadi Rp280.000 (estimasi selesai 2026-12-22 WIB).','custom',0,'sent','2026-12-08 07:04:39'),(114,3,NULL,'Penawaran custom tidak dipilih','Pembeli memilih penawaran artis lain untuk permintaan \"Furina & Neuvillette (couple)\".','custom',0,'sent','2026-12-08 07:04:53'),(115,5,59,'DP berhasil','DP untuk ORD-20261208-0003 sebesar Rp174.000 sudah kami terima. Artis akan mulai mengerjakan pesanan custom-mu.','payment',0,'sent','2026-12-08 07:05:17'),(116,2,59,'Pesanan baru masuk','Pesanan ORD-20261208-0003 (Custom) dari Devina W. sudah dibayar (DP).','order',0,'sent','2026-12-08 07:05:17'),(117,5,59,'Pesanan menunggu produksi','Status ORD-20261208-0003: Menunggu produksi.','order',0,'sent','2026-12-08 07:05:55'),(118,5,59,'Pesanan mulai diproduksi','Status ORD-20261208-0003: Sedang diproduksi.','order',0,'sent','2026-12-08 07:05:57'),(119,5,59,'Tagihan pelunasan terbit','Produksi ORD-20261208-0003 selesai. Lunasi sisa Rp120.000 paling lambat 22 Des 2026 14:06 WIB. Lewat tenggat, pesanan gagal dan DP hangus.','po_settlement',0,'sent','2026-12-08 07:06:05'),(120,5,59,'Pelunasan berhasil','Pelunasan ORD-20261208-0003 sebesar Rp120.000 diterima. Artis akan segera mengirim pesananmu.','po_settlement',0,'sent','2026-12-08 07:06:35'),(121,2,59,'Pesanan sudah lunas — siap dikirim','Pembeli melunasi ORD-20261208-0003. Kirim paling lambat 22 Des 2026.','po_settlement',0,'sent','2026-12-08 07:06:35'),(122,5,59,'Pesanan dikirim','Pesanan ORD-20261208-0003 dikirim lewat JNE REG, resi 12345. Konfirmasi setelah barang diterima.','order',0,'sent','2026-12-08 07:07:11'),(123,5,59,'Pesanan selesai','Pesanan diterima pembeli: ORD-20261208-0003. Beri ulasan untuk produk & artis dalam 30 hari.','order',0,'sent','2026-12-08 07:07:36'),(124,2,59,'Pesanan selesai — dana dilepas','ORD-20261208-0003 selesai. Dana Rp280.000 (setelah admin fee Rp14.000) masuk ke saldo tersedia.','order',0,'sent','2026-12-08 07:07:36'),(125,5,60,'Pesanan gagal','ORD-20261208-0004: Pesanan hangus karena tidak dibayar dalam 24 jam.','payment',0,'sent','2026-12-08 07:11:28'),(126,5,61,'Pembayaran berhasil','Pembayaran untuk ORD-20261208-0005 sebesar Rp99.000 sudah kami terima. Produksi dimulai setelah PO ditutup dan target minimum tercapai.','payment',0,'sent','2026-12-08 07:14:37'),(127,3,61,'Pesanan baru masuk','Pesanan ORD-20261208-0005 (Pre-order) dari Devina W. sudah dibayar.','order',1,'sent','2026-12-08 07:14:37'),(128,5,61,'Refund menunggu proses admin','Refund Rp99.000 untuk ORD-20261208-0005 menunggu rekening dan batas 3 hari kerja sejak tiap pembayaran berhasil.','payment',0,'sent','2026-12-08 07:15:08'),(129,5,61,'PO dibatalkan — target tidak tercapai','PO Art Print Gojo Satoru — Palet Biru Malam hanya 1/10 pcs. Pesanan ORD-20261208-0005 dibatalkan dan refund diproses.','order',0,'sent','2026-12-08 07:15:08'),(130,3,NULL,'PO tidak mencapai target','PO Art Print Gojo Satoru — Palet Biru Malam hanya 1/10 pcs — batch dibatalkan dan semua refund pembeli diproses.','order',0,'sent','2026-12-08 07:15:08'),(131,5,62,'Pembayaran berhasil','Pembayaran untuk ORD-20261208-0006 sebesar Rp55.000 sudah kami terima. Produksi dimulai setelah PO ditutup dan target minimum tercapai.','payment',0,'sent','2026-12-08 07:16:49'),(132,3,62,'Pesanan baru masuk','Pesanan ORD-20261208-0006 (Pre-order) dari Devina W. sudah dibayar.','order',0,'sent','2026-12-08 07:16:49'),(133,5,63,'DP berhasil','DP untuk ORD-20261208-0007 sebesar Rp30.000 sudah kami terima. Produksi dimulai setelah PO ditutup dan target minimum tercapai.','payment',0,'sent','2026-12-08 07:18:00'),(134,3,63,'Pesanan baru masuk','Pesanan ORD-20261208-0007 (Pre-order) dari Devina W. sudah dibayar (DP).','order',0,'sent','2026-12-08 07:18:00'),(135,5,62,'PO ditutup — target tercapai','PO Furina ditutup dengan 2 pcs. Pesanan ORD-20261208-0006 masuk antrean produksi.','order',0,'sent','2026-12-08 07:18:19'),(136,5,63,'PO ditutup — target tercapai','PO Furina ditutup dengan 2 pcs. Pesanan ORD-20261208-0007 masuk antrean produksi.','order',0,'sent','2026-12-08 07:18:19'),(137,3,NULL,'PO ditutup — siap produksi','PO Furina ditutup: 2 pcs. Mulai produksi dari menu Batch PO.','order',0,'sent','2026-12-08 07:18:19'),(138,5,62,'Pesanan mulai diproduksi','Status ORD-20261208-0006: Sedang diproduksi.','order',0,'sent','2026-12-08 07:18:29'),(139,5,62,'Produksi selesai','Pesanan ORD-20261208-0006 selesai diproduksi dan segera dikirim.','order',0,'sent','2026-12-08 07:18:32'),(140,5,63,'Tagihan pelunasan terbit','Produksi ORD-20261208-0007 selesai. Lunasi sisa Rp25.000 paling lambat 22 Des 2026 14:18 WIB. Lewat tenggat, pesanan gagal dan DP hangus.','po_settlement',0,'sent','2026-12-08 07:18:46'),(141,5,62,'Refund menunggu proses admin','Refund Rp55.000 untuk ORD-20261208-0006 menunggu rekening dan batas 3 hari kerja sejak tiap pembayaran berhasil.','payment',0,'sent','2026-12-08 07:19:39'),(142,3,62,'Pesanan batal otomatis','ORD-20261208-0006 dibatalkan sistem: Artis tidak mengirim pesanan sampai tenggat 14 hari. Refund pembeli diproses dan rating tokomu terkena penalti.','cancellation',0,'sent','2026-12-08 07:19:39'),(143,5,62,'Pesanan dibatalkan otomatis','ORD-20261208-0006 dibatalkan karena artis tidak menyerahkan barang tepat waktu. Refund penuh diproses.','cancellation',0,'sent','2026-12-08 07:19:39'),(144,5,63,'Pesanan gagal — DP hangus','Pelunasan ORD-20261208-0007 tidak dibayar sampai tenggat. Pesanan gagal dan DP menjadi milik artis.','po_settlement',0,'sent','2026-12-08 07:23:19'),(145,3,63,'Pembeli tidak melunasi — DP jadi milikmu','ORD-20261208-0007 gagal karena lewat tenggat pelunasan. DP Rp30.000 masuk ke saldo tersedia.','po_settlement',0,'sent','2026-12-08 07:23:19'),(146,5,NULL,'Artis membuka booth','Atelier Nakamura membuka booth di Indonesia Comic Con 2026 (07 Des – 28 Des 2026). Lihat informasi event di Miseku.','order',0,'pending','2026-12-08 07:25:57'),(147,6,NULL,'Artis membuka booth','Atelier Nakamura membuka booth di Indonesia Comic Con 2026 (07 Des – 28 Des 2026). Lihat informasi event di Miseku.','order',0,'pending','2026-12-08 07:25:57'),(148,7,NULL,'Artis membuka booth','Atelier Nakamura membuka booth di Indonesia Comic Con 2026 (07 Des – 28 Des 2026). Lihat informasi event di Miseku.','order',0,'pending','2026-12-08 07:25:57'),(149,8,NULL,'Artis membuka booth','Atelier Nakamura membuka booth di Indonesia Comic Con 2026 (07 Des – 28 Des 2026). Lihat informasi event di Miseku.','order',0,'pending','2026-12-08 07:25:57'),(150,9,NULL,'Artis membuka booth','Atelier Nakamura membuka booth di Indonesia Comic Con 2026 (07 Des – 28 Des 2026). Lihat informasi event di Miseku.','order',0,'pending','2026-12-08 07:25:57'),(151,11,NULL,'Artis membuka booth','Atelier Nakamura membuka booth di Indonesia Comic Con 2026 (07 Des – 28 Des 2026). Lihat informasi event di Miseku.','order',0,'pending','2026-12-08 07:25:57'),(152,12,NULL,'Artis membuka booth','Atelier Nakamura membuka booth di Indonesia Comic Con 2026 (07 Des – 28 Des 2026). Lihat informasi event di Miseku.','order',0,'pending','2026-12-08 07:25:57'),(153,5,64,'Pembayaran berhasil','Pembayaran untuk ORD-20261208-0008 sebesar Rp38.000 sudah kami terima. Tunggu info pengambilan di booth.','payment',0,'sent','2026-12-08 07:26:27'),(154,3,64,'Pesanan baru masuk','Pesanan ORD-20261208-0008 (Ready stock) dari Devina W. sudah dibayar.','order',0,'sent','2026-12-08 07:26:27'),(155,5,64,'Pesanan siap diambil di booth','Ambil ORD-20261208-0008 di Indonesia Comic Con 2026 (JCC Senayan, Jakarta), booth B-12, 07 Des – 28 Des 2026, jam 10:00-21:00, hari ke-1, 2, 3, 4, 5, 6, 7. Tunjukkan QR di halaman pesanan.','event_pickup',0,'sent','2026-12-08 07:26:39'),(156,5,64,'Pesanan selesai','Pesanan diambil di booth: ORD-20261208-0008. Beri ulasan untuk produk & artis dalam 30 hari.','order',0,'sent','2026-12-08 07:27:20'),(157,3,64,'Pesanan selesai — dana dilepas','ORD-20261208-0008 selesai. Dana Rp36.100 (setelah admin fee Rp1.900) masuk ke saldo tersedia.','order',0,'sent','2026-12-08 07:27:20'),(158,3,NULL,'Usulan karakter disetujui','Usulan karakter Aki disetujui oleh admin.','attribute',0,'sent','2026-12-08 07:29:03'),(159,3,NULL,'Usulan jenis merchandise disetujui','Usulan jenis merchandise Acrylic Stand disetujui oleh admin.','attribute',0,'sent','2026-12-08 07:29:05'),(160,3,NULL,'Voting kamu selesai','Voting \"A\" selesai tanpa suara. Tidak ada pemenang dan PO pemenang tidak dapat dibuka.','design_poll',0,'sent','2026-12-08 07:31:10'),(161,5,NULL,'Voting desain dibuka','Voting \"AA\" dari Atelier Nakamura sudah dibuka. Pilih desain favoritmu!','design_poll',0,'pending','2026-12-08 07:32:35'),(162,3,NULL,'Voting kamu selesai','Voting \"AA\" selesai. Pemenang: A (1 suara). Buka PO desain pemenang dari Studio → Voting.','design_poll',0,'sent','2026-12-08 07:33:38'),(163,5,NULL,'Hasil voting desain','Voting \"AA\" dari Atelier Nakamura selesai. Desain pemenang: A. Pantau PO-nya!','design_poll',0,'pending','2026-12-08 07:33:38'),(164,3,NULL,'Voting kamu selesai','Voting \"AAA\" selesai tanpa suara. Tidak ada pemenang dan PO pemenang tidak dapat dibuka.','design_poll',0,'sent','2026-12-08 07:34:04'),(165,5,50,'Pengingat pelunasan (H-11)','Sisa pembayaran ORD-20261111-0037 Rp75.000 jatuh tempo 19 Des 2026 05:19 WIB. Lewat tenggat, pesanan gagal dan DP hangus.','po_settlement',1,'sent','2026-12-08 08:01:20'),(166,3,42,'Pengingat kirim pesanan (H-12)','ORD-20261205-0001 wajib dikirim paling lambat 20 Des 2026 05:19 WIB. Lewat tenggat, pesanan batal otomatis dan refund pembeli diproses.','order',0,'sent','2026-12-08 08:01:20'),(167,2,48,'Pengingat kirim pesanan (H-12)','ORD-20261205-0002 wajib dikirim paling lambat 20 Des 2026 05:19 WIB. Lewat tenggat, pesanan batal otomatis dan refund pembeli diproses.','order',0,'sent','2026-12-08 08:01:20'),(168,2,52,'Pengingat kirim pesanan (H-11)','ORD-20261113-0039 wajib dikirim paling lambat 19 Des 2026 05:19 WIB. Lewat tenggat, pesanan batal otomatis dan refund pembeli diproses.','order',0,'sent','2026-12-08 08:01:20'),(169,1,NULL,'Rekening refund dikirim','Pembeli mengirim rekening untuk refund ORD-20261122-0001. Periksa pada menu refund admin.','payment',0,'sent','2026-12-08 08:23:33'),(170,11,54,'Refund manual sudah ditransfer','Admin sudah mentransfer refund Rp89.500 untuk ORD-20261122-0001. Bukti transfer bisa dilihat di detail pesanan.','payment',0,'sent','2026-12-08 08:23:41'),(171,1,NULL,'Pengajuan toko artis','Devina W. mengajukan toko Dev. Periksa identitas dan akun media sosial di Admin → Pengguna.','order',0,'sent','2026-12-08 08:25:57'),(172,5,NULL,'Pengajuan toko disetujui','Toko disetujui dan Studio artis sudah dapat digunakan.','order',0,'sent','2026-12-08 08:26:34');
/*!40000 ALTER TABLE `track_transaksi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user`
--

DROP TABLE IF EXISTS `user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `role` enum('admin','artist','buyer') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'buyer',
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `rating_as_buyer` decimal(3,2) NOT NULL DEFAULT 0.00,
  `rating_count_as_buyer` int(10) unsigned NOT NULL DEFAULT 0,
  `theming_mode` enum('auto','manual','off') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'auto',
  `active_theming_id` bigint(20) unsigned DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_user_email` (`email`),
  KEY `idx_user_role` (`role`),
  KEY `idx_user_active_theming` (`active_theming_id`),
  CONSTRAINT `fk_user_active_theming` FOREIGN KEY (`active_theming_id`) REFERENCES `fandom_theming` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user`
--

LOCK TABLES `user` WRITE;
/*!40000 ALTER TABLE `user` DISABLE KEYS */;
INSERT INTO `user` VALUES (1,'Admin Miseku','admin@miseku.test','$2y$12$Fw4Fdpu.Yhz6u0UEKDIc4e1nyI/zvPqzwec0VTjcmpDnx3XgfGxbW',NULL,'admin',1,0.00,0,'auto',NULL,'2026-12-06 22:19:54','2026-12-06 22:19:54'),(2,'Kirara Studio','kirara@miseku.test','$2y$12$XC9nDx/dFyBQ5NpUJlXvMefhZ16ZxAVPbfpdDXXx934fz5h98eJa6','081234567800','artist',1,0.00,0,'auto',NULL,'2025-10-06 22:19:54','2026-12-06 22:19:54'),(3,'Atelier Nakamura','nakamura@miseku.test','$2y$12$YygYRAJsJ89lc60YaLvj..OgWCxsYPKGBFrkC7z9K8iX8uNozG4fS','081234567801','artist',1,0.00,0,'auto',NULL,'2026-01-06 22:19:54','2026-12-06 22:19:54'),(4,'Hanabi Works','hanabi@miseku.test','$2y$12$qysKoXYBHAIeFGB/g/dUqeoxrScYumaOvSGBBbkKQHVrcZby52IMi','081234567802','artist',1,0.00,0,'auto',NULL,'2026-04-06 22:19:54','2026-12-06 22:19:55'),(5,'Devina W.','buyer1@miseku.test','$2y$12$/4iTgd0DvmuZjG8E8U1Q.OiAhSu6Tp9dzX.glgifmarjxqMyehyMi','087654323456789','artist',1,4.30,2,'auto',NULL,'2026-02-06 22:19:55','2026-12-08 08:26:34'),(6,'Rani Puspita','buyer2@miseku.test','$2y$12$CGxq8ThTOmkwGMT4IN8eZ.HwPi2L3IjacZ2hYVxHKxuN/1lXAZvzq',NULL,'buyer',1,4.00,1,'manual',5,'2026-02-13 22:19:55','2026-12-06 22:19:57'),(7,'Bagas Pratama','buyer3@miseku.test','$2y$12$izp4HdsxNvOlXsu9FWNnl.Yaa4mPhr7j9BtN.rdxQ7SNLQeBbRUZ6',NULL,'buyer',1,4.50,2,'off',NULL,'2026-02-20 22:19:55','2026-12-06 22:19:57'),(8,'Nadia Salsabila','buyer4@miseku.test','$2y$12$uSpfTeqw6zqYRUDKSWR.iOYs2mluYN5vHLX8gXAiW.bFkCTTCLgBK',NULL,'buyer',1,4.50,2,'auto',NULL,'2026-02-27 22:19:55','2026-12-06 22:19:57'),(9,'Ilham Kurniawan','buyer5@miseku.test','$2y$12$GtBVx3gjfxjoeJK0GfCv.eaVNuw9m4OVk8TueRQEw9z35Zpi26Mne',NULL,'buyer',1,5.00,1,'auto',NULL,'2026-03-06 22:19:56','2026-12-06 22:19:57'),(10,'Cindy Halim','buyer6@miseku.test','$2y$12$kn7I1pu2AeVqlm7ranwXU.Rqzpd8HSfA/ubl0a9PSKAhtxO8/Eb2e',NULL,'buyer',1,5.00,2,'auto',NULL,'2026-03-13 22:19:56','2026-12-06 22:19:57'),(11,'Yoga Mahendra','buyer7@miseku.test','$2y$12$qxH6Sx.j7t8e4YmNMk3eIu0wfw9tIIKG0sZ6cdqVRGXvqxE9ers72',NULL,'buyer',1,5.00,2,'auto',NULL,'2026-03-20 22:19:56','2026-12-06 22:19:57'),(12,'Sarah Anindya','buyer8@miseku.test','$2y$12$.Bi69rSALivx5G8HkruROOlR/pSLOxu.zSiW.YbglLRs5F15ELI7C',NULL,'buyer',1,5.00,1,'auto',NULL,'2026-03-27 22:19:56','2026-12-06 22:19:57');
/*!40000 ALTER TABLE `user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_moderation_log`
--

DROP TABLE IF EXISTS `user_moderation_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_moderation_log` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned NOT NULL,
  `admin_id` bigint(20) unsigned DEFAULT NULL,
  `action` enum('deactivated','reactivated') COLLATE utf8mb4_unicode_ci NOT NULL,
  `reason` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_moderation_user` (`user_id`,`id`),
  KEY `idx_moderation_admin` (`admin_id`),
  CONSTRAINT `fk_moderation_admin` FOREIGN KEY (`admin_id`) REFERENCES `user` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_moderation_user` FOREIGN KEY (`user_id`) REFERENCES `user` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_moderation_log`
--

LOCK TABLES `user_moderation_log` WRITE;
/*!40000 ALTER TABLE `user_moderation_log` DISABLE KEYS */;
/*!40000 ALTER TABLE `user_moderation_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `withdrawal`
--

DROP TABLE IF EXISTS `withdrawal`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `withdrawal` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `artist_profile_id` bigint(20) unsigned NOT NULL,
  `amount` decimal(14,2) NOT NULL,
  `bank_name` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `bank_account_number` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL,
  `withdrawal_status` enum('submitted','processing','completed','rejected') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'submitted',
  `processed_by` bigint(20) unsigned DEFAULT NULL,
  `rejection_reason` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'alasan admin menolak penarikan (dilihat artis)',
  `requested_at` datetime NOT NULL DEFAULT current_timestamp(),
  `processed_at` datetime DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_withdrawal_artist` (`artist_profile_id`,`withdrawal_status`),
  KEY `idx_withdrawal_admin` (`processed_by`),
  CONSTRAINT `fk_withdrawal_admin` FOREIGN KEY (`processed_by`) REFERENCES `user` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_withdrawal_artist` FOREIGN KEY (`artist_profile_id`) REFERENCES `artist_profile` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `withdrawal`
--

LOCK TABLES `withdrawal` WRITE;
/*!40000 ALTER TABLE `withdrawal` DISABLE KEYS */;
INSERT INTO `withdrawal` VALUES (1,3,100000.00,'BCA','123456782','completed',1,NULL,'2026-11-26 22:19:57','2026-11-28 00:19:57','2026-11-28 00:19:57'),(2,2,75000.00,'BCA','123456781','rejected',1,'Nama pemilik rekening tidak sama dengan nama toko. Perbarui rekening di Akun → Toko saya lalu ajukan lagi.','2026-11-30 22:19:57','2026-12-01 22:19:57','2026-12-01 22:19:57'),(3,1,150000.00,'BCA','123456780','completed',1,NULL,'2026-12-06 22:19:57','2026-12-08 06:44:12','2026-12-08 06:44:12');
/*!40000 ALTER TABLE `withdrawal` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-08 15:28:44
