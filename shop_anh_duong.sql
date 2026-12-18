-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: localhost    Database: shop_db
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
-- Current Database: `shop_db`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `shop_db` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `shop_db`;

--
-- Table structure for table `accounts_address`
--

DROP TABLE IF EXISTS `accounts_address`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `accounts_address` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `full_name` varchar(100) NOT NULL,
  `phone` varchar(15) NOT NULL,
  `province` varchar(100) NOT NULL,
  `district` varchar(100) NOT NULL,
  `ward` varchar(100) NOT NULL,
  `street` longtext NOT NULL,
  `is_default` tinyint(1) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `user_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `accounts_address_user_id_c8c74ddf_fk_auth_user_id` (`user_id`),
  CONSTRAINT `accounts_address_user_id_c8c74ddf_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `accounts_address`
--

LOCK TABLES `accounts_address` WRITE;
/*!40000 ALTER TABLE `accounts_address` DISABLE KEYS */;
/*!40000 ALTER TABLE `accounts_address` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `accounts_userprofile`
--

DROP TABLE IF EXISTS `accounts_userprofile`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `accounts_userprofile` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `phone` varchar(15) DEFAULT NULL,
  `gender` varchar(1) DEFAULT NULL,
  `date_of_birth` date DEFAULT NULL,
  `avatar` varchar(100) DEFAULT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `user_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_id` (`user_id`),
  CONSTRAINT `accounts_userprofile_user_id_92240672_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `accounts_userprofile`
--

LOCK TABLES `accounts_userprofile` WRITE;
/*!40000 ALTER TABLE `accounts_userprofile` DISABLE KEYS */;
INSERT INTO `accounts_userprofile` VALUES (1,NULL,NULL,NULL,'','2026-12-11 17:35:12.652528','2026-12-11 17:35:12.652528',1);
/*!40000 ALTER TABLE `accounts_userprofile` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_group`
--

DROP TABLE IF EXISTS `auth_group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_group` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_group`
--

LOCK TABLES `auth_group` WRITE;
/*!40000 ALTER TABLE `auth_group` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_group` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_group_permissions`
--

DROP TABLE IF EXISTS `auth_group_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_group_permissions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `group_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_group_permissions`
--

LOCK TABLES `auth_group_permissions` WRITE;
/*!40000 ALTER TABLE `auth_group_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_group_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_permission`
--

DROP TABLE IF EXISTS `auth_permission`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_permission` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `content_type_id` int NOT NULL,
  `codename` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`),
  CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=89 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_permission`
--

LOCK TABLES `auth_permission` WRITE;
/*!40000 ALTER TABLE `auth_permission` DISABLE KEYS */;
INSERT INTO `auth_permission` VALUES (1,'Can add log entry',1,'add_logentry'),(2,'Can change log entry',1,'change_logentry'),(3,'Can delete log entry',1,'delete_logentry'),(4,'Can view log entry',1,'view_logentry'),(5,'Can add permission',2,'add_permission'),(6,'Can change permission',2,'change_permission'),(7,'Can delete permission',2,'delete_permission'),(8,'Can view permission',2,'view_permission'),(9,'Can add group',3,'add_group'),(10,'Can change group',3,'change_group'),(11,'Can delete group',3,'delete_group'),(12,'Can view group',3,'view_group'),(13,'Can add user',4,'add_user'),(14,'Can change user',4,'change_user'),(15,'Can delete user',4,'delete_user'),(16,'Can view user',4,'view_user'),(17,'Can add content type',5,'add_contenttype'),(18,'Can change content type',5,'change_contenttype'),(19,'Can delete content type',5,'delete_contenttype'),(20,'Can view content type',5,'view_contenttype'),(21,'Can add session',6,'add_session'),(22,'Can change session',6,'change_session'),(23,'Can delete session',6,'delete_session'),(24,'Can view session',6,'view_session'),(25,'Can add Địa chỉ',7,'add_address'),(26,'Can change Địa chỉ',7,'change_address'),(27,'Can delete Địa chỉ',7,'delete_address'),(28,'Can view Địa chỉ',7,'view_address'),(29,'Can add Hồ sơ người dùng',8,'add_userprofile'),(30,'Can change Hồ sơ người dùng',8,'change_userprofile'),(31,'Can delete Hồ sơ người dùng',8,'delete_userprofile'),(32,'Can view Hồ sơ người dùng',8,'view_userprofile'),(33,'Can add Chất liệu',9,'add_material'),(34,'Can change Chất liệu',9,'change_material'),(35,'Can delete Chất liệu',9,'delete_material'),(36,'Can view Chất liệu',9,'view_material'),(37,'Can add Danh mục',10,'add_category'),(38,'Can change Danh mục',10,'change_category'),(39,'Can delete Danh mục',10,'delete_category'),(40,'Can view Danh mục',10,'view_category'),(41,'Can add Sản phẩm',11,'add_product'),(42,'Can change Sản phẩm',11,'change_product'),(43,'Can delete Sản phẩm',11,'delete_product'),(44,'Can view Sản phẩm',11,'view_product'),(45,'Can add Hình ảnh sản phẩm',12,'add_productimage'),(46,'Can change Hình ảnh sản phẩm',12,'change_productimage'),(47,'Can delete Hình ảnh sản phẩm',12,'delete_productimage'),(48,'Can view Hình ảnh sản phẩm',12,'view_productimage'),(49,'Can add Đánh giá',13,'add_productreview'),(50,'Can change Đánh giá',13,'change_productreview'),(51,'Can delete Đánh giá',13,'delete_productreview'),(52,'Can view Đánh giá',13,'view_productreview'),(53,'Can add Size sản phẩm',14,'add_productvariant'),(54,'Can change Size sản phẩm',14,'change_productvariant'),(55,'Can delete Size sản phẩm',14,'delete_productvariant'),(56,'Can view Size sản phẩm',14,'view_productvariant'),(57,'Can add Giỏ hàng',15,'add_cart'),(58,'Can change Giỏ hàng',15,'change_cart'),(59,'Can delete Giỏ hàng',15,'delete_cart'),(60,'Can view Giỏ hàng',15,'view_cart'),(61,'Can add Sản phẩm trong giỏ',16,'add_cartitem'),(62,'Can change Sản phẩm trong giỏ',16,'change_cartitem'),(63,'Can delete Sản phẩm trong giỏ',16,'delete_cartitem'),(64,'Can view Sản phẩm trong giỏ',16,'view_cartitem'),(65,'Can add Đơn hàng',17,'add_order'),(66,'Can change Đơn hàng',17,'change_order'),(67,'Can delete Đơn hàng',17,'delete_order'),(68,'Can view Đơn hàng',17,'view_order'),(69,'Can add Chi tiết đơn hàng',18,'add_orderitem'),(70,'Can change Chi tiết đơn hàng',18,'change_orderitem'),(71,'Can delete Chi tiết đơn hàng',18,'delete_orderitem'),(72,'Can view Chi tiết đơn hàng',18,'view_orderitem'),(73,'Can add Tồn kho',19,'add_inventory'),(74,'Can change Tồn kho',19,'change_inventory'),(75,'Can delete Tồn kho',19,'delete_inventory'),(76,'Can view Tồn kho',19,'view_inventory'),(77,'Can add Giao dịch kho',20,'add_stocktransaction'),(78,'Can change Giao dịch kho',20,'change_stocktransaction'),(79,'Can delete Giao dịch kho',20,'delete_stocktransaction'),(80,'Can view Giao dịch kho',20,'view_stocktransaction'),(81,'Can add Banner',21,'add_banner'),(82,'Can change Banner',21,'change_banner'),(83,'Can delete Banner',21,'delete_banner'),(84,'Can view Banner',21,'view_banner'),(85,'Can add Mã giảm giá',22,'add_coupon'),(86,'Can change Mã giảm giá',22,'change_coupon'),(87,'Can delete Mã giảm giá',22,'delete_coupon'),(88,'Can view Mã giảm giá',22,'view_coupon');
/*!40000 ALTER TABLE `auth_permission` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_user`
--

DROP TABLE IF EXISTS `auth_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_user` (
  `id` int NOT NULL AUTO_INCREMENT,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user`
--

LOCK TABLES `auth_user` WRITE;
/*!40000 ALTER TABLE `auth_user` DISABLE KEYS */;
INSERT INTO `auth_user` VALUES (1,'pbkdf2_sha256$1000000$WWi7CCCrud0IUJVAvEgPpe$6PltmdWaRVIIuZoL3h8xnKpQULD/jpNfxQTo+vGPHP0=','2026-12-18 05:20:41.383891',1,'mian','','','',1,1,'2026-12-11 16:26:13.221160');
/*!40000 ALTER TABLE `auth_user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_user_groups`
--

DROP TABLE IF EXISTS `auth_user_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_user_groups` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `group_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`),
  CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user_groups`
--

LOCK TABLES `auth_user_groups` WRITE;
/*!40000 ALTER TABLE `auth_user_groups` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_user_groups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `auth_user_user_permissions`
--

DROP TABLE IF EXISTS `auth_user_user_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auth_user_user_permissions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` int NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`),
  CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_user_user_permissions`
--

LOCK TABLES `auth_user_user_permissions` WRITE;
/*!40000 ALTER TABLE `auth_user_user_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `auth_user_user_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cart_cart`
--

DROP TABLE IF EXISTS `cart_cart`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cart_cart` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `session_key` varchar(40) DEFAULT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `user_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_id` (`user_id`),
  CONSTRAINT `cart_cart_user_id_9b4220b9_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cart_cart`
--

LOCK TABLES `cart_cart` WRITE;
/*!40000 ALTER TABLE `cart_cart` DISABLE KEYS */;
INSERT INTO `cart_cart` VALUES (1,NULL,'2026-12-18 04:20:25.089031','2026-12-18 04:20:25.089031',1);
/*!40000 ALTER TABLE `cart_cart` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cart_cartitem`
--

DROP TABLE IF EXISTS `cart_cartitem`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cart_cartitem` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `quantity` int unsigned NOT NULL,
  `added_at` datetime(6) NOT NULL,
  `cart_id` bigint NOT NULL,
  `product_id` char(32) NOT NULL,
  `variant_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_cart_product_variant` (`cart_id`,`product_id`,`variant_id`),
  KEY `cart_cartitem_product_id_b24e265a_fk_products_product_id` (`product_id`),
  KEY `cart_cartitem_cart_id_370ad265` (`cart_id`),
  KEY `cart_cartitem_variant_id_69f5d8c8_fk_products_productvariant_id` (`variant_id`),
  CONSTRAINT `cart_cartitem_cart_id_370ad265_fk_cart_cart_id` FOREIGN KEY (`cart_id`) REFERENCES `cart_cart` (`id`),
  CONSTRAINT `cart_cartitem_product_id_b24e265a_fk_products_product_id` FOREIGN KEY (`product_id`) REFERENCES `products_product` (`id`),
  CONSTRAINT `cart_cartitem_variant_id_69f5d8c8_fk_products_productvariant_id` FOREIGN KEY (`variant_id`) REFERENCES `products_productvariant` (`id`),
  CONSTRAINT `cart_cartitem_chk_1` CHECK ((`quantity` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cart_cartitem`
--

LOCK TABLES `cart_cartitem` WRITE;
/*!40000 ALTER TABLE `cart_cartitem` DISABLE KEYS */;
INSERT INTO `cart_cartitem` VALUES (1,1,'2026-12-18 05:20:50.165632',1,'759c46a3d5654cd59870407ba704510d',NULL);
/*!40000 ALTER TABLE `cart_cartitem` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_admin_log`
--

DROP TABLE IF EXISTS `django_admin_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_admin_log` (
  `id` int NOT NULL AUTO_INCREMENT,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint unsigned NOT NULL,
  `change_message` longtext NOT NULL,
  `content_type_id` int DEFAULT NULL,
  `user_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`),
  CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`),
  CONSTRAINT `django_admin_log_chk_1` CHECK ((`action_flag` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=78 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_admin_log`
--

LOCK TABLES `django_admin_log` WRITE;
/*!40000 ALTER TABLE `django_admin_log` DISABLE KEYS */;
INSERT INTO `django_admin_log` VALUES (1,'2026-12-11 17:10:57.421223','1','Nhẫn',1,'[{\"added\": {}}]',10,1),(2,'2026-12-11 17:13:32.767586','2','Dây chuyền',1,'[{\"added\": {}}]',10,1),(3,'2026-12-11 17:14:48.965800','3','Lắc tay',1,'[{\"added\": {}}]',10,1),(4,'2026-12-11 17:16:49.622335','4','Bông tai',1,'[{\"added\": {}}]',10,1),(5,'2026-12-11 17:17:07.930227','5','Mặt dây chuyền',1,'[{\"added\": {}}]',10,1),(6,'2026-12-11 17:30:53.158851','1','Nhẫn',2,'[{\"changed\": {\"fields\": [\"H\\u00ecnh \\u1ea3nh\"]}}]',10,1),(7,'2026-12-11 17:33:05.624029','5','Trang sức cưới',2,'[{\"changed\": {\"fields\": [\"T\\u00ean danh m\\u1ee5c\", \"Slug\", \"M\\u00f4 t\\u1ea3\", \"H\\u00ecnh \\u1ea3nh\"]}}]',10,1),(8,'2026-12-11 17:36:56.659229','5','Bộ trang sức',2,'[{\"changed\": {\"fields\": [\"T\\u00ean danh m\\u1ee5c\", \"Slug\", \"M\\u00f4 t\\u1ea3\", \"H\\u00ecnh \\u1ea3nh\"]}}]',10,1),(9,'2026-12-11 17:38:54.196086','5','Mặt dây chuyền',2,'[{\"changed\": {\"fields\": [\"T\\u00ean danh m\\u1ee5c\", \"Slug\", \"M\\u00f4 t\\u1ea3\", \"H\\u00ecnh \\u1ea3nh\"]}}]',10,1),(10,'2026-12-11 17:39:55.172076','5','Trâm cài áo',2,'[{\"changed\": {\"fields\": [\"T\\u00ean danh m\\u1ee5c\", \"Slug\", \"M\\u00f4 t\\u1ea3\", \"H\\u00ecnh \\u1ea3nh\"]}}]',10,1),(11,'2026-12-11 17:41:09.643277','1','Vàng 18K',1,'[{\"added\": {}}]',9,1),(12,'2026-12-11 17:41:19.888919','2','Vàng 14K',1,'[{\"added\": {}}]',9,1),(13,'2026-12-11 17:41:28.502545','3','Vàng 24K',1,'[{\"added\": {}}]',9,1),(14,'2026-12-11 17:41:41.337876','4','Bạc 925',1,'[{\"added\": {}}]',9,1),(15,'2026-12-11 17:41:48.886215','5','Bạch kim',1,'[{\"added\": {}}]',9,1),(16,'2026-12-11 17:42:03.448584','6','Vàng trắng',1,'[{\"added\": {}}]',9,1),(17,'2026-12-11 17:55:43.391245','68d53d1a-887b-4f52-96eb-b4c01643cd2e','Nhẫn vàng 18K đính đá',1,'[{\"added\": {}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 1 c\\u1ee7a Nh\\u1eabn v\\u00e0ng 18K \\u0111\\u00ednh \\u0111\\u00e1\"}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 2 c\\u1ee7a Nh\\u1eabn v\\u00e0ng 18K \\u0111\\u00ednh \\u0111\\u00e1\"}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 3 c\\u1ee7a Nh\\u1eabn v\\u00e0ng 18K \\u0111\\u00ednh \\u0111\\u00e1\"}}, {\"added\": {\"name\": \"Size s\\u1ea3n ph\\u1ea9m\", \"object\": \"Nh\\u1eabn v\\u00e0ng 18K \\u0111\\u00ednh \\u0111\\u00e1 - 10, 12, 14, 16\"}}]',11,1),(18,'2026-12-11 18:01:12.943521','68d53d1a-887b-4f52-96eb-b4c01643cd2e','Nhẫn vàng 18K đính đá',2,'[{\"changed\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 1 c\\u1ee7a Nh\\u1eabn v\\u00e0ng 18K \\u0111\\u00ednh \\u0111\\u00e1\", \"fields\": [\"\\u1ea2nh ch\\u00ednh\"]}}, {\"changed\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 2 c\\u1ee7a Nh\\u1eabn v\\u00e0ng 18K \\u0111\\u00ednh \\u0111\\u00e1\", \"fields\": [\"\\u1ea2nh ch\\u00ednh\"]}}, {\"changed\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 3 c\\u1ee7a Nh\\u1eabn v\\u00e0ng 18K \\u0111\\u00ednh \\u0111\\u00e1\", \"fields\": [\"\\u1ea2nh ch\\u00ednh\"]}}, {\"changed\": {\"name\": \"Size s\\u1ea3n ph\\u1ea9m\", \"object\": \"Nh\\u1eabn v\\u00e0ng 18K \\u0111\\u00ednh \\u0111\\u00e1 - 10, 12, 14, 16\", \"fields\": [\"S\\u1ed1 l\\u01b0\\u1ee3ng t\\u1ed3n\"]}}]',11,1),(19,'2026-12-11 18:01:35.275914','68d53d1a-887b-4f52-96eb-b4c01643cd2e','Nhẫn vàng 18K đính đá',2,'[{\"changed\": {\"name\": \"Size s\\u1ea3n ph\\u1ea9m\", \"object\": \"Nh\\u1eabn v\\u00e0ng 18K \\u0111\\u00ednh \\u0111\\u00e1 - 10, 12, 14, 16\", \"fields\": [\"S\\u1ed1 l\\u01b0\\u1ee3ng t\\u1ed3n\"]}}]',11,1),(20,'2026-12-12 15:01:16.586958','68d53d1a-887b-4f52-96eb-b4c01643cd2e','Nhẫn vàng 18K đính đá',2,'[{\"changed\": {\"fields\": [\"\\u1ea2nh \\u0111\\u1ea1i di\\u1ec7n\"]}}, {\"changed\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 1 c\\u1ee7a Nh\\u1eabn v\\u00e0ng 18K \\u0111\\u00ednh \\u0111\\u00e1\", \"fields\": [\"M\\u00f4 t\\u1ea3 \\u1ea3nh\"]}}, {\"changed\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 2 c\\u1ee7a Nh\\u1eabn v\\u00e0ng 18K \\u0111\\u00ednh \\u0111\\u00e1\", \"fields\": [\"M\\u00f4 t\\u1ea3 \\u1ea3nh\"]}}, {\"changed\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 3 c\\u1ee7a Nh\\u1eabn v\\u00e0ng 18K \\u0111\\u00ednh \\u0111\\u00e1\", \"fields\": [\"M\\u00f4 t\\u1ea3 \\u1ea3nh\"]}}, {\"changed\": {\"name\": \"Size s\\u1ea3n ph\\u1ea9m\", \"object\": \"Nh\\u1eabn v\\u00e0ng 18K \\u0111\\u00ednh \\u0111\\u00e1 - 10, 12, 14, 16\", \"fields\": [\"S\\u1ed1 l\\u01b0\\u1ee3ng t\\u1ed3n\"]}}]',11,1),(21,'2026-12-12 15:05:12.961743','68d53d1a-887b-4f52-96eb-b4c01643cd2e','Nhẫn vàng 18K đính đá',2,'[{\"changed\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 1 c\\u1ee7a Nh\\u1eabn v\\u00e0ng 18K \\u0111\\u00ednh \\u0111\\u00e1\", \"fields\": [\"H\\u00ecnh \\u1ea3nh\"]}}, {\"changed\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 2 c\\u1ee7a Nh\\u1eabn v\\u00e0ng 18K \\u0111\\u00ednh \\u0111\\u00e1\", \"fields\": [\"H\\u00ecnh \\u1ea3nh\"]}}, {\"changed\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 3 c\\u1ee7a Nh\\u1eabn v\\u00e0ng 18K \\u0111\\u00ednh \\u0111\\u00e1\", \"fields\": [\"H\\u00ecnh \\u1ea3nh\"]}}]',11,1),(22,'2026-12-12 15:05:41.011277','68d53d1a-887b-4f52-96eb-b4c01643cd2e','Nhẫn vàng 18K đính đá',2,'[{\"changed\": {\"fields\": [\"\\u1ea2nh \\u0111\\u1ea1i di\\u1ec7n\"]}}]',11,1),(23,'2026-12-12 15:06:13.976993','68d53d1a-887b-4f52-96eb-b4c01643cd2e','Nhẫn vàng 18K đính đá',2,'[{\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 1 c\\u1ee7a Nh\\u1eabn v\\u00e0ng 18K \\u0111\\u00ednh \\u0111\\u00e1\"}}, {\"changed\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 2 c\\u1ee7a Nh\\u1eabn v\\u00e0ng 18K \\u0111\\u00ednh \\u0111\\u00e1\", \"fields\": [\"Th\\u1ee9 t\\u1ef1\"]}}, {\"changed\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 3 c\\u1ee7a Nh\\u1eabn v\\u00e0ng 18K \\u0111\\u00ednh \\u0111\\u00e1\", \"fields\": [\"Th\\u1ee9 t\\u1ef1\"]}}, {\"changed\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 4 c\\u1ee7a Nh\\u1eabn v\\u00e0ng 18K \\u0111\\u00ednh \\u0111\\u00e1\", \"fields\": [\"Th\\u1ee9 t\\u1ef1\"]}}]',11,1),(24,'2026-12-12 15:07:54.690332','68d53d1a-887b-4f52-96eb-b4c01643cd2e','Nhẫn vàng 18K đính đá',2,'[{\"changed\": {\"fields\": [\"M\\u00f4 t\\u1ea3\", \"Gi\\u00e1 b\\u00e1n (VN\\u0110)\"]}}]',11,1),(25,'2026-12-12 15:12:48.434699','f40033b7-94f7-4e98-a295-07a1cc0e0a10','Nhẫn cưới Vàng 75% (18K) đính đá ECZ Chung Đôi',1,'[{\"added\": {}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 1 c\\u1ee7a Nh\\u1eabn c\\u01b0\\u1edbi V\\u00e0ng 75% (18K) \\u0111\\u00ednh \\u0111\\u00e1 ECZ Chung \\u0110\\u00f4i\"}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 2 c\\u1ee7a Nh\\u1eabn c\\u01b0\\u1edbi V\\u00e0ng 75% (18K) \\u0111\\u00ednh \\u0111\\u00e1 ECZ Chung \\u0110\\u00f4i\"}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 3 c\\u1ee7a Nh\\u1eabn c\\u01b0\\u1edbi V\\u00e0ng 75% (18K) \\u0111\\u00ednh \\u0111\\u00e1 ECZ Chung \\u0110\\u00f4i\"}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 4 c\\u1ee7a Nh\\u1eabn c\\u01b0\\u1edbi V\\u00e0ng 75% (18K) \\u0111\\u00ednh \\u0111\\u00e1 ECZ Chung \\u0110\\u00f4i\"}}, {\"added\": {\"name\": \"Size s\\u1ea3n ph\\u1ea9m\", \"object\": \"Nh\\u1eabn c\\u01b0\\u1edbi V\\u00e0ng 75% (18K) \\u0111\\u00ednh \\u0111\\u00e1 ECZ Chung \\u0110\\u00f4i - 9, 10, 12, 14\"}}]',11,1),(26,'2026-12-12 15:29:38.487054','17c5749c-95b4-4b26-bc5b-0b79a3eed354','Nhẫn cưới Vàng 99,9% (24K) Đính Ngọc trai Freshwate',1,'[{\"added\": {}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 1 c\\u1ee7a Nh\\u1eabn c\\u01b0\\u1edbi V\\u00e0ng 99,9% (24K) \\u0110\\u00ednh Ng\\u1ecdc trai Freshwate\"}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 2 c\\u1ee7a Nh\\u1eabn c\\u01b0\\u1edbi V\\u00e0ng 99,9% (24K) \\u0110\\u00ednh Ng\\u1ecdc trai Freshwate\"}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 3 c\\u1ee7a Nh\\u1eabn c\\u01b0\\u1edbi V\\u00e0ng 99,9% (24K) \\u0110\\u00ednh Ng\\u1ecdc trai Freshwate\"}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 4 c\\u1ee7a Nh\\u1eabn c\\u01b0\\u1edbi V\\u00e0ng 99,9% (24K) \\u0110\\u00ednh Ng\\u1ecdc trai Freshwate\"}}, {\"added\": {\"name\": \"Size s\\u1ea3n ph\\u1ea9m\", \"object\": \"Nh\\u1eabn c\\u01b0\\u1edbi V\\u00e0ng 99,9% (24K) \\u0110\\u00ednh Ng\\u1ecdc trai Freshwate - 7, 8, 9, 11, 12\"}}]',11,1),(27,'2026-12-12 15:56:55.440266','bad00881-013f-4d4d-8497-ec2d50596c11','Nhẫn nam Vàng 75% (18K) đính đá ECZ',1,'[{\"added\": {}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 1 c\\u1ee7a Nh\\u1eabn nam V\\u00e0ng 75% (18K) \\u0111\\u00ednh \\u0111\\u00e1 ECZ\"}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 2 c\\u1ee7a Nh\\u1eabn nam V\\u00e0ng 75% (18K) \\u0111\\u00ednh \\u0111\\u00e1 ECZ\"}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 3 c\\u1ee7a Nh\\u1eabn nam V\\u00e0ng 75% (18K) \\u0111\\u00ednh \\u0111\\u00e1 ECZ\"}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 4 c\\u1ee7a Nh\\u1eabn nam V\\u00e0ng 75% (18K) \\u0111\\u00ednh \\u0111\\u00e1 ECZ\"}}, {\"added\": {\"name\": \"Size s\\u1ea3n ph\\u1ea9m\", \"object\": \"Nh\\u1eabn nam V\\u00e0ng 75% (18K) \\u0111\\u00ednh \\u0111\\u00e1 ECZ - 14, 15, 16, 17, 18, 20\"}}]',11,1),(28,'2026-12-12 15:59:30.707258','bad00881-013f-4d4d-8497-ec2d50596c11','Nhẫn nam Vàng 75% (18K) đính đá ECZ',2,'[{\"changed\": {\"fields\": [\"Gi\\u00e1 khuy\\u1ebfn m\\u00e3i\"]}}]',11,1),(29,'2026-12-12 16:02:49.852550','2','Vàng 14K',3,'',9,1),(30,'2026-12-12 16:07:51.827605','5','Mặt dây chuyền',2,'[{\"changed\": {\"fields\": [\"T\\u00ean danh m\\u1ee5c\"]}}]',10,1),(31,'2026-12-12 16:09:37.450225','5','Mặt dây chuyền',2,'[{\"changed\": {\"fields\": [\"Slug\", \"M\\u00f4 t\\u1ea3\", \"H\\u00ecnh \\u1ea3nh\", \"Danh m\\u1ee5c cha\"]}}]',10,1),(32,'2026-12-12 16:13:03.408039','e02e592d-94fb-4692-853a-c7ba04af92b4','Mặt dây chuyền Vàng 41,6% (18K) Đính đá',1,'[{\"added\": {}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 1 c\\u1ee7a M\\u1eb7t d\\u00e2y chuy\\u1ec1n V\\u00e0ng 41,6% (18K) \\u0110\\u00ednh \\u0111\\u00e1\"}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 2 c\\u1ee7a M\\u1eb7t d\\u00e2y chuy\\u1ec1n V\\u00e0ng 41,6% (18K) \\u0110\\u00ednh \\u0111\\u00e1\"}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 3 c\\u1ee7a M\\u1eb7t d\\u00e2y chuy\\u1ec1n V\\u00e0ng 41,6% (18K) \\u0110\\u00ednh \\u0111\\u00e1\"}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 4 c\\u1ee7a M\\u1eb7t d\\u00e2y chuy\\u1ec1n V\\u00e0ng 41,6% (18K) \\u0110\\u00ednh \\u0111\\u00e1\"}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 5 c\\u1ee7a M\\u1eb7t d\\u00e2y chuy\\u1ec1n V\\u00e0ng 41,6% (18K) \\u0110\\u00ednh \\u0111\\u00e1\"}}]',11,1),(33,'2026-12-12 16:13:22.251234','e02e592d-94fb-4692-853a-c7ba04af92b4','Mặt dây chuyền Vàng 41,6% (18K) Đính đá',2,'[{\"changed\": {\"fields\": [\"Gi\\u00e1 khuy\\u1ebfn m\\u00e3i\"]}}]',11,1),(34,'2026-12-12 16:18:31.622446','8e8a4b14-c802-40ed-a54b-31747b76b329','Mặt dây chuyền Bạc đính đá',1,'[{\"added\": {}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 1 c\\u1ee7a M\\u1eb7t d\\u00e2y chuy\\u1ec1n B\\u1ea1c \\u0111\\u00ednh \\u0111\\u00e1\"}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 2 c\\u1ee7a M\\u1eb7t d\\u00e2y chuy\\u1ec1n B\\u1ea1c \\u0111\\u00ednh \\u0111\\u00e1\"}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 3 c\\u1ee7a M\\u1eb7t d\\u00e2y chuy\\u1ec1n B\\u1ea1c \\u0111\\u00ednh \\u0111\\u00e1\"}}]',11,1),(35,'2026-12-12 16:18:59.425531','8e8a4b14-c802-40ed-a54b-31747b76b329','Mặt dây chuyền Bạc 925 đính đá',2,'[{\"changed\": {\"fields\": [\"T\\u00ean s\\u1ea3n ph\\u1ea9m\"]}}]',11,1),(36,'2026-12-12 16:22:09.217842','c8d9196f-cbc3-4864-8f30-e99f19be1f3e','Mặt dây chuyền Bạc 925 đính đá',1,'[{\"added\": {}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 1 c\\u1ee7a M\\u1eb7t d\\u00e2y chuy\\u1ec1n B\\u1ea1c 925 \\u0111\\u00ednh \\u0111\\u00e1\"}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 2 c\\u1ee7a M\\u1eb7t d\\u00e2y chuy\\u1ec1n B\\u1ea1c 925 \\u0111\\u00ednh \\u0111\\u00e1\"}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 3 c\\u1ee7a M\\u1eb7t d\\u00e2y chuy\\u1ec1n B\\u1ea1c 925 \\u0111\\u00ednh \\u0111\\u00e1\"}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 4 c\\u1ee7a M\\u1eb7t d\\u00e2y chuy\\u1ec1n B\\u1ea1c 925 \\u0111\\u00ednh \\u0111\\u00e1\"}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 5 c\\u1ee7a M\\u1eb7t d\\u00e2y chuy\\u1ec1n B\\u1ea1c 925 \\u0111\\u00ednh \\u0111\\u00e1\"}}]',11,1),(37,'2026-12-12 16:27:09.240537','d59fcdc1-dd5c-4dd6-a250-66222df4b880','Dây cổ cưới Vàng 99,9% (24K) Đính Ngọc trai Freshwater',1,'[{\"added\": {}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 1 c\\u1ee7a D\\u00e2y c\\u1ed5 c\\u01b0\\u1edbi V\\u00e0ng 99,9% (24K) \\u0110\\u00ednh Ng\\u1ecdc trai Freshwater\"}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 2 c\\u1ee7a D\\u00e2y c\\u1ed5 c\\u01b0\\u1edbi V\\u00e0ng 99,9% (24K) \\u0110\\u00ednh Ng\\u1ecdc trai Freshwater\"}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 3 c\\u1ee7a D\\u00e2y c\\u1ed5 c\\u01b0\\u1edbi V\\u00e0ng 99,9% (24K) \\u0110\\u00ednh Ng\\u1ecdc trai Freshwater\"}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 4 c\\u1ee7a D\\u00e2y c\\u1ed5 c\\u01b0\\u1edbi V\\u00e0ng 99,9% (24K) \\u0110\\u00ednh Ng\\u1ecdc trai Freshwater\"}}]',11,1),(38,'2026-12-12 16:32:54.890888','d59fcdc1-dd5c-4dd6-a250-66222df4b880','Dây cổ cưới Vàng 99,9% (24K) Đính Ngọc trai Freshwater',2,'[{\"changed\": {\"fields\": [\"Gi\\u00e1 khuy\\u1ebfn m\\u00e3i\"]}}]',11,1),(39,'2026-12-12 16:44:29.131151','cb6d3e51-e454-4c6f-b93c-21a073857a35','Dây chuyền nam Vàng Trắng 74% (18K)',1,'[{\"added\": {}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 1 c\\u1ee7a D\\u00e2y chuy\\u1ec1n nam V\\u00e0ng Tr\\u1eafng 74% (18K)\"}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 2 c\\u1ee7a D\\u00e2y chuy\\u1ec1n nam V\\u00e0ng Tr\\u1eafng 74% (18K)\"}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 3 c\\u1ee7a D\\u00e2y chuy\\u1ec1n nam V\\u00e0ng Tr\\u1eafng 74% (18K)\"}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 4 c\\u1ee7a D\\u00e2y chuy\\u1ec1n nam V\\u00e0ng Tr\\u1eafng 74% (18K)\"}}]',11,1),(40,'2026-12-12 16:47:53.308741','901e7e58-d696-4950-b3ab-3b4f6259dfb6','Dây chuyền unisex Vàng Trắng Ý 75% (18K)',1,'[{\"added\": {}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 1 c\\u1ee7a D\\u00e2y chuy\\u1ec1n unisex V\\u00e0ng Tr\\u1eafng \\u00dd 75% (18K)\"}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 2 c\\u1ee7a D\\u00e2y chuy\\u1ec1n unisex V\\u00e0ng Tr\\u1eafng \\u00dd 75% (18K)\"}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 3 c\\u1ee7a D\\u00e2y chuy\\u1ec1n unisex V\\u00e0ng Tr\\u1eafng \\u00dd 75% (18K)\"}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 4 c\\u1ee7a D\\u00e2y chuy\\u1ec1n unisex V\\u00e0ng Tr\\u1eafng \\u00dd 75% (18K)\"}}]',11,1),(41,'2026-12-12 16:51:27.778267','f2e72120-4656-4da5-bc0e-0031aea1df72','Dây chuyền Vàng 99,9% (24K)',1,'[{\"added\": {}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 1 c\\u1ee7a D\\u00e2y chuy\\u1ec1n V\\u00e0ng 99,9% (24K)\"}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 2 c\\u1ee7a D\\u00e2y chuy\\u1ec1n V\\u00e0ng 99,9% (24K)\"}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 3 c\\u1ee7a D\\u00e2y chuy\\u1ec1n V\\u00e0ng 99,9% (24K)\"}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 4 c\\u1ee7a D\\u00e2y chuy\\u1ec1n V\\u00e0ng 99,9% (24K)\"}}]',11,1),(42,'2026-12-12 16:53:38.697942','5a57108e-b678-4ff1-bbca-674fcc5e76ff','Dây chuyền Vàng Trắng Ý 75% (18K)',1,'[{\"added\": {}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 1 c\\u1ee7a D\\u00e2y chuy\\u1ec1n V\\u00e0ng Tr\\u1eafng \\u00dd 75% (18K)\"}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 2 c\\u1ee7a D\\u00e2y chuy\\u1ec1n V\\u00e0ng Tr\\u1eafng \\u00dd 75% (18K)\"}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 3 c\\u1ee7a D\\u00e2y chuy\\u1ec1n V\\u00e0ng Tr\\u1eafng \\u00dd 75% (18K)\"}}]',11,1),(43,'2026-12-12 16:58:35.939535','6b687b27-2e0f-44c3-bacc-7c4328fcebcf','Bông tai Bạc đính đá STYLE',1,'[{\"added\": {}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 1 c\\u1ee7a B\\u00f4ng tai B\\u1ea1c \\u0111\\u00ednh \\u0111\\u00e1 STYLE\"}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 2 c\\u1ee7a B\\u00f4ng tai B\\u1ea1c \\u0111\\u00ednh \\u0111\\u00e1 STYLE\"}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 3 c\\u1ee7a B\\u00f4ng tai B\\u1ea1c \\u0111\\u00ednh \\u0111\\u00e1 STYLE\"}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 4 c\\u1ee7a B\\u00f4ng tai B\\u1ea1c \\u0111\\u00ednh \\u0111\\u00e1 STYLE\"}}]',11,1),(44,'2026-12-12 17:02:15.757361','647ddeb4-3493-4611-8000-bb22ce819182','Bông tai Bạc đính đá STYLE',1,'[{\"added\": {}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 1 c\\u1ee7a B\\u00f4ng tai B\\u1ea1c \\u0111\\u00ednh \\u0111\\u00e1 STYLE\"}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 2 c\\u1ee7a B\\u00f4ng tai B\\u1ea1c \\u0111\\u00ednh \\u0111\\u00e1 STYLE\"}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 3 c\\u1ee7a B\\u00f4ng tai B\\u1ea1c \\u0111\\u00ednh \\u0111\\u00e1 STYLE\"}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 4 c\\u1ee7a B\\u00f4ng tai B\\u1ea1c \\u0111\\u00ednh \\u0111\\u00e1 STYLE\"}}]',11,1),(45,'2026-12-12 17:05:42.357866','21dc65c1-dd00-42fc-bc97-07680bedbebb','Bông tai Vàng 75% (18K) Đính đá ECZ',1,'[{\"added\": {}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 1 c\\u1ee7a B\\u00f4ng tai V\\u00e0ng 75% (18K) \\u0110\\u00ednh \\u0111\\u00e1 ECZ\"}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 2 c\\u1ee7a B\\u00f4ng tai V\\u00e0ng 75% (18K) \\u0110\\u00ednh \\u0111\\u00e1 ECZ\"}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 3 c\\u1ee7a B\\u00f4ng tai V\\u00e0ng 75% (18K) \\u0110\\u00ednh \\u0111\\u00e1 ECZ\"}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 4 c\\u1ee7a B\\u00f4ng tai V\\u00e0ng 75% (18K) \\u0110\\u00ednh \\u0111\\u00e1 ECZ\"}}]',11,1),(46,'2026-12-12 17:14:16.111514','759c46a3-d565-4cd5-9870-407ba704510d','Bông tai vàng 24K',1,'[{\"added\": {}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 1 c\\u1ee7a B\\u00f4ng tai v\\u00e0ng 24K\"}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 2 c\\u1ee7a B\\u00f4ng tai v\\u00e0ng 24K\"}}]',11,1),(47,'2026-12-12 17:17:51.317398','68d53d1a-887b-4f52-96eb-b4c01643cd2e','Nhẫn vàng 18K đính đá',2,'[{\"added\": {\"name\": \"Size s\\u1ea3n ph\\u1ea9m\", \"object\": \"Nh\\u1eabn v\\u00e0ng 18K \\u0111\\u00ednh \\u0111\\u00e1 - 12\"}}, {\"added\": {\"name\": \"Size s\\u1ea3n ph\\u1ea9m\", \"object\": \"Nh\\u1eabn v\\u00e0ng 18K \\u0111\\u00ednh \\u0111\\u00e1 - 14\"}}, {\"changed\": {\"name\": \"Size s\\u1ea3n ph\\u1ea9m\", \"object\": \"Nh\\u1eabn v\\u00e0ng 18K \\u0111\\u00ednh \\u0111\\u00e1 - 10\", \"fields\": [\"Size\"]}}]',11,1),(48,'2026-12-12 17:18:16.727474','f40033b7-94f7-4e98-a295-07a1cc0e0a10','Nhẫn cưới Vàng 75% (18K) đính đá ECZ Chung Đôi',2,'[{\"added\": {\"name\": \"Size s\\u1ea3n ph\\u1ea9m\", \"object\": \"Nh\\u1eabn c\\u01b0\\u1edbi V\\u00e0ng 75% (18K) \\u0111\\u00ednh \\u0111\\u00e1 ECZ Chung \\u0110\\u00f4i - 10\"}}, {\"added\": {\"name\": \"Size s\\u1ea3n ph\\u1ea9m\", \"object\": \"Nh\\u1eabn c\\u01b0\\u1edbi V\\u00e0ng 75% (18K) \\u0111\\u00ednh \\u0111\\u00e1 ECZ Chung \\u0110\\u00f4i - 12\"}}, {\"added\": {\"name\": \"Size s\\u1ea3n ph\\u1ea9m\", \"object\": \"Nh\\u1eabn c\\u01b0\\u1edbi V\\u00e0ng 75% (18K) \\u0111\\u00ednh \\u0111\\u00e1 ECZ Chung \\u0110\\u00f4i - 14\"}}, {\"changed\": {\"name\": \"Size s\\u1ea3n ph\\u1ea9m\", \"object\": \"Nh\\u1eabn c\\u01b0\\u1edbi V\\u00e0ng 75% (18K) \\u0111\\u00ednh \\u0111\\u00e1 ECZ Chung \\u0110\\u00f4i - 9\", \"fields\": [\"Size\"]}}]',11,1),(49,'2026-12-12 17:18:41.133886','17c5749c-95b4-4b26-bc5b-0b79a3eed354','Nhẫn cưới Vàng 99,9% (24K) Đính Ngọc trai Freshwate',2,'[{\"added\": {\"name\": \"Size s\\u1ea3n ph\\u1ea9m\", \"object\": \"Nh\\u1eabn c\\u01b0\\u1edbi V\\u00e0ng 99,9% (24K) \\u0110\\u00ednh Ng\\u1ecdc trai Freshwate - 8\"}}, {\"added\": {\"name\": \"Size s\\u1ea3n ph\\u1ea9m\", \"object\": \"Nh\\u1eabn c\\u01b0\\u1edbi V\\u00e0ng 99,9% (24K) \\u0110\\u00ednh Ng\\u1ecdc trai Freshwate - 9\"}}, {\"added\": {\"name\": \"Size s\\u1ea3n ph\\u1ea9m\", \"object\": \"Nh\\u1eabn c\\u01b0\\u1edbi V\\u00e0ng 99,9% (24K) \\u0110\\u00ednh Ng\\u1ecdc trai Freshwate - 11\"}}, {\"added\": {\"name\": \"Size s\\u1ea3n ph\\u1ea9m\", \"object\": \"Nh\\u1eabn c\\u01b0\\u1edbi V\\u00e0ng 99,9% (24K) \\u0110\\u00ednh Ng\\u1ecdc trai Freshwate - 12\"}}, {\"changed\": {\"name\": \"Size s\\u1ea3n ph\\u1ea9m\", \"object\": \"Nh\\u1eabn c\\u01b0\\u1edbi V\\u00e0ng 99,9% (24K) \\u0110\\u00ednh Ng\\u1ecdc trai Freshwate - 7\", \"fields\": [\"Size\"]}}]',11,1),(50,'2026-12-12 17:19:03.106277','bad00881-013f-4d4d-8497-ec2d50596c11','Nhẫn nam Vàng 75% (18K) đính đá ECZ',2,'[{\"added\": {\"name\": \"Size s\\u1ea3n ph\\u1ea9m\", \"object\": \"Nh\\u1eabn nam V\\u00e0ng 75% (18K) \\u0111\\u00ednh \\u0111\\u00e1 ECZ - 15\"}}, {\"added\": {\"name\": \"Size s\\u1ea3n ph\\u1ea9m\", \"object\": \"Nh\\u1eabn nam V\\u00e0ng 75% (18K) \\u0111\\u00ednh \\u0111\\u00e1 ECZ - 16\"}}, {\"added\": {\"name\": \"Size s\\u1ea3n ph\\u1ea9m\", \"object\": \"Nh\\u1eabn nam V\\u00e0ng 75% (18K) \\u0111\\u00ednh \\u0111\\u00e1 ECZ - 17\"}}, {\"added\": {\"name\": \"Size s\\u1ea3n ph\\u1ea9m\", \"object\": \"Nh\\u1eabn nam V\\u00e0ng 75% (18K) \\u0111\\u00ednh \\u0111\\u00e1 ECZ - 18\"}}, {\"added\": {\"name\": \"Size s\\u1ea3n ph\\u1ea9m\", \"object\": \"Nh\\u1eabn nam V\\u00e0ng 75% (18K) \\u0111\\u00ednh \\u0111\\u00e1 ECZ - 20\"}}, {\"changed\": {\"name\": \"Size s\\u1ea3n ph\\u1ea9m\", \"object\": \"Nh\\u1eabn nam V\\u00e0ng 75% (18K) \\u0111\\u00ednh \\u0111\\u00e1 ECZ - 14\", \"fields\": [\"Size\"]}}]',11,1),(51,'2026-12-12 17:22:57.761651','a1ec4f99-261b-4829-9267-039a91508e01','Gloria Bông tai vàng 18K',1,'[{\"added\": {}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 1 c\\u1ee7a Gloria B\\u00f4ng tai v\\u00e0ng 18K\"}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 2 c\\u1ee7a Gloria B\\u00f4ng tai v\\u00e0ng 18K\"}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 3 c\\u1ee7a Gloria B\\u00f4ng tai v\\u00e0ng 18K\"}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 4 c\\u1ee7a Gloria B\\u00f4ng tai v\\u00e0ng 18K\"}}]',11,1),(52,'2026-12-12 17:34:36.532202','5628ec85-114d-4fdf-b15d-6229893c6169','Lắc tay Bạc',1,'[{\"added\": {}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 1 c\\u1ee7a L\\u1eafc tay B\\u1ea1c\"}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 2 c\\u1ee7a L\\u1eafc tay B\\u1ea1c\"}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 3 c\\u1ee7a L\\u1eafc tay B\\u1ea1c\"}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 4 c\\u1ee7a L\\u1eafc tay B\\u1ea1c\"}}, {\"added\": {\"name\": \"Size s\\u1ea3n ph\\u1ea9m\", \"object\": \"L\\u1eafc tay B\\u1ea1c - 16\"}}, {\"added\": {\"name\": \"Size s\\u1ea3n ph\\u1ea9m\", \"object\": \"L\\u1eafc tay B\\u1ea1c - 17\"}}, {\"added\": {\"name\": \"Size s\\u1ea3n ph\\u1ea9m\", \"object\": \"L\\u1eafc tay B\\u1ea1c - 18\"}}]',11,1),(53,'2026-12-12 17:39:23.180414','fc3232df-3075-4505-a704-0011a33daa57','Lắc tay Bạc đính đá',1,'[{\"added\": {}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 0 c\\u1ee7a L\\u1eafc tay B\\u1ea1c \\u0111\\u00ednh \\u0111\\u00e1\"}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 0 c\\u1ee7a L\\u1eafc tay B\\u1ea1c \\u0111\\u00ednh \\u0111\\u00e1\"}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 0 c\\u1ee7a L\\u1eafc tay B\\u1ea1c \\u0111\\u00ednh \\u0111\\u00e1\"}}, {\"added\": {\"name\": \"Size s\\u1ea3n ph\\u1ea9m\", \"object\": \"L\\u1eafc tay B\\u1ea1c \\u0111\\u00ednh \\u0111\\u00e1 - 16\"}}, {\"added\": {\"name\": \"Size s\\u1ea3n ph\\u1ea9m\", \"object\": \"L\\u1eafc tay B\\u1ea1c \\u0111\\u00ednh \\u0111\\u00e1 - 17\"}}]',11,1),(54,'2026-12-12 17:46:19.487882','09697da6-8b76-42a3-b495-a56c4f45858d','Vòng tay Vàng trắng đính đá',1,'[{\"added\": {}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 1 c\\u1ee7a V\\u00f2ng tay V\\u00e0ng tr\\u1eafng \\u0111\\u00ednh \\u0111\\u00e1\"}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 2 c\\u1ee7a V\\u00f2ng tay V\\u00e0ng tr\\u1eafng \\u0111\\u00ednh \\u0111\\u00e1\"}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 3 c\\u1ee7a V\\u00f2ng tay V\\u00e0ng tr\\u1eafng \\u0111\\u00ednh \\u0111\\u00e1\"}}, {\"added\": {\"name\": \"H\\u00ecnh \\u1ea3nh s\\u1ea3n ph\\u1ea9m\", \"object\": \"\\u1ea2nh 4 c\\u1ee7a V\\u00f2ng tay V\\u00e0ng tr\\u1eafng \\u0111\\u00ednh \\u0111\\u00e1\"}}, {\"added\": {\"name\": \"Size s\\u1ea3n ph\\u1ea9m\", \"object\": \"V\\u00f2ng tay V\\u00e0ng tr\\u1eafng \\u0111\\u00ednh \\u0111\\u00e1 - 50\"}}, {\"added\": {\"name\": \"Size s\\u1ea3n ph\\u1ea9m\", \"object\": \"V\\u00f2ng tay V\\u00e0ng tr\\u1eafng \\u0111\\u00ednh \\u0111\\u00e1 - 51\"}}, {\"added\": {\"name\": \"Size s\\u1ea3n ph\\u1ea9m\", \"object\": \"V\\u00f2ng tay V\\u00e0ng tr\\u1eafng \\u0111\\u00ednh \\u0111\\u00e1 - 52\"}}, {\"added\": {\"name\": \"Size s\\u1ea3n ph\\u1ea9m\", \"object\": \"V\\u00f2ng tay V\\u00e0ng tr\\u1eafng \\u0111\\u00ednh \\u0111\\u00e1 - 53\"}}]',11,1),(55,'2026-12-12 17:48:14.792394','1','mian - Vòng tay Vàng trắng đính đá (5★)',1,'[{\"added\": {}}]',13,1),(56,'2026-12-12 18:00:21.052250','1','Tỏa sáng vẻ đẹp riêng',1,'[{\"added\": {}}]',21,1),(57,'2026-12-12 18:00:40.974006','2','Trang sức cưới',1,'[{\"added\": {}}]',21,1),(58,'2026-12-12 18:01:11.346624','3','Ánh Dương – Tinh hoa trang sức',1,'[{\"added\": {}}]',21,1),(59,'2026-12-12 18:02:59.885709','2','Trang sức cưới',2,'[{\"changed\": {\"fields\": [\"H\\u00ecnh \\u1ea3nh\"]}}]',21,1),(60,'2026-12-12 18:06:06.516079','3','Ánh Dương – Tinh hoa trang sức',2,'[{\"changed\": {\"fields\": [\"H\\u00ecnh \\u1ea3nh\"]}}]',21,1),(61,'2026-12-12 18:07:11.162571','3','Ánh Dương – Tinh hoa trang sức',2,'[{\"changed\": {\"fields\": [\"H\\u00ecnh \\u1ea3nh\"]}}]',21,1),(62,'2026-12-12 18:09:45.569533','2','Trang sức cưới',2,'[{\"changed\": {\"fields\": [\"H\\u00ecnh \\u1ea3nh\"]}}]',21,1),(63,'2026-12-12 18:11:24.110196','2','Trang sức cưới',2,'[{\"changed\": {\"fields\": [\"H\\u00ecnh \\u1ea3nh\"]}}]',21,1),(64,'2026-12-12 18:13:35.687150','4','Trang sức bạc',1,'[{\"added\": {}}]',21,1),(65,'2026-12-12 18:13:57.617254','3','Thương hiệu',2,'[{\"changed\": {\"fields\": [\"T\\u00ean banner\", \"Description\"]}}]',21,1),(66,'2026-12-12 18:18:43.832974','1','ADWELCOME10 - Phần trăm (%) 10',1,'[{\"added\": {}}]',22,1),(67,'2026-12-12 18:20:04.029974','2','TET2027 - Phần trăm (%) 15',1,'[{\"added\": {}}]',22,1),(68,'2026-12-12 18:20:12.857154','1','ADWELCOME10 - Phần trăm (%) 10.00',2,'[{\"changed\": {\"fields\": [\"Gi\\u1ea3m t\\u1ed1i \\u0111a (VN\\u0110)\"]}}]',22,1),(69,'2026-12-18 05:23:44.938138','1','Gloria Bông tai vàng 18K - Tồn: 10',1,'[{\"added\": {}}]',19,1),(70,'2026-12-18 05:23:51.447562','2','Bông tai vàng 24K - Tồn: 20',1,'[{\"added\": {}}]',19,1),(71,'2026-12-18 05:23:56.989957','3','Bông tai Bạc đính đá STYLE - Tồn: 8',1,'[{\"added\": {}}]',19,1),(72,'2026-12-18 05:24:04.800535','4','Dây chuyền unisex Vàng Trắng Ý 75% (18K) - Tồn: 14',1,'[{\"added\": {}}]',19,1),(73,'2026-12-18 05:24:10.688927','5','Mặt dây chuyền Bạc 925 đính đá - Tồn: 7',1,'[{\"added\": {}}]',19,1),(74,'2026-12-18 05:24:15.077584','6','Mặt dây chuyền Vàng 41,6% (18K) Đính đá - Tồn: 15',1,'[{\"added\": {}}]',19,1),(75,'2026-12-18 05:24:48.690853','09697da6-8b76-42a3-b495-a56c4f45858d','Vòng tay Vàng trắng đính đá',2,'[]',11,1),(76,'2026-12-18 05:25:13.261780','09697da6-8b76-42a3-b495-a56c4f45858d','Vòng tay Vàng trắng đính đá',2,'[{\"changed\": {\"name\": \"Size s\\u1ea3n ph\\u1ea9m\", \"object\": \"V\\u00f2ng tay V\\u00e0ng tr\\u1eafng \\u0111\\u00ednh \\u0111\\u00e1 - 50\", \"fields\": [\"S\\u1ed1 l\\u01b0\\u1ee3ng t\\u1ed3n\"]}}, {\"changed\": {\"name\": \"Size s\\u1ea3n ph\\u1ea9m\", \"object\": \"V\\u00f2ng tay V\\u00e0ng tr\\u1eafng \\u0111\\u00ednh \\u0111\\u00e1 - 51\", \"fields\": [\"S\\u1ed1 l\\u01b0\\u1ee3ng t\\u1ed3n\"]}}, {\"changed\": {\"name\": \"Size s\\u1ea3n ph\\u1ea9m\", \"object\": \"V\\u00f2ng tay V\\u00e0ng tr\\u1eafng \\u0111\\u00ednh \\u0111\\u00e1 - 52\", \"fields\": [\"S\\u1ed1 l\\u01b0\\u1ee3ng t\\u1ed3n\"]}}, {\"changed\": {\"name\": \"Size s\\u1ea3n ph\\u1ea9m\", \"object\": \"V\\u00f2ng tay V\\u00e0ng tr\\u1eafng \\u0111\\u00ednh \\u0111\\u00e1 - 53\", \"fields\": [\"S\\u1ed1 l\\u01b0\\u1ee3ng t\\u1ed3n\"]}}]',11,1),(77,'2026-12-18 05:28:11.016394','3','GOLD500K - Số tiền cố định (VNĐ) 20',1,'[{\"added\": {}}]',22,1);
/*!40000 ALTER TABLE `django_admin_log` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_content_type`
--

DROP TABLE IF EXISTS `django_content_type`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_content_type` (
  `id` int NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_content_type`
--

LOCK TABLES `django_content_type` WRITE;
/*!40000 ALTER TABLE `django_content_type` DISABLE KEYS */;
INSERT INTO `django_content_type` VALUES (7,'accounts','address'),(8,'accounts','userprofile'),(1,'admin','logentry'),(3,'auth','group'),(2,'auth','permission'),(4,'auth','user'),(15,'cart','cart'),(16,'cart','cartitem'),(5,'contenttypes','contenttype'),(19,'inventory','inventory'),(20,'inventory','stocktransaction'),(17,'orders','order'),(18,'orders','orderitem'),(10,'products','category'),(9,'products','material'),(11,'products','product'),(12,'products','productimage'),(13,'products','productreview'),(14,'products','productvariant'),(21,'promotions','banner'),(22,'promotions','coupon'),(6,'sessions','session');
/*!40000 ALTER TABLE `django_content_type` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_migrations`
--

DROP TABLE IF EXISTS `django_migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_migrations` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_migrations`
--

LOCK TABLES `django_migrations` WRITE;
/*!40000 ALTER TABLE `django_migrations` DISABLE KEYS */;
INSERT INTO `django_migrations` VALUES (1,'contenttypes','0001_initial','2026-12-11 16:04:49.293862'),(2,'auth','0001_initial','2026-12-11 16:04:50.931512'),(3,'accounts','0001_initial','2026-12-11 16:04:51.297995'),(4,'admin','0001_initial','2026-12-11 16:04:51.617817'),(5,'admin','0002_logentry_remove_auto_add','2026-12-11 16:04:51.629791'),(6,'admin','0003_logentry_add_action_flag_choices','2026-12-11 16:04:51.639240'),(7,'contenttypes','0002_remove_content_type_name','2026-12-11 16:04:51.835979'),(8,'auth','0002_alter_permission_name_max_length','2026-12-11 16:04:51.975991'),(9,'auth','0003_alter_user_email_max_length','2026-12-11 16:04:52.006161'),(10,'auth','0004_alter_user_username_opts','2026-12-11 16:04:52.016100'),(11,'auth','0005_alter_user_last_login_null','2026-12-11 16:04:52.126240'),(12,'auth','0006_require_contenttypes_0002','2026-12-11 16:04:52.131854'),(13,'auth','0007_alter_validators_add_error_messages','2026-12-11 16:04:52.151850'),(14,'auth','0008_alter_user_username_max_length','2026-12-11 16:04:52.285924'),(15,'auth','0009_alter_user_last_name_max_length','2026-12-11 16:04:52.435950'),(16,'auth','0010_alter_group_name_max_length','2026-12-11 16:04:52.470435'),(17,'auth','0011_update_proxy_permissions','2026-12-11 16:04:52.483789'),(18,'auth','0012_alter_user_first_name_max_length','2026-12-11 16:04:52.621101'),(19,'products','0001_initial','2026-12-11 16:04:53.748937'),(20,'products','0002_productvariant','2026-12-11 16:04:53.946239'),(21,'cart','0001_initial','2026-12-11 16:04:54.507306'),(22,'cart','0002_alter_cartitem_unique_together_cartitem_variant_and_more','2026-12-11 16:04:54.806160'),(23,'inventory','0001_initial','2026-12-11 16:04:55.320903'),(24,'orders','0001_initial','2026-12-11 16:04:55.846075'),(25,'orders','0002_orderitem_variant_orderitem_variant_size','2026-12-11 16:04:56.135960'),(26,'products','0003_remove_product_weight','2026-12-11 16:04:56.276178'),(27,'products','0004_product_weight','2026-12-11 16:04:56.410347'),(28,'promotions','0001_initial','2026-12-11 16:04:57.208707'),(29,'promotions','0002_alter_banner_title','2026-12-11 16:04:57.216052'),(30,'sessions','0001_initial','2026-12-11 16:04:57.308144');
/*!40000 ALTER TABLE `django_migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `django_session`
--

DROP TABLE IF EXISTS `django_session`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`),
  KEY `django_session_expire_date_a5c62663` (`expire_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_session`
--

LOCK TABLES `django_session` WRITE;
/*!40000 ALTER TABLE `django_session` DISABLE KEYS */;
INSERT INTO `django_session` VALUES ('om8anbejwowjboamtuvx9mavsvc7zizb','.eJxVjEEOwiAQRe_C2hCmA7W4dO8ZyAwDUjU0Ke3KeHdD0oVu_3vvv1WgfSthb2kNs6iLAnX63ZjiM9UO5EH1vui41G2dWXdFH7Tp2yLpdT3cv4NCrfSacJpcNFHIc0ZE5oFd9mwBjD2Pg3cwOmEWMD5lNlkQKbsRrJs8gvp8AfB8N8Q:1xeQOX:WZYCIn8ZhWvFOR5ebU-HmXgosVBxYt6lwzuqdp8Ovqk','2027-01-01 05:20:41.390912');
/*!40000 ALTER TABLE `django_session` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inventory_inventory`
--

DROP TABLE IF EXISTS `inventory_inventory`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `inventory_inventory` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `quantity` int NOT NULL,
  `low_stock_threshold` int NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `product_id` char(32) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `product_id` (`product_id`),
  CONSTRAINT `inventory_inventory_product_id_5b835926_fk_products_product_id` FOREIGN KEY (`product_id`) REFERENCES `products_product` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inventory_inventory`
--

LOCK TABLES `inventory_inventory` WRITE;
/*!40000 ALTER TABLE `inventory_inventory` DISABLE KEYS */;
INSERT INTO `inventory_inventory` VALUES (1,10,5,'2026-12-18 05:23:44.937145','a1ec4f99261b48299267039a91508e01'),(2,20,5,'2026-12-18 05:23:51.447562','759c46a3d5654cd59870407ba704510d'),(3,8,5,'2026-12-18 05:23:56.989957','647ddeb4349346118000bb22ce819182'),(4,14,5,'2026-12-18 05:24:04.800535','901e7e58d6964950b3ab3b4f6259dfb6'),(5,7,5,'2026-12-18 05:24:10.687400','c8d9196fcbc348648f30e99f19be1f3e'),(6,15,5,'2026-12-18 05:24:15.076078','e02e592d94fb4692853ac7ba04af92b4');
/*!40000 ALTER TABLE `inventory_inventory` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inventory_stocktransaction`
--

DROP TABLE IF EXISTS `inventory_stocktransaction`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `inventory_stocktransaction` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `transaction_type` varchar(20) NOT NULL,
  `quantity` int NOT NULL,
  `note` longtext NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `created_by_id` int DEFAULT NULL,
  `inventory_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `inventory_stocktrans_created_by_id_66dde070_fk_auth_user` (`created_by_id`),
  KEY `inventory_stocktrans_inventory_id_59cc9fe3_fk_inventory` (`inventory_id`),
  CONSTRAINT `inventory_stocktrans_created_by_id_66dde070_fk_auth_user` FOREIGN KEY (`created_by_id`) REFERENCES `auth_user` (`id`),
  CONSTRAINT `inventory_stocktrans_inventory_id_59cc9fe3_fk_inventory` FOREIGN KEY (`inventory_id`) REFERENCES `inventory_inventory` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inventory_stocktransaction`
--

LOCK TABLES `inventory_stocktransaction` WRITE;
/*!40000 ALTER TABLE `inventory_stocktransaction` DISABLE KEYS */;
/*!40000 ALTER TABLE `inventory_stocktransaction` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders_order`
--

DROP TABLE IF EXISTS `orders_order`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders_order` (
  `id` char(32) NOT NULL,
  `order_code` varchar(20) NOT NULL,
  `recipient_name` varchar(100) NOT NULL,
  `recipient_phone` varchar(15) NOT NULL,
  `shipping_address` longtext NOT NULL,
  `payment_method` varchar(20) NOT NULL,
  `payment_status` varchar(20) NOT NULL,
  `subtotal` decimal(15,0) NOT NULL,
  `shipping_fee` decimal(10,0) NOT NULL,
  `discount_amount` decimal(15,0) NOT NULL,
  `total_amount` decimal(15,0) NOT NULL,
  `status` varchar(20) NOT NULL,
  `note` longtext NOT NULL,
  `coupon_code` varchar(50) DEFAULT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `user_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `order_code` (`order_code`),
  KEY `orders_order_user_id_e9b59eb1_fk_auth_user_id` (`user_id`),
  CONSTRAINT `orders_order_user_id_e9b59eb1_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders_order`
--

LOCK TABLES `orders_order` WRITE;
/*!40000 ALTER TABLE `orders_order` DISABLE KEYS */;
/*!40000 ALTER TABLE `orders_order` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders_orderitem`
--

DROP TABLE IF EXISTS `orders_orderitem`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders_orderitem` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `product_name` varchar(200) NOT NULL,
  `product_sku` varchar(50) NOT NULL,
  `quantity` int unsigned NOT NULL,
  `unit_price` decimal(15,0) NOT NULL,
  `subtotal` decimal(15,0) NOT NULL,
  `order_id` char(32) NOT NULL,
  `product_id` char(32) DEFAULT NULL,
  `variant_id` bigint DEFAULT NULL,
  `variant_size` varchar(30) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `orders_orderitem_order_id_fe61a34d_fk_orders_order_id` (`order_id`),
  KEY `orders_orderitem_product_id_afe4254a_fk_products_product_id` (`product_id`),
  KEY `orders_orderitem_variant_id_5d350ded_fk_products_` (`variant_id`),
  CONSTRAINT `orders_orderitem_order_id_fe61a34d_fk_orders_order_id` FOREIGN KEY (`order_id`) REFERENCES `orders_order` (`id`),
  CONSTRAINT `orders_orderitem_product_id_afe4254a_fk_products_product_id` FOREIGN KEY (`product_id`) REFERENCES `products_product` (`id`),
  CONSTRAINT `orders_orderitem_variant_id_5d350ded_fk_products_` FOREIGN KEY (`variant_id`) REFERENCES `products_productvariant` (`id`),
  CONSTRAINT `orders_orderitem_chk_1` CHECK ((`quantity` >= 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders_orderitem`
--

LOCK TABLES `orders_orderitem` WRITE;
/*!40000 ALTER TABLE `orders_orderitem` DISABLE KEYS */;
/*!40000 ALTER TABLE `orders_orderitem` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products_category`
--

DROP TABLE IF EXISTS `products_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products_category` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `slug` varchar(120) NOT NULL,
  `description` longtext NOT NULL,
  `image` varchar(100) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `parent_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`),
  UNIQUE KEY `slug` (`slug`),
  KEY `products_category_parent_id_3388f6c9_fk_products_category_id` (`parent_id`),
  CONSTRAINT `products_category_parent_id_3388f6c9_fk_products_category_id` FOREIGN KEY (`parent_id`) REFERENCES `products_category` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products_category`
--

LOCK TABLES `products_category` WRITE;
/*!40000 ALTER TABLE `products_category` DISABLE KEYS */;
INSERT INTO `products_category` VALUES (1,'Nhẫn','nhan','Các mẫu nhẫn trang sức dành cho nam và nữ, với nhiều kiểu dáng và chất liệu khác nhau.','categories/nhan1.avif',1,'2026-12-11 17:10:57.419767',NULL),(2,'Dây chuyền','day-chuyn','Các mẫu dây chuyền trang sức tinh tế, phù hợp với nhiều phong cách và dịp sử dụng.','categories/day1.jpg',1,'2026-12-11 17:13:32.766585',NULL),(3,'Lắc tay','lc-tay','Bộ sưu tập lắc tay với thiết kế thanh lịch, trẻ trung và sang trọng.','categories/tay1.jpg',1,'2026-12-11 17:14:48.964952',NULL),(4,'Bông tai','bong-tai','Các mẫu bông tai với kiểu dáng đa dạng, giúp tạo điểm nhấn cho phong cách người đeo.','categories/bong1.jpg',1,'2026-12-11 17:16:49.621330',NULL),(5,'Mặt dây chuyền','mt_day_chuyn','Các mẫu mặt dây chuyền trang trí tinh xảo, phù hợp với phong cách thanh lịch và sang trọng','categories/mat-day-chuyen-vang-416-10k-dinh-da-ecz-pnj-1.png',1,'2026-12-11 17:17:07.929227',5);
/*!40000 ALTER TABLE `products_category` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products_material`
--

DROP TABLE IF EXISTS `products_material`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products_material` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `description` longtext NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products_material`
--

LOCK TABLES `products_material` WRITE;
/*!40000 ALTER TABLE `products_material` DISABLE KEYS */;
INSERT INTO `products_material` VALUES (1,'Vàng 18K','Vàng có hàm lượng vàng nguyên chất khoảng 75%, có độ bền và màu sắc sang trọng, thường được sử dụng trong chế tác trang sức cao cấp.'),(3,'Vàng 24K','Vàng có hàm lượng vàng nguyên chất khoảng 99,99%, có màu vàng đậm đặc trưng, thường được sử dụng trong trang sức vàng truyền thống.'),(4,'Bạc 925','Hợp kim chứa 92,5% bạc nguyên chất và 7,5% kim loại khác, có độ cứng và độ bền phù hợp để chế tác trang sức.'),(5,'Bạch kim','Kim loại quý có màu trắng tự nhiên, độ bền cao và khả năng chống ăn mòn tốt, thường được dùng trong trang sức cao cấp.'),(6,'Vàng trắng','Hợp kim vàng kết hợp với các kim loại khác tạo màu trắng sáng, thường được sử dụng trong nhẫn, dây chuyền và trang sức đính đá.');
/*!40000 ALTER TABLE `products_material` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products_product`
--

DROP TABLE IF EXISTS `products_product`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products_product` (
  `id` char(32) NOT NULL,
  `name` varchar(200) NOT NULL,
  `slug` varchar(220) NOT NULL,
  `sku` varchar(50) NOT NULL,
  `description` longtext NOT NULL,
  `price` decimal(15,0) NOT NULL,
  `sale_price` decimal(15,0) DEFAULT NULL,
  `status` varchar(20) NOT NULL,
  `is_featured` tinyint(1) NOT NULL,
  `thumbnail` varchar(100) DEFAULT NULL,
  `created_at` datetime(6) NOT NULL,
  `updated_at` datetime(6) NOT NULL,
  `category_id` bigint DEFAULT NULL,
  `material_id` bigint DEFAULT NULL,
  `weight` decimal(8,2) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `slug` (`slug`),
  UNIQUE KEY `sku` (`sku`),
  KEY `products_product_category_id_9b594869_fk_products_category_id` (`category_id`),
  KEY `products_product_material_id_0665e49a_fk_products_material_id` (`material_id`),
  CONSTRAINT `products_product_category_id_9b594869_fk_products_category_id` FOREIGN KEY (`category_id`) REFERENCES `products_category` (`id`),
  CONSTRAINT `products_product_material_id_0665e49a_fk_products_material_id` FOREIGN KEY (`material_id`) REFERENCES `products_material` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products_product`
--

LOCK TABLES `products_product` WRITE;
/*!40000 ALTER TABLE `products_product` DISABLE KEYS */;
INSERT INTO `products_product` VALUES ('09697da68b7642a3b495a56c4f45858d','Vòng tay Vàng trắng đính đá','vong-tay-vang-trng-djinh-dja','AD-LT-003','Nàng tinh tế tựa như đóa hoa nhỏ xinh, thoáng nhìn là chẳng thể nào quên với thiết kế vòng tay. Chất liệu vàng 10K cá tính, đá ECZ trắng hiện đại kết hợp với những đường cong duyên dáng tạo nên một tổng thể sản phẩm sắc sảo mà mềm mại.\r\n\r\nThanh thoát trong chiếc đầm ôm nhẹ tôn dáng, yêu kiều quyến rũ cùng trang sức ECZ bắt mắt, nàng sẽ thu hút tất cả ánh nhìn. Với vẻ đẹp của sự tự tin ấy, nguồn năng lượng tích cực đầy tin yêu của nàng sẽ được lan toả ở bất cứ nơi nào nàng đến.',17670000,15874000,'active',1,'products/thumbnails/gvxmxmw000051-vong-tay-vang-trang-10k-dinh-da-ecz-pnj-1.png','2026-12-12 17:46:19.467600','2026-12-18 05:25:13.258777',3,6,21.10),('17c5749c95b44b26bc5b0b79a3eed354','Nhẫn cưới Vàng 99,9% (24K) Đính Ngọc trai Freshwate','nhn-ci-vang-999-24k-djinh-ngc-trai-freshwate','AD-NHAN-003','Sự kết hợp hài hòa giữa nét đẹp truyền thống của vàng 24K nguyên chất và vẻ dịu dàng, thuần khiết của ngọc trai nước ngọt, mang đến một thiết kế tinh tế và giàu ý nghĩa cho ngày trọng đại.\r\n\r\nChất liệu vàng 99,9% (24K) giá trị: Không chỉ mang sắc vàng ấm áp, nổi bật trong lễ cưới, chất liệu vàng 24K còn có giá trị tích lũy bền vững theo thời gian.\r\n\r\nÝ nghĩa gắn kết viên mãn: Ngọc trai tượng trưng cho tình yêu thuần khiết và hạnh phúc tròn đầy, hòa quyện cùng sắc vàng son sắt như lời chúc phúc cho cuộc sống hôn nhân bền lâu.',10680000,9980000,'active',1,'products/thumbnails/nhan-cuoi-vang-999-24k-dinh-ngoc-trai-freshwater-pnj-1.png','2026-12-12 15:29:38.466876','2026-12-12 17:18:41.131276',1,3,6.83),('21dc65c1dd0042fcbc9707680bedbebb','Bông tai Vàng 75% (18K) Đính đá ECZ','bong-tai-vang-75-18k-djinh-dja-ecz','AD-BT-003','Sở hữu các thiết kế có kiểu dáng nhỏ xinh như bông hoa, trái tim, bươm bướm,... kết hợp những viên đá ECZ lấp lánh, Ánh Dương mang đến những đôi bông tai xinh xắn dành cho các cô nàng ưa chuộng phong cách minimalist.\r\n\r\nĐiểm đặc biệt của món trang sức này chính là chất liệu vàng 74% (18K), không chỉ đem đến giá thành hợp lý mà còn là tài sản tích trữ bền vững trong tương lai.',3108000,250460,'active',1,'products/thumbnails/sp-gbxmxmy011786-bong-tai-vang-333-8k-dinh-da-ecz-style-by-pnj-1.png','2026-12-12 17:05:42.341169','2026-12-12 17:05:42.341169',4,1,3.50),('5628ec85114d4fdfb15d6229893c6169','Lắc tay Bạc','lc-tay-bc','AD-LT-001','Charm ADSilver cao cấp đi theo xu hướng D.I.Y đang rất được ưa chuộng với các bạn yêu thích thời trang. ADSilver giới thiệu bộ sưu tập charm với thiết kế độc đáo khác lạ giúp bạn gái diện lên những chiếc vòng xinh xắn độc đáo không bao giờ \"lỗi mốt\" trong mắt người đối diện, giúp phái đẹp càng trở nên tự tin thể hiện chính mình.',1795000,1564000,'active',1,'products/thumbnails/sp-sl0000k060014-lac-tay-bac-pnjsilver-01.png','2026-12-12 17:34:36.519282','2026-12-12 17:34:36.519282',3,4,37.07),('5a57108eb6784ff1bbca674fcc5e76ff','Dây chuyền Vàng Trắng Ý 75% (18K)','day-chuyn-vang-trng-y-75-18k','AD-DAY-004','Bằng việc kết hợp chất liệu vàng  Ý 75% (18K) cùng thiết kế tinh tế, sợi dây chuyền chính là điểm nhấn nổi bật, tô điểm thêm vẻ đẹp thanh lịch và duyên dáng cho nàng. Dây đeo mảnh thích hợp với những bộ trang phục có nhiều họa tiết, đồng thời tạo điểm nhìn cân bằng với các phụ kiện to bản khác.\r\n\r\nDù diện lên bộ cánh dạ tiệc hay đơn giản là oufit thường ngày, chiếc dây chuyền sẽ tạo điểm nhấn tuyệt đối xung quanh xương quai xanh và khơi gợi ánh nhìn xung quanh.',18220000,15120000,'active',1,'products/thumbnails/day-chuyen-vang-trang-y-75-18k-pnj-1.png','2026-12-12 16:53:38.686830','2026-12-12 16:53:38.686830',2,1,11.20),('647ddeb4349346118000bb22ce819182','Bông tai Bạc đính đá STYLE','bong-tai-bc-djinh-dja-stle','AD-BT-002','Bông tai bạc được thiết kế kiểu dáng cá tính ,tinh tế với điểm nhấn đính đá trên chất liệu bạc 92.5, sáng lấp lánh làm nền tạo điểm nhấn giúp tôn lên vẻ đẹp của nàng xinh, gây ấn tượng với nhiều người xung quanh.\r\n\r\nDù là cuộc gặp mặt cuối năm nhẹ nhàng hay những bữa tiệc sôi động, nàng hãy luôn toát lên vẻ thanh lịch nổi bật cá tính với sự kết hợp hoàn hảo của một chiếc váy đen sang trọng cùng đôi bông tai bạc',1095000,965000,'active',1,'products/thumbnails/sp-sbxm00w000131-bong-tai-bac-dinh-da-style-by-pnj-1.png','2026-12-12 17:02:15.735331','2026-12-12 17:02:15.735331',4,4,3.62),('68d53d1a887b4f5296ebb4c01643cd2e','Nhẫn vàng 18K đính đá','nhn-vang-18k-djinh-dja','AD-NHAN-001','Sở hữu thiết kế trẻ trung cộng hưởng cùng ánh kim quý phái của vàng 18K, chiếc nhẫn tôn lên vẻ đẹp hiện đại và thời thượng của các quý cô, giúp nàng trông thật xinh đẹp rạng rỡ khi trưng diện.\r\n\r\nSở hữu thiết kế đủ mềm mại nhưng lại đầy quyền năng, đủ phá cách như cho một sự khác lạ, vừa mang nét hiện đại, trẻ trung bởi sự rành mạch trong đường nét, lại vừa giữ được sự mềm mại, kiêu sa giữa sự ngẫu hứng cùng vàng và đá, chiếc nhẫn CZ ấn tượng như người phụ nữ trưởng thành với phong cách và con đường riêng để khẳng định bản ngã của chính mình.',5499999,4990000,'active',1,'products/thumbnails/nhan2_hrhfWaO.png','2026-12-11 17:55:43.384237','2026-12-12 17:17:51.314400',1,1,1.50),('6b687b272e0f44c3bacc7c4328fcebcf','Bông tai Bạc đính đá STYLE','bong-tai-bc-djinh-dja-style','AD-BT-001','Bông tai bạc được thiết kế kiểu dáng cá tính ,tinh tế với điểm nhấn đính đá trên chất liệu bạc 92.5, sáng lấp lánh làm nền tạo điểm nhấn giúp tôn lên vẻ đẹp của nàng xinh, gây ấn tượng với nhiều người xung quanh.\r\n\r\nDù là cuộc gặp mặt cuối năm nhẹ nhàng hay những bữa tiệc sôi động, nàng hãy luôn toát lên vẻ thanh lịch nổi bật cá tính với sự kết hợp hoàn hảo của một chiếc váy đen sang trọng cùng đôi bông tai',1095000,975000,'active',1,'products/thumbnails/-bong-tai-bac-dinh-da-style-by-pnj-1.png','2026-12-12 16:58:35.924802','2026-12-12 16:58:35.924802',4,4,4.36),('759c46a3d5654cd59870407ba704510d','Bông tai vàng 24K','bong-tai-vang-24k','AD-BT-004','Mang nét đẹp nữ tính, tinh xảo từ bộ sưu tập THE EMPRESS, Bông tai vàng 24K BTZ048 là lựa chọn lý tưởng cho những ai yêu thích trang sức vàng ta mang sắc vàng ấm áp, rạng rỡ cùng trọng lượng nhẹ nhàng dễ đeo hằng ngày.',8569867,7546233,'active',1,'products/thumbnails/btz04824k1_1782201156.png','2026-12-12 17:14:16.104515','2026-12-12 17:14:16.104515',4,3,2.50),('8e8a4b14c80240eda54b31747b76b329','Mặt dây chuyền Bạc 925 đính đá','mt-day-chuyn-bc-djinh-dja','AD-MDC-002','Được hoàn thiện vẻ đẹp duy mỹ bởi những viên đá lấp lánh đính thủ công lên từng mảnh trang sức, chiếc mặt dây chuyền được chế tác từ chất liệu bạc cao cấp 92.5 kết hợp cùng sự lấp lánh của những viên đá màu trắng, tựa như đóa hoa bừng nở trên bề mặt một cách mỹ miều và tinh tế.\r\n\r\nTôn vinh nét đẹp thanh tú của nàng xinh với chiếc mặt dây chuyền lấp lánh sắc bạc ánh kim cổ điển cùng sắc trắng của viên đá đính kèm, chắc chắn đây sẽ là những gì các nàng cần để luôn tỏa sáng và thu hút mọi ánh nhìn.',345000,298000,'active',1,'products/thumbnails/-mat-day-chuyen-bac-dinh-da-pnjsilver-100.png','2026-12-12 16:18:31.608595','2026-12-12 16:18:59.424532',5,4,1.96),('901e7e58d6964950b3ab3b4f6259dfb6','Dây chuyền unisex Vàng Trắng Ý 75% (18K)','day-chuyn-unisex-vang-trng-y-75-18k','AD-DAY-002','Bằng việc kết hợp chất liệu vàng  Ý 75% (18K) cùng thiết kế tinh tế, sợi dây chuyền chính là điểm nhấn nổi bật, tô điểm thêm vẻ đẹp thanh lịch và duyên dáng cho nàng. Dây đeo mảnh thích hợp với những bộ trang phục có nhiều họa tiết, đồng thời tạo điểm nhìn cân bằng với các phụ kiện to bản khác.\r\n\r\nDù diện lên bộ cánh dạ tiệc hay đơn giản là oufit thường ngày, chiếc dây chuyền sẽ tạo điểm nhấn tuyệt đối xung quanh xương quai xanh và khơi gợi ánh nhìn xung quanh.',55689000,50475000,'active',1,'products/thumbnails/day-chuyen-unisex-vang-trang-y-75-18k-pnj-1.png','2026-12-12 16:47:53.294725','2026-12-12 16:47:53.294725',2,1,46.62),('a1ec4f99261b48299267039a91508e01','Gloria Bông tai vàng 18K','gloria-bong-tai-vang-18k','AD-BT-005','Mang nét đẹp nữ tính, tinh xảo từ bộ sưu tập Gloria, Bông tai vàng 18K là lựa chọn lý tưởng cho những ai yêu thích trang sức vàng ta mang sắc vàng ấm áp, rạng rỡ cùng trọng lượng nhẹ nhàng dễ đeo hằng ngày.',5132000,4851200,'active',1,'products/thumbnails/btz034vv1_1777366400.png','2026-12-12 17:22:57.750116','2026-12-12 17:22:57.751186',4,1,2.15),('bad00881013f4d4d8497ec2d50596c11','Nhẫn nam Vàng 75% (18K) đính đá ECZ','nhn-nam-vang-75-18k-djinh-dja-ecz','AD-NHAN-004','Dù ở lứa tuổi nào, theo phong cách cổ điển hay hiện đại thì sắc màu của những viên đá ECZ màu trắng vẫn luôn biết \"chiều lòng\" các tín đồ thời trang. Mô phỏng nét lịch lãm của quý ông, chiếc nhẫn vàng  mới  nhẹ nhàng kết đính những viên đá trắng tròn trịa trên chất vàng 18K, mang đến sản phẩm đầy tinh tế, tôn lên vẻ ngoài của phái mạnh.',38290000,35980000,'active',1,'products/thumbnails/nhan-nam-vang-18k.png','2026-12-12 15:56:55.423425','2026-12-12 17:19:03.102940',1,1,27.80),('c8d9196fcbc348648f30e99f19be1f3e','Mặt dây chuyền Bạc 925 đính đá','mt-day-chuyn-bc-925-djinh-dja','AD-MDC-003','Được hoàn thiện vẻ đẹp duy mỹ bởi những viên đá lấp lánh đính thủ công lên từng mảnh trang sức, chiếc mặt dây chuyền được chế tác từ chất liệu bạc cao cấp 92.5 kết hợp cùng sự lấp lánh của những viên đá màu trắng, tựa như đóa hoa bừng nở trên bề mặt một cách mỹ miều và tinh tế.\r\n\r\nTôn vinh nét đẹp thanh tú của nàng xinh với chiếc mặt dây chuyền lấp lánh sắc bạc ánh kim cổ điển cùng sắc trắng của viên đá đính kèm, chắc chắn đây sẽ là những gì các nàng cần để luôn tỏa sáng và thu hút mọi ánh nhìn.',363000,345000,'active',1,'products/thumbnails/mat-day-chuyen-bac-dinh-da-mau-xanh-pnjsilver-1.png','2026-12-12 16:22:09.202570','2026-12-12 16:22:09.202570',5,4,2.68),('cb6d3e51e4544c6fb93c21a073857a35','Dây chuyền nam Vàng Trắng 74% (18K)','day-chuyn-nam-vang-trng-74-18k','AD-DAY-001','Bằng việc kết hợp chất liệu vàng 74% (18K) cùng thiết kế tinh tế, sợi dây chuyền chính là điểm nhấn nổi bật, tô điểm thêm vẻ đẹp thanh lịch và nam tính cho quý ông. Dây đeo thích hợp với những bộ trang phục tối giản, đồng thời tạo điểm nhìn cân bằng với các phụ kiện khác.\r\nDù diện lên bộ cánh dạ tiệc hay đơn giản là oufit thường ngày, chiếc dây chuyền sẽ tạo điểm nhấn tuyệt đối và khơi gợi ánh nhìn xung quanh.',11552000,10970000,'active',1,'products/thumbnails/day-chuyen-vang-trang-416-10k-mancode-by-pnj-1.png','2026-12-12 16:44:29.122851','2026-12-12 16:44:29.122851',2,6,17.14),('d59fcdc1dd5c4dd6a25066222df4b880','Dây cổ cưới Vàng 99,9% (24K) Đính Ngọc trai Freshwater','day-c-ci-vang-999-24k-djinh-ngc-trai-freshwater','AD-MDC-004','Sự giao thoa hoàn mỹ giữa nét đẹp truyền thống của vàng 24K nguyên chất và vẻ thanh khiết, sang trọng của ngọc trai nước ngọt, tạo nên một tuyệt tác trang sức cưới rạng rỡ cho cô dâu trong ngày trọng đại.\r\nThông điệp gắn kết trọn đời: Ngọc trai tượng trưng cho sự thuần khiết và hạnh phúc viên mãn, kết hợp cùng sắc vàng son sắt như lời chúc phúc cho cuộc sống hôn nhân bền chặt, thăng hoa.',41680000,37800000,'active',1,'products/thumbnails/day-co-cuoi-vang-999-24k-dinh-ngoc-trai-freshwater-pnj-1.png','2026-12-12 16:27:09.228417','2026-12-12 16:32:54.890888',5,3,27.50),('e02e592d94fb4692853ac7ba04af92b4','Mặt dây chuyền Vàng 41,6% (18K) Đính đá','mt-day-chuyn-vang-416-18k-djinh-dja','AD-MDC-001','Với sự lộng lẫy của những viên đá trắng được đính một cách tỉ mỉ trên thiết kế đầy tinh xảo, chiếc mặt dây chuyền đính đá  sẽ cùng nàng kiêu hãnh tỏa sáng trên mọi bước đường. Sở hữu kiểu dáng tròn, nhỏ nhắn bằng vàng 78% (18K), chiếc mặt dây như sinh ra là dành cho quý cô ưa chuộng phong cách hiện đại.\r\n\r\nĐặc biệt, những cô nàng công sở còn có thể diện cho mình một số phụ kiện cùng kiểu để tăng thêm tính thời trang, tạo điểm nhấn nổi bật. Và chắc chắn rằng, đồng nghiệp sẽ trầm trồ về gu thời trang chất lừ, thu hút và vẫn cực thanh lịch của nàng.',5410000,4500000,'active',1,'products/thumbnails/mat-day-chuyen-vang-416-10k-dinh-da-ecz-pnj-1.png','2026-12-12 16:13:03.389638','2026-12-12 16:13:22.250236',5,1,2.40),('f2e7212046564da5bc0e0031aea1df72','Dây chuyền Vàng 99,9% (24K)','day-chuyn-vang-999-24k','AD-DAY-003','Bằng việc kết hợp chất liệu vàng 99,9% (24K) cùng thiết kế tinh tế, sợi dây chuyền chính là điểm nhấn nổi bật, tô điểm thêm vẻ đẹp thanh lịch và duyên dáng cho nàng. Dây đeo thích hợp với những bộ trang phục có nhiều họa tiết, đồng thời tạo điểm nhìn cân bằng với các phụ kiện khác.\r\n\r\nDù diện lên bộ cánh dạ tiệc hay đơn giản là oufit thường ngày, chiếc dây chuyền sẽ tạo điểm nhấn tuyệt đối xung quanh xương quai xanh và khơi gợi ánh nhìn xung quanh.',52542000,49352000,'active',1,'products/thumbnails/day-chuyen-vang-999-24k-pnj-1.png','2026-12-12 16:51:27.754924','2026-12-12 16:51:27.754924',2,3,34.83),('f40033b794f74e98a29507a1cc0e0a10','Nhẫn cưới Vàng 75% (18K) đính đá ECZ Chung Đôi','nhn-ci-vang-75-18k-djinh-dja-ecz-chung-djoi','AD-NHAN-002','Chắc hẳn ai cũng biết rằng, nhẫn cưới là kỉ vật vô cùng thiêng liêng và mang ý nghĩa vô cùng quan trọng trong lễ cưới. Nó không chỉ là món trang sức mà hơn hết mà nó còn mang nhiều ý nghĩa sâu sắc. Khi đã đeo trên tay chiếc nhẫn cưới thì mỗi người phải có trách nhiệm với cuộc sống hôn nhân do đó, nhẫn chính là biểu tượng của sự chung thủy, sắt son và là minh chứng cho tình yêu của đôi lứa.\r\nNhẫn Ánh Dương khoác lên mình thiết kế thời thượng và sang trọng với sự kết hợp của đá ECZ – Swarovski có độ tán sắc rực rỡ như kim cương cùng chất liệu vàng 18K, tạo nên vẻ đẹp tinh tế và sang trọng cho sản phẩm nhẫn cưới Chung đôi.',6300000,5990000,'active',0,'products/thumbnails/nhan-cuoi-vang-18k.png','2026-12-12 15:12:48.425591','2026-12-12 17:18:16.724348',1,1,4.81),('fc3232df30754505a7040011a33daa57','Lắc tay Bạc đính đá','lc-tay-bc-djinh-dja','AD-LT-002','Chiếc lắc tay từ STYLE By AnhDuong được chế tác từ bạc mang tính ứng dụng cao kết hợp kiểu dáng phá cách. Điều này giúp sản phẩm thổi màu thời thượng và cá tính vào phong cách của các bạn trẻ. Cũng vì tính ứng dụng cao mà hiện nay, bạc đang được đông đảo chị em ưa chuộng.\r\n\r\nMột chiếc vòng tay hay chiếc lắc bạc nhỏ xinh sẽ là những phụ kiện ưu tiên hàng đầu của các nàng. Tuy sở hữu thiết kế không đính đá nhưng khi kết hợp cùng những bộ cánh dạo phố hay tiệc tùng, STYLE By AnhDuong tin chắc rằng, nàng sẽ trông thật sự nổi bật và thu hút sự chú ý xung quanh.',1075000,987500,'active',1,'products/thumbnails/sp-slztztk000002-lac-tay-bac-dinh-da-pnjsilver-1.png','2026-12-12 17:39:23.174317','2026-12-12 17:39:23.174317',3,4,9.65);
/*!40000 ALTER TABLE `products_product` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products_productimage`
--

DROP TABLE IF EXISTS `products_productimage`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products_productimage` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `image` varchar(100) NOT NULL,
  `alt_text` varchar(200) NOT NULL,
  `is_primary` tinyint(1) NOT NULL,
  `order` int unsigned NOT NULL,
  `product_id` char(32) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `products_productimage_product_id_e747596a_fk_products_product_id` (`product_id`),
  CONSTRAINT `products_productimage_product_id_e747596a_fk_products_product_id` FOREIGN KEY (`product_id`) REFERENCES `products_product` (`id`),
  CONSTRAINT `products_productimage_chk_1` CHECK ((`order` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=78 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products_productimage`
--

LOCK TABLES `products_productimage` WRITE;
/*!40000 ALTER TABLE `products_productimage` DISABLE KEYS */;
INSERT INTO `products_productimage` VALUES (1,'products/images/-nhan-vang-18k-dinh-da.png','',1,2,'68d53d1a887b4f5296ebb4c01643cd2e'),(2,'products/images/nhan-vang-18k-dinh-da-cz-pnj-3.png','',1,3,'68d53d1a887b4f5296ebb4c01643cd2e'),(3,'products/images/nhan-vang-18k-dinh-da-cz-pnj-3.jpg','',1,4,'68d53d1a887b4f5296ebb4c01643cd2e'),(4,'products/images/nhan2.png','',1,1,'68d53d1a887b4f5296ebb4c01643cd2e'),(5,'products/images/nhan-cuoi-vang-18k_ivH8sZR.png','',1,1,'f40033b794f74e98a29507a1cc0e0a10'),(6,'products/images/nhan_cuoi_18k_21.png','',1,2,'f40033b794f74e98a29507a1cc0e0a10'),(7,'products/images/nhan_cuoi_18k_22.png','',1,3,'f40033b794f74e98a29507a1cc0e0a10'),(8,'products/images/nhan_cuoi_18k_23.jpg','',1,4,'f40033b794f74e98a29507a1cc0e0a10'),(9,'products/images/nhan-cuoi-vang-999-24k-dinh-ngoc-trai-freshwater-pnj-1.png','',1,1,'17c5749c95b44b26bc5b0b79a3eed354'),(10,'products/images/nhan-cuoi-vang-999-24k-dinh-ngoc-trai-freshwater-pnj-3.png','',1,2,'17c5749c95b44b26bc5b0b79a3eed354'),(11,'products/images/nhan-cuoi-vang-999-24k-dinh-ngoc-trai-freshwater-pnj-2.png','',1,3,'17c5749c95b44b26bc5b0b79a3eed354'),(12,'products/images/nhan-cuoi-vang-999-24k-dinh-ngoc-trai-freshwater-pnj-3.jpg','',1,4,'17c5749c95b44b26bc5b0b79a3eed354'),(13,'products/images/nhan-nam-vang-18k_12ziXPI.png','',1,1,'bad00881013f4d4d8497ec2d50596c11'),(14,'products/images/nhan-nam-vang-18k-dinh-da-ecz-pnj-2.png','',1,2,'bad00881013f4d4d8497ec2d50596c11'),(15,'products/images/nhan-nam-vang-18k-dinh-da-ecz-pnj-3.png','',1,3,'bad00881013f4d4d8497ec2d50596c11'),(16,'products/images/nhan-nam-vang-18k-dinh-da-ecz-pnj-3.jpg','',1,4,'bad00881013f4d4d8497ec2d50596c11'),(17,'products/images/mat-day-chuyen-vang-416-10k-dinh-da-ecz-pnj-1.png','',1,1,'e02e592d94fb4692853ac7ba04af92b4'),(18,'products/images/mat-day-chuyen-vang-416-10k-dinh-da-ecz-pnj-2.png','',1,2,'e02e592d94fb4692853ac7ba04af92b4'),(19,'products/images/mat-day-chuyen-vang-416-10k-dinh-da-ecz-pnj-3.png','',1,3,'e02e592d94fb4692853ac7ba04af92b4'),(20,'products/images/mat-day-chuyen-vang-416-10k-dinh-da-ecz-pnj-3.jpg','',1,4,'e02e592d94fb4692853ac7ba04af92b4'),(21,'products/images/GMXMXMY010502_2.jpg','',1,5,'e02e592d94fb4692853ac7ba04af92b4'),(22,'products/images/-mat-day-chuyen-bac-dinh-da-pnjsilver-100.png','',1,1,'8e8a4b14c80240eda54b31747b76b329'),(23,'products/images/mat-day-chuyen-bac-dinh-da-pnjsilver-2.png','',1,2,'8e8a4b14c80240eda54b31747b76b329'),(24,'products/images/-mat-day-chuyen-bac-dinh-da-pnjsilver-3.jpg','',1,3,'8e8a4b14c80240eda54b31747b76b329'),(25,'products/images/mat-day-chuyen-bac-dinh-da-mau-xanh-pnjsilver-1.png','',1,1,'c8d9196fcbc348648f30e99f19be1f3e'),(26,'products/images/mat-day-chuyen-bac-dinh-da-mau-xanh-pnjsilver-2.png','',1,2,'c8d9196fcbc348648f30e99f19be1f3e'),(27,'products/images/mat-day-chuyen-bac-dinh-da-mau-xanh-pnjsilver-3.png','',1,3,'c8d9196fcbc348648f30e99f19be1f3e'),(28,'products/images/mat-day-chuyen-bac-dinh-da-mau-xanh-pnjsilver-3.jpg','',1,4,'c8d9196fcbc348648f30e99f19be1f3e'),(29,'products/images/mat-day-chuyen-bac-dinh-da-mau-xanh-pnjsilver-2.jpg','',1,5,'c8d9196fcbc348648f30e99f19be1f3e'),(30,'products/images/day-co-cuoi-vang-999-24k-dinh-ngoc-trai-freshwater-pnj-1.png','',1,1,'d59fcdc1dd5c4dd6a25066222df4b880'),(31,'products/images/day-co-cuoi-vang-999-24k-dinh-ngoc-trai-freshwater-pnj-2.png','',1,2,'d59fcdc1dd5c4dd6a25066222df4b880'),(32,'products/images/day-co-cuoi-vang-999-24k-dinh-ngoc-trai-freshwater-pnj-3.png','',1,3,'d59fcdc1dd5c4dd6a25066222df4b880'),(33,'products/images/day-co-cuoi-vang-999-24k-dinh-ngoc-trai-freshwater-pnj-2.jpg','',1,4,'d59fcdc1dd5c4dd6a25066222df4b880'),(34,'products/images/day-chuyen-vang-trang-416-10k-mancode-by-pnj-1.png','',1,1,'cb6d3e51e4544c6fb93c21a073857a35'),(35,'products/images/-day-chuyen-vang-trang-416-10k-mancode-by-pnj-2.png','',1,2,'cb6d3e51e4544c6fb93c21a073857a35'),(36,'products/images/day-chuyen-vang-trang-416-10k-mancode-by-pnj-3.png','',1,3,'cb6d3e51e4544c6fb93c21a073857a35'),(37,'products/images/-day-chuyen-vang-trang-416-10k-mancode-by-pnj-5.png','',1,4,'cb6d3e51e4544c6fb93c21a073857a35'),(38,'products/images/day-chuyen-unisex-vang-trang-y-75-18k-pnj-1.png','',1,1,'901e7e58d6964950b3ab3b4f6259dfb6'),(39,'products/images/day-chuyen-unisex-vang-trang-y-75-18k-pnj-2.png','',1,2,'901e7e58d6964950b3ab3b4f6259dfb6'),(40,'products/images/day-chuyen-unisex-vang-trang-y-75-18k-pnj-3.jpg','',1,3,'901e7e58d6964950b3ab3b4f6259dfb6'),(41,'products/images/day-chuyen-unisex-vang-trang-y-75-18k-pnj-2.jpg','',1,4,'901e7e58d6964950b3ab3b4f6259dfb6'),(42,'products/images/day-chuyen-vang-999-24k-pnj-1.png','',1,1,'f2e7212046564da5bc0e0031aea1df72'),(43,'products/images/-day-chuyen-vang-999-24k-pnj-2.png','',1,2,'f2e7212046564da5bc0e0031aea1df72'),(44,'products/images/day-chuyen-vang-999-24k-pnj-3.jpg','',1,3,'f2e7212046564da5bc0e0031aea1df72'),(45,'products/images/day-chuyen-vang-999-24k-pnj-1.jpg','',1,4,'f2e7212046564da5bc0e0031aea1df72'),(46,'products/images/day-chuyen-vang-trang-y-75-18k-pnj-1.png','',1,1,'5a57108eb6784ff1bbca674fcc5e76ff'),(47,'products/images/-day-chuyen-vang-trang-y-75-18k-pnj-2.png','',1,2,'5a57108eb6784ff1bbca674fcc5e76ff'),(48,'products/images/day-chuyen-vang-trang-y-75-18k-pnj-3.jpg','',1,3,'5a57108eb6784ff1bbca674fcc5e76ff'),(49,'products/images/-bong-tai-bac-dinh-da-style-by-pnj-1.png','',1,1,'6b687b272e0f44c3bacc7c4328fcebcf'),(50,'products/images/sp-sbxmxmw000176-bong-tai-bac-dinh-da-style-by-pnj-2.png','',1,2,'6b687b272e0f44c3bacc7c4328fcebcf'),(51,'products/images/on-sbxmxmw000176-bong-tai-bac-dinh-da-style-by-pnj-3.jpg','',1,3,'6b687b272e0f44c3bacc7c4328fcebcf'),(52,'products/images/on-sbxmxmw000176-bong-tai-bac-dinh-da-style-by-pnj-2.jpg','',1,4,'6b687b272e0f44c3bacc7c4328fcebcf'),(53,'products/images/sp-sbxm00w000131-bong-tai-bac-dinh-da-style-by-pnj-1.png','',1,1,'647ddeb4349346118000bb22ce819182'),(54,'products/images/sp-sbxm00w000131-bong-tai-bac-dinh-da-style-by-pnj-2.png','',1,2,'647ddeb4349346118000bb22ce819182'),(55,'products/images/on-sbxm00w000131-bong-tai-bac-dinh-da-style-by-pnj-3.jpg','',1,3,'647ddeb4349346118000bb22ce819182'),(56,'products/images/on-sbxm00w000131-bong-tai-bac-dinh-da-style-by-pnj-2.jpg','',1,4,'647ddeb4349346118000bb22ce819182'),(57,'products/images/sp-gbxmxmy011786-bong-tai-vang-333-8k-dinh-da-ecz-style-by-pnj-1.png','',1,1,'21dc65c1dd0042fcbc9707680bedbebb'),(58,'products/images/sp-gbxmxmy011786-bong-tai-vang-333-8k-dinh-da-ecz-style-by-pnj-2.png','',1,2,'21dc65c1dd0042fcbc9707680bedbebb'),(59,'products/images/on-gbxmxmy011786-bong-tai-vang-333-8k-dinh-da-ecz-style-by-pnj-3.jpg','',1,3,'21dc65c1dd0042fcbc9707680bedbebb'),(60,'products/images/on-gbxmxmy011786-bong-tai-vang-333-8k-dinh-da-ecz-style-by-pnj-2.jpg','',1,4,'21dc65c1dd0042fcbc9707680bedbebb'),(61,'products/images/btz04824k1_1782201156.png','',1,1,'759c46a3d5654cd59870407ba704510d'),(62,'products/images/btz04824k5_1782201155.png','',1,2,'759c46a3d5654cd59870407ba704510d'),(63,'products/images/btz034vv1_1777366400.png','',1,1,'a1ec4f99261b48299267039a91508e01'),(64,'products/images/btz034vv6_1777366418.png','',1,2,'a1ec4f99261b48299267039a91508e01'),(65,'products/images/btz034vt3_1777366412.jpg','',1,3,'a1ec4f99261b48299267039a91508e01'),(66,'products/images/btz034vt2_1777366411.jpg','',1,4,'a1ec4f99261b48299267039a91508e01'),(67,'products/images/sp-sl0000k060014-lac-tay-bac-pnjsilver-01.png','',1,1,'5628ec85114d4fdfb15d6229893c6169'),(68,'products/images/sp-sl0000k060014-lac-tay-bac-pnjsilver-02.png','',1,2,'5628ec85114d4fdfb15d6229893c6169'),(69,'products/images/sp-sl0000k060014-lac-tay-bac-pnjsilver-03.png','',1,3,'5628ec85114d4fdfb15d6229893c6169'),(70,'products/images/on-sl0000k060014-lac-tay-bac-pnjsilver-03.jpg','',1,4,'5628ec85114d4fdfb15d6229893c6169'),(71,'products/images/sp-slztztk000002-lac-tay-bac-dinh-da-pnjsilver-1.png','',0,0,'fc3232df30754505a7040011a33daa57'),(72,'products/images/sp-slztztk000002-lac-tay-bac-dinh-da-pnjsilver-2.png','',0,0,'fc3232df30754505a7040011a33daa57'),(73,'products/images/on-slztztk000002-lac-tay-bac-dinh-da-pnjsilver-3.jpg','',0,0,'fc3232df30754505a7040011a33daa57'),(74,'products/images/gvxmxmw000051-vong-tay-vang-trang-10k-dinh-da-ecz-pnj-1.png','',1,1,'09697da68b7642a3b495a56c4f45858d'),(75,'products/images/gvxmxmw000051-vong-tay-vang-trang-10k-dinh-da-ecz-pnj-2.png','',1,2,'09697da68b7642a3b495a56c4f45858d'),(76,'products/images/on-gvxmxmw000051-vong-tay-vang-trang-10k-dinh-da-ecz-pnj-3.jpg','',1,3,'09697da68b7642a3b495a56c4f45858d'),(77,'products/images/on-gvxmxmw000051-vong-tay-vang-trang-10k-dinh-da-ecz-pnj-2.jpg','',1,4,'09697da68b7642a3b495a56c4f45858d');
/*!40000 ALTER TABLE `products_productimage` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products_productreview`
--

DROP TABLE IF EXISTS `products_productreview`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products_productreview` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `rating` smallint unsigned NOT NULL,
  `comment` longtext NOT NULL,
  `is_verified_purchase` tinyint(1) NOT NULL,
  `created_at` datetime(6) NOT NULL,
  `product_id` char(32) NOT NULL,
  `user_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `products_productreview_product_id_user_id_8cc1724b_uniq` (`product_id`,`user_id`),
  KEY `products_productreview_user_id_5c551aaa_fk_auth_user_id` (`user_id`),
  CONSTRAINT `products_productrevi_product_id_7e81c4a6_fk_products_` FOREIGN KEY (`product_id`) REFERENCES `products_product` (`id`),
  CONSTRAINT `products_productreview_user_id_5c551aaa_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`),
  CONSTRAINT `products_productreview_chk_1` CHECK ((`rating` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products_productreview`
--

LOCK TABLES `products_productreview` WRITE;
/*!40000 ALTER TABLE `products_productreview` DISABLE KEYS */;
INSERT INTO `products_productreview` VALUES (1,5,'Hàng của anhduong thì luôn tin tưởng vào chất lượng rồi, sẽ tiếp tục ủng hộ',1,'2026-12-12 17:48:14.792394','09697da68b7642a3b495a56c4f45858d',1);
/*!40000 ALTER TABLE `products_productreview` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products_productvariant`
--

DROP TABLE IF EXISTS `products_productvariant`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products_productvariant` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `size` varchar(30) NOT NULL,
  `stock_quantity` int unsigned NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `product_id` char(32) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_product_size` (`product_id`,`size`),
  CONSTRAINT `products_productvari_product_id_d9c22902_fk_products_` FOREIGN KEY (`product_id`) REFERENCES `products_product` (`id`),
  CONSTRAINT `products_productvariant_chk_1` CHECK ((`stock_quantity` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products_productvariant`
--

LOCK TABLES `products_productvariant` WRITE;
/*!40000 ALTER TABLE `products_productvariant` DISABLE KEYS */;
INSERT INTO `products_productvariant` VALUES (1,'10',20,1,'68d53d1a887b4f5296ebb4c01643cd2e'),(2,'9',10,1,'f40033b794f74e98a29507a1cc0e0a10'),(3,'7',8,1,'17c5749c95b44b26bc5b0b79a3eed354'),(4,'14',15,1,'bad00881013f4d4d8497ec2d50596c11'),(5,'12',15,1,'68d53d1a887b4f5296ebb4c01643cd2e'),(6,'14',8,1,'68d53d1a887b4f5296ebb4c01643cd2e'),(7,'10',5,1,'f40033b794f74e98a29507a1cc0e0a10'),(8,'12',7,1,'f40033b794f74e98a29507a1cc0e0a10'),(9,'14',8,1,'f40033b794f74e98a29507a1cc0e0a10'),(10,'8',5,1,'17c5749c95b44b26bc5b0b79a3eed354'),(11,'9',7,1,'17c5749c95b44b26bc5b0b79a3eed354'),(12,'11',8,1,'17c5749c95b44b26bc5b0b79a3eed354'),(13,'12',10,1,'17c5749c95b44b26bc5b0b79a3eed354'),(14,'15',5,1,'bad00881013f4d4d8497ec2d50596c11'),(15,'16',7,1,'bad00881013f4d4d8497ec2d50596c11'),(16,'17',2,1,'bad00881013f4d4d8497ec2d50596c11'),(17,'18',4,1,'bad00881013f4d4d8497ec2d50596c11'),(18,'20',3,1,'bad00881013f4d4d8497ec2d50596c11'),(19,'16',1,1,'5628ec85114d4fdfb15d6229893c6169'),(20,'17',2,1,'5628ec85114d4fdfb15d6229893c6169'),(21,'18',3,1,'5628ec85114d4fdfb15d6229893c6169'),(22,'16',2,1,'fc3232df30754505a7040011a33daa57'),(23,'17',3,1,'fc3232df30754505a7040011a33daa57'),(24,'50',2,1,'09697da68b7642a3b495a56c4f45858d'),(25,'51',2,1,'09697da68b7642a3b495a56c4f45858d'),(26,'52',2,1,'09697da68b7642a3b495a56c4f45858d'),(27,'53',2,1,'09697da68b7642a3b495a56c4f45858d');
/*!40000 ALTER TABLE `products_productvariant` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `promotions_banner`
--

DROP TABLE IF EXISTS `promotions_banner`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `promotions_banner` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `title` varchar(200) NOT NULL,
  `image` varchar(100) NOT NULL,
  `link` varchar(200) NOT NULL,
  `description` longtext NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `order` int unsigned NOT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  PRIMARY KEY (`id`),
  CONSTRAINT `promotions_banner_chk_1` CHECK ((`order` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `promotions_banner`
--

LOCK TABLES `promotions_banner` WRITE;
/*!40000 ALTER TABLE `promotions_banner` DISABLE KEYS */;
INSERT INTO `promotions_banner` VALUES (1,'Tỏa sáng vẻ đẹp riêng','banners/ban1.jpg','','Bộ sưu tập vàng 18K',1,1,NULL,NULL),(2,'Trang sức cưới','banners/42734b1466240aa7a4cbf4ca930b1a24.jpg','','Trang sức cho ngày trọng đại',1,2,NULL,NULL),(3,'Thương hiệu','banners/ban3_RHOYgxF.jpg','','Ánh Dương – Tinh hoa trang sức',1,3,NULL,NULL),(4,'Trang sức bạc','banners/ban4.jpg','','Thanh lịch trong từng khoảnh khắc',1,4,NULL,NULL);
/*!40000 ALTER TABLE `promotions_banner` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `promotions_coupon`
--

DROP TABLE IF EXISTS `promotions_coupon`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `promotions_coupon` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `code` varchar(50) NOT NULL,
  `description` longtext NOT NULL,
  `discount_type` varchar(10) NOT NULL,
  `discount_value` decimal(10,2) NOT NULL,
  `min_order_amount` decimal(15,0) NOT NULL,
  `max_discount_amount` decimal(15,0) DEFAULT NULL,
  `usage_limit` int DEFAULT NULL,
  `used_count` int NOT NULL,
  `start_date` datetime(6) NOT NULL,
  `end_date` datetime(6) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `code` (`code`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `promotions_coupon`
--

LOCK TABLES `promotions_coupon` WRITE;
/*!40000 ALTER TABLE `promotions_coupon` DISABLE KEYS */;
INSERT INTO `promotions_coupon` VALUES (1,'ADWELCOME10','Chào mừng khách hàng mới','percent',10.00,1000000,500000,1,-1,'2026-12-12 18:18:37.000000','2026-12-13 18:18:39.000000',1),(2,'TET2027','Ưu đãi mừng năm mới','percent',15.00,3000000,1000000,1,0,'2026-12-12 18:19:57.000000','2026-12-13 18:20:01.000000',1),(3,'GOLD500K','Ưu đãi trang sức vàng','fixed',20.00,5000000,0,NULL,50,'2026-12-18 05:27:47.000000','2026-12-25 05:27:51.000000',1);
/*!40000 ALTER TABLE `promotions_coupon` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `promotions_coupon_applicable_categories`
--

DROP TABLE IF EXISTS `promotions_coupon_applicable_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `promotions_coupon_applicable_categories` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `coupon_id` bigint NOT NULL,
  `category_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `promotions_coupon_applic_coupon_id_category_id_1d7dad07_uniq` (`coupon_id`,`category_id`),
  KEY `promotions_coupon_ap_category_id_d1973cf7_fk_products_` (`category_id`),
  CONSTRAINT `promotions_coupon_ap_category_id_d1973cf7_fk_products_` FOREIGN KEY (`category_id`) REFERENCES `products_category` (`id`),
  CONSTRAINT `promotions_coupon_ap_coupon_id_3f97488b_fk_promotion` FOREIGN KEY (`coupon_id`) REFERENCES `promotions_coupon` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `promotions_coupon_applicable_categories`
--

LOCK TABLES `promotions_coupon_applicable_categories` WRITE;
/*!40000 ALTER TABLE `promotions_coupon_applicable_categories` DISABLE KEYS */;
/*!40000 ALTER TABLE `promotions_coupon_applicable_categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `promotions_coupon_applicable_products`
--

DROP TABLE IF EXISTS `promotions_coupon_applicable_products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `promotions_coupon_applicable_products` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `coupon_id` bigint NOT NULL,
  `product_id` char(32) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `promotions_coupon_applic_coupon_id_product_id_c0f6a3ab_uniq` (`coupon_id`,`product_id`),
  KEY `promotions_coupon_ap_product_id_d6c97935_fk_products_` (`product_id`),
  CONSTRAINT `promotions_coupon_ap_coupon_id_1b54efd9_fk_promotion` FOREIGN KEY (`coupon_id`) REFERENCES `promotions_coupon` (`id`),
  CONSTRAINT `promotions_coupon_ap_product_id_d6c97935_fk_products_` FOREIGN KEY (`product_id`) REFERENCES `products_product` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `promotions_coupon_applicable_products`
--

LOCK TABLES `promotions_coupon_applicable_products` WRITE;
/*!40000 ALTER TABLE `promotions_coupon_applicable_products` DISABLE KEYS */;
/*!40000 ALTER TABLE `promotions_coupon_applicable_products` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-18 13:34:58
