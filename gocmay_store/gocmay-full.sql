-- MySQL dump 10.13  Distrib 8.4.13, for Linux (x86_64)
--
-- Host: localhost    Database: gocmay
-- ------------------------------------------------------
-- Server version	8.4.13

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
-- Table structure for table `order_items`
--

DROP TABLE IF EXISTS `order_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_items` (
  `id` int NOT NULL AUTO_INCREMENT,
  `order_id` varchar(32) NOT NULL,
  `product_id` int NOT NULL,
  `name` varchar(255) NOT NULL,
  `image` varchar(500) NOT NULL,
  `price` bigint NOT NULL,
  `quantity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `order_id` (`order_id`),
  KEY `product_id` (`product_id`),
  CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_items`
--

LOCK TABLES `order_items` WRITE;
/*!40000 ALTER TABLE `order_items` DISABLE KEYS */;
INSERT INTO `order_items` VALUES (1,'GM-C69EC90DA55C',3,'Tripod quay video','/images/tripod_quay_video.png',1500000,1),(2,'GM-C69EC90DA55C',5,'Sạc dự phòng màu đen','/images/sac_du_phong_den.png',490000,1),(3,'GM-F2DC95E6A1D4',9,'Máy ảnh Mirrorless','/images/may_anh_mirrorless.png',19000000,1),(4,'GM-F2DC95E6A1D4',16,'Máy quay Pocket Insta360','/images/pocket instal360.png',8000000,1),(5,'GM-8C3013E710C7',2,'Tripod mini để bàn','/images/tripod_mini_de_ban.png',290000,1),(6,'GM-66F170824C5A',2,'Tripod mini để bàn','/images/tripod_mini_de_ban.png',290000,1);
/*!40000 ALTER TABLE `order_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `id` varchar(32) NOT NULL,
  `user_id` varchar(36) NOT NULL,
  `customer_name` varchar(80) NOT NULL,
  `phone` varchar(20) NOT NULL,
  `address` varchar(300) NOT NULL,
  `note` text NOT NULL,
  `total` bigint NOT NULL,
  `status` varchar(50) NOT NULL DEFAULT 'Mi to',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES ('GM-66F170824C5A','58acb95a-ce8d-48bf-b1fa-3811e613465d','Quang','002939030200220','87 Nguyển Rãu ,xã ngãi giao','',290000,'Mi to','2026-12-14 04:40:31'),('GM-8C3013E710C7','58acb95a-ce8d-48bf-b1fa-3811e613465d','Quang','012234455','Phường thắng tam.Thành phố hô','',290000,'Mi to','2026-12-14 04:29:04'),('GM-C69EC90DA55C','a5e8377d-7c45-4eff-bbc8-e1b4f1e018f8','Quantran','0398226011','Bình Tân,P.An Lạc,Bình Tân','',1990000,'Mi to','2026-11-17 05:08:10'),('GM-F2DC95E6A1D4','a5e8377d-7c45-4eff-bbc8-e1b4f1e018f8','Thư Trần','01639550372','87 Nguyễn Trãi,Châu đức','Cho kiểm tra hàng',27000000,'Mi to','2026-11-23 05:20:10');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `id` int NOT NULL,
  `name` varchar(255) NOT NULL,
  `category` varchar(100) NOT NULL,
  `description` text NOT NULL,
  `price` bigint NOT NULL,
  `image` varchar(500) NOT NULL,
  `label` varchar(255) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (1,'Tripod du lịch','tripod','Chân máy gọn gàng cho những chuyến đi và góc chụp linh hoạt.',890000,'/images/Tripoddulich.png','Dễ mang theo'),(2,'Tripod mini để bàn','tripod','Một người bạn nhỏ cho góc làm việc, học tập và sáng tạo.',290000,'/images/tripod_mini_de_ban.png','Nhỏ gọn'),(3,'Tripod quay video','tripod','Chân máy dáng vững chắc, phù hợp làm mẫu cho góc quay.',1500000,'/images/tripod_quay_video.png','Góc quay'),(4,'Sạc dự phòng màu bạc','sac-du-phong','Thiết kế màu bạc gọn gàng, đồng hành cùng các thiết bị.',590000,'/images/sac_du_phong_bac.png','Thiết kế bạc'),(5,'Sạc dự phòng màu đen','sac-du-phong','Thiết kế màu đen tối giản cho những ngày di chuyển.',490000,'/images/sac_du_phong_den.png','Tối giản'),(6,'Sạc dự phòng màu trắng','sac-du-phong','Một lựa chọn sáng màu và tinh gọn cho mỗi hành trình.',390000,'/images/sac_du_phong_trang.png','Mỏng nhẹ'),(7,'Máy ảnh Compact','may-anh','Máy ảnh nhỏ gọn cho những khoảnh khắc thường ngày.',12000000,'/images/may_anh_compact.png','Nhỏ gọn'),(8,'Máy ảnh DSLR','may-anh','Máy ảnh DSLR cho những góc chụp sáng tạo.',13000000,'/images/may_anh_DSLR.png','Sáng tạo'),(9,'Máy ảnh Mirrorless','may-anh','Máy ảnh mirrorless cho hành trình của bạn.',19000000,'/images/may_anh_mirrorless.png','Linh hoạt'),(10,'Máy quay Pocket 2','pocket','Máy quay nhỏ gọn cho những chuyến đi.',1000000,'/images/pocket 2.webp','Nhỏ gọn'),(11,'Tripod mới','tripod','Chân máy hỗ trợ chụp ảnh và quay video.',650000,'/images/Tripodnew.webp','Mẫu mới'),(12,'Sạc dự phòng mới','sac-du-phong','Sạc dự phòng tiện lợi cho mọi hành trình.',450000,'/images/sac_du_phong_new.webp','Mẫu mới'),(13,'Máy ảnh Powershot','may-anh','Máy ảnh Powershot cho hành trình của bạn.',35000000,'/images/may_anh_new.jpg','Linh hoạt'),(14,'Máy quay Pocket 4P','pocket','Máy quay dành cho những góc quay sáng tạo.',3000000,'/images/Pocket 4P.png','Sáng tạo'),(16,'Máy quay Pocket Insta360','pocket','Máy quay nhỏ gọn cho các hoạt động hằng ngày.',8000000,'/images/pocket 360.png','Linh hoạt'),(17,'Máy quay Pocket','pocket','Máy quay tiện lợi để mang theo.',5000000,'/images/Pocket_den.png','Tiện lợi');
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sessions` (
  `token_hash` char(64) NOT NULL,
  `user_id` varchar(36) NOT NULL,
  `expires_at` bigint NOT NULL,
  PRIMARY KEY (`token_hash`),
  KEY `user_id` (`user_id`),
  CONSTRAINT `sessions_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sessions`
--

LOCK TABLES `sessions` WRITE;
/*!40000 ALTER TABLE `sessions` DISABLE KEYS */;
INSERT INTO `sessions` VALUES ('f46067a6c1d828f1ff27ec32d4fc1720cef75fe76d7f34ae575c99623e5d3119','a5e8377d-7c45-4eff-bbc8-e1b4f1e018f8',1795496880006);
/*!40000 ALTER TABLE `sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` varchar(36) NOT NULL,
  `name` varchar(80) NOT NULL,
  `email` varchar(254) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES ('58acb95a-ce8d-48bf-b1fa-3811e613465d','Quang','quangtechwork@gmail.com','4bfc8c0c5d7eee17185297c74547981c:08fdf89093bb0b3cef205b7547957430b352961c26bd9ed1d2a58d1b220ffe00287c159cdffeb4b5f8cd3f7a3176293798c2f935f415937dd3e8f0dc76fd09f1','2026-12-14 04:27:52'),('a5e8377d-7c45-4eff-bbc8-e1b4f1e018f8','Quantran','ongbaram@gmail.com','00d15333140678db5c8ba8232fab0720:f6f1e37bf9cbc0d38db7b585dd9bcdabe50b84a5ad2e5a1388f4c2955563eaa698a0b367e0fcc194f56b8c1e00a1a9fe4337f2638485e5162197f17ee972ef0a','2026-11-17 05:07:59'),('fdd8119b-0e21-4a71-858a-cf07d0890f05','Caohang123','hangphuxuan@gmail.com','b00c87bd44a704fb0dfd9ba3ff2c8d90:5515e1f8b004db04caf63622a73ae76d971f62d118889127676378f8523b920a55b8f7a9b0d2d9cd44133b85fd0906148a1fdb9f244bc4727b9c322e9658abdf','2026-11-02 04:35:05');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'gocmay'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-28  4:48:55
