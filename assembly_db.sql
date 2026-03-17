-- MySQL dump 10.13  Distrib 9.5.0, for macos26.0 (arm64)
--
-- Host: localhost    Database: assembly_db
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
) ENGINE=InnoDB AUTO_INCREMENT=65 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_permission`
--

LOCK TABLES `auth_permission` WRITE;
/*!40000 ALTER TABLE `auth_permission` DISABLE KEYS */;
INSERT INTO `auth_permission` VALUES (1,'Can add log entry',1,'add_logentry'),(2,'Can change log entry',1,'change_logentry'),(3,'Can delete log entry',1,'delete_logentry'),(4,'Can view log entry',1,'view_logentry'),(5,'Can add permission',2,'add_permission'),(6,'Can change permission',2,'change_permission'),(7,'Can delete permission',2,'delete_permission'),(8,'Can view permission',2,'view_permission'),(9,'Can add group',3,'add_group'),(10,'Can change group',3,'change_group'),(11,'Can delete group',3,'delete_group'),(12,'Can view group',3,'view_group'),(13,'Can add user',4,'add_user'),(14,'Can change user',4,'change_user'),(15,'Can delete user',4,'delete_user'),(16,'Can view user',4,'view_user'),(17,'Can add content type',5,'add_contenttype'),(18,'Can change content type',5,'change_contenttype'),(19,'Can delete content type',5,'delete_contenttype'),(20,'Can view content type',5,'view_contenttype'),(21,'Can add session',6,'add_session'),(22,'Can change session',6,'change_session'),(23,'Can delete session',6,'delete_session'),(24,'Can view session',6,'view_session'),(25,'Can add elected',7,'add_elected'),(26,'Can change elected',7,'change_elected'),(27,'Can delete elected',7,'delete_elected'),(28,'Can view elected',7,'view_elected'),(29,'Can add location',8,'add_location'),(30,'Can change location',8,'change_location'),(31,'Can delete location',8,'delete_location'),(32,'Can view location',8,'view_location'),(33,'Can add party',9,'add_party'),(34,'Can change party',9,'change_party'),(35,'Can delete party',9,'delete_party'),(36,'Can view party',9,'view_party'),(37,'Can add province',10,'add_province'),(38,'Can change province',10,'change_province'),(39,'Can delete province',10,'delete_province'),(40,'Can view province',10,'view_province'),(41,'Can add national assembly',11,'add_nationalassembly'),(42,'Can change national assembly',11,'change_nationalassembly'),(43,'Can delete national assembly',11,'delete_nationalassembly'),(44,'Can view national assembly',11,'view_nationalassembly'),(45,'Can add person',12,'add_person'),(46,'Can change person',12,'change_person'),(47,'Can delete person',12,'delete_person'),(48,'Can view person',12,'view_person'),(49,'Can add provincial assembly',13,'add_provincialassembly'),(50,'Can change provincial assembly',13,'change_provincialassembly'),(51,'Can delete provincial assembly',13,'delete_provincialassembly'),(52,'Can view provincial assembly',13,'view_provincialassembly'),(53,'Can add resolution',14,'add_resolution'),(54,'Can change resolution',14,'change_resolution'),(55,'Can delete resolution',14,'delete_resolution'),(56,'Can view resolution',14,'view_resolution'),(57,'Can add national cabinet',15,'add_nationalcabinet'),(58,'Can change national cabinet',15,'change_nationalcabinet'),(59,'Can delete national cabinet',15,'delete_nationalcabinet'),(60,'Can view national cabinet',15,'view_nationalcabinet'),(61,'Can add provincial cabinet',16,'add_provincialcabinet'),(62,'Can change provincial cabinet',16,'change_provincialcabinet'),(63,'Can delete provincial cabinet',16,'delete_provincialcabinet'),(64,'Can view provincial cabinet',16,'view_provincialcabinet');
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
INSERT INTO `auth_user` VALUES (1,'pbkdf2_sha256$1000000$1FDLgMuzWEjY3OpW7V58x4$R8KbGUoHB9LkF9r8ycc9tW5KXEuaddpcfOfKR+QWBpM=','2025-12-20 12:08:45.700007',1,'alisubhani','','','alisubhani@gmail.com',1,1,'2025-12-20 12:08:04.337142');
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
) ENGINE=InnoDB AUTO_INCREMENT=47 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_admin_log`
--

LOCK TABLES `django_admin_log` WRITE;
/*!40000 ALTER TABLE `django_admin_log` DISABLE KEYS */;
INSERT INTO `django_admin_log` VALUES (1,'2025-12-20 19:32:11.429451','9','Education Minister - Punjab',1,'[{\"added\": {}}]',16,1),(2,'2025-12-22 09:53:47.248865','10','Deputy Speaker - Punjab',1,'[{\"added\": {}}]',16,1),(3,'2025-12-24 18:58:18.932669','5','IT Policy',2,'[{\"changed\": {\"fields\": [\"Status\"]}}]',14,1),(4,'2025-12-24 19:00:09.338261','7','President - Asif Rehman',1,'[{\"added\": {}}]',15,1),(5,'2025-12-25 08:16:10.789289','9','Resolution object (9)',2,'[{\"changed\": {\"fields\": [\"Description\", \"Proposer\", \"Provincial assembly\", \"National assembly\", \"Status\"]}}]',14,1),(6,'2025-12-25 09:42:32.791394','11','kgjfdrts',3,'',14,1),(7,'2025-12-25 09:43:20.270968','12','hkguyfydtrd',3,'',14,1),(8,'2025-12-25 09:45:15.179406','13','khbjkhfhdtrs',3,'',14,1),(9,'2025-12-25 10:24:28.296060','14','jgvyfyjrdjyth',3,'',14,1),(10,'2025-12-25 18:05:50.061601','11','Chief Minister - Sindh',1,'[{\"added\": {}}]',16,1),(11,'2025-12-25 20:14:54.725227','8','Deputy Speaker - Rizwan Hussain',1,'[{\"added\": {}}]',15,1),(12,'2025-12-25 20:16:26.093285','9','Education Minister - Waqar Butt',1,'[{\"added\": {}}]',15,1),(13,'2025-12-25 20:16:59.510645','10','Health Minister - Junaid Yousaf',1,'[{\"added\": {}}]',15,1),(14,'2025-12-25 20:17:54.876688','11','Law Minister - Farhan Sheikh',1,'[{\"added\": {}}]',15,1),(15,'2025-12-25 20:18:33.683776','12','Information Minister - Kashif Qureshi',1,'[{\"added\": {}}]',15,1),(16,'2025-12-25 20:18:58.844593','13','Federal Minister - Naveed Akhtar',1,'[{\"added\": {}}]',15,1),(17,'2025-12-25 20:23:25.470647','12','Provincial Minister - Punjab',1,'[{\"added\": {}}]',16,1),(18,'2025-12-25 20:24:16.395297','13','Finance Minister - Punjab',1,'[{\"added\": {}}]',16,1),(19,'2025-12-25 20:26:11.102452','14','Health Minister - Punjab',1,'[{\"added\": {}}]',16,1),(20,'2025-12-25 20:26:56.831184','15','Agriculture Minister - Punjab',1,'[{\"added\": {}}]',16,1),(21,'2025-12-25 20:27:33.579304','16','Law Minister - Punjab',1,'[{\"added\": {}}]',16,1),(22,'2025-12-25 20:28:21.716902','17','Information Minister - Punjab',1,'[{\"added\": {}}]',16,1),(23,'2025-12-25 20:36:34.044795','18','Deputy Speaker - Sindh',1,'[{\"added\": {}}]',16,1),(24,'2025-12-25 20:38:29.508097','19','Provincial Minister - Sindh',1,'[{\"added\": {}}]',16,1),(25,'2025-12-25 20:39:20.351144','20','Finance Minister - Sindh',1,'[{\"added\": {}}]',16,1),(26,'2025-12-25 20:39:54.722878','21','Education Minister - Sindh',1,'[{\"added\": {}}]',16,1),(27,'2025-12-25 20:40:29.646747','22','Health Minister - Sindh',1,'[{\"added\": {}}]',16,1),(28,'2025-12-25 20:41:11.297850','23','Agriculture Minister - Sindh',1,'[{\"added\": {}}]',16,1),(29,'2025-12-25 20:41:22.639340','24','Law Minister - Sindh',1,'[{\"added\": {}}]',16,1),(30,'2025-12-25 20:41:42.645495','25','Information Minister - Sindh',1,'[{\"added\": {}}]',16,1),(31,'2025-12-25 20:43:56.749286','26','Deputy Speaker - KPK',1,'[{\"added\": {}}]',16,1),(32,'2025-12-25 20:44:08.441347','27','Provincial Minister - KPK',1,'[{\"added\": {}}]',16,1),(33,'2025-12-25 20:44:25.585195','28','Finance Minister - KPK',1,'[{\"added\": {}}]',16,1),(34,'2025-12-25 20:45:02.799862','29','Education Minister - KPK',1,'[{\"added\": {}}]',16,1),(35,'2025-12-25 20:45:29.278350','30','Health Minister - KPK',1,'[{\"added\": {}}]',16,1),(36,'2025-12-25 20:46:43.592056','31','Agriculture Minister - KPK',1,'[{\"added\": {}}]',16,1),(37,'2025-12-25 20:47:12.581094','32','Law Minister - KPK',1,'[{\"added\": {}}]',16,1),(38,'2025-12-25 20:47:30.551998','33','Information Minister - KPK',1,'[{\"added\": {}}]',16,1),(39,'2025-12-25 20:48:16.095670','34','Deputy Speaker - Balochistan',1,'[{\"added\": {}}]',16,1),(40,'2025-12-25 20:48:28.389886','35','Provincial Minister - Balochistan',1,'[{\"added\": {}}]',16,1),(41,'2025-12-25 20:48:42.443244','36','Finance Minister - Balochistan',1,'[{\"added\": {}}]',16,1),(42,'2025-12-25 20:48:59.288773','37','Education Minister - Balochistan',1,'[{\"added\": {}}]',16,1),(43,'2025-12-25 20:49:17.417359','38','Health Minister - Balochistan',1,'[{\"added\": {}}]',16,1),(44,'2025-12-25 20:49:28.856656','39','Law Minister - Balochistan',1,'[{\"added\": {}}]',16,1),(45,'2025-12-25 20:49:47.522811','40','Agriculture Minister - Balochistan',1,'[{\"added\": {}}]',16,1),(46,'2025-12-25 20:49:58.773849','41','Information Minister - Balochistan',1,'[{\"added\": {}}]',16,1);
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
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_content_type`
--

LOCK TABLES `django_content_type` WRITE;
/*!40000 ALTER TABLE `django_content_type` DISABLE KEYS */;
INSERT INTO `django_content_type` VALUES (1,'admin','logentry'),(3,'auth','group'),(2,'auth','permission'),(4,'auth','user'),(5,'contenttypes','contenttype'),(6,'sessions','session'),(7,'system','elected'),(8,'system','location'),(11,'system','nationalassembly'),(15,'system','nationalcabinet'),(9,'system','party'),(12,'system','person'),(10,'system','province'),(13,'system','provincialassembly'),(16,'system','provincialcabinet'),(14,'system','resolution');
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
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_migrations`
--

LOCK TABLES `django_migrations` WRITE;
/*!40000 ALTER TABLE `django_migrations` DISABLE KEYS */;
INSERT INTO `django_migrations` VALUES (1,'contenttypes','0001_initial','2025-12-19 19:41:20.689358'),(2,'auth','0001_initial','2025-12-19 19:41:20.755988'),(3,'admin','0001_initial','2025-12-19 19:41:20.776323'),(4,'admin','0002_logentry_remove_auto_add','2025-12-19 19:41:20.779342'),(5,'admin','0003_logentry_add_action_flag_choices','2025-12-19 19:41:20.781337'),(6,'contenttypes','0002_remove_content_type_name','2025-12-19 19:41:20.799039'),(7,'auth','0002_alter_permission_name_max_length','2025-12-19 19:41:20.807835'),(8,'auth','0003_alter_user_email_max_length','2025-12-19 19:41:20.814401'),(9,'auth','0004_alter_user_username_opts','2025-12-19 19:41:20.816733'),(10,'auth','0005_alter_user_last_login_null','2025-12-19 19:41:20.834301'),(11,'auth','0006_require_contenttypes_0002','2025-12-19 19:41:20.834663'),(12,'auth','0007_alter_validators_add_error_messages','2025-12-19 19:41:20.836913'),(13,'auth','0008_alter_user_username_max_length','2025-12-19 19:41:20.849701'),(14,'auth','0009_alter_user_last_name_max_length','2025-12-19 19:41:20.859969'),(15,'auth','0010_alter_group_name_max_length','2025-12-19 19:41:20.865003'),(16,'auth','0011_update_proxy_permissions','2025-12-19 19:41:20.867400'),(17,'auth','0012_alter_user_first_name_max_length','2025-12-19 19:41:20.877889'),(18,'sessions','0001_initial','2025-12-19 19:41:20.882525'),(19,'system','0001_initial','2025-12-19 19:41:20.989463'),(20,'system','0002_resolution_created_at_resolution_proposer','2025-12-25 08:14:19.914281'),(21,'system','0003_alter_resolution_created_at_and_more','2025-12-25 09:03:46.303397');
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
INSERT INTO `django_session` VALUES ('fm40h7g4qxk3f112hiovscc79f31hbkt','.eJxVjEEOwiAQRe_C2pChHQp16d4zNMMMSNVAUtqV8e7apAvd_vfef6mJtjVPW4vLNIs6K6NOv1sgfsSyA7lTuVXNtazLHPSu6IM2fa0Sn5fD_TvI1PK3dkGC6wnBd2xdsDwigiVwIsAGkAcKRvoBYufQok8eIFpJIzCAT069P9ZcN1w:1vWvlN:DrtGYaw4OJnPXdSaRCVC27z3Fgf_8q4X1PcK4265ONE','2026-01-03 12:08:45.702876');
/*!40000 ALTER TABLE `django_session` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `system_elected`
--

DROP TABLE IF EXISTS `system_elected`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `system_elected` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `elected_type` varchar(3) NOT NULL,
  `term_start` date NOT NULL,
  `term_end` date NOT NULL,
  `person_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `system_elected_person_id_30841525_fk_system_person_id` (`person_id`),
  CONSTRAINT `system_elected_person_id_30841525_fk_system_person_id` FOREIGN KEY (`person_id`) REFERENCES `system_person` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=235 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `system_elected`
--

LOCK TABLES `system_elected` WRITE;
/*!40000 ALTER TABLE `system_elected` DISABLE KEYS */;
INSERT INTO `system_elected` VALUES (1,'MNA','2023-08-01','2028-08-01',1),(2,'MNA','2023-08-01','2028-08-01',2),(3,'MNA','2023-08-01','2028-08-01',3),(4,'MNA','2023-08-01','2028-08-01',4),(5,'MNA','2023-08-01','2028-08-01',5),(6,'MNA','2023-08-01','2028-08-01',6),(7,'MNA','2023-08-01','2028-08-01',7),(8,'MNA','2023-08-01','2028-08-01',8),(9,'MNA','2023-08-01','2028-08-01',9),(10,'MNA','2023-08-01','2028-08-01',10),(11,'MNA','2023-08-01','2028-08-01',11),(12,'MNA','2023-08-01','2028-08-01',12),(13,'MNA','2023-08-01','2028-08-01',13),(14,'MNA','2023-08-01','2028-08-01',14),(15,'MNA','2023-08-01','2028-08-01',15),(16,'MNA','2023-08-01','2028-08-01',16),(17,'MNA','2023-08-01','2028-08-01',17),(18,'MNA','2023-08-01','2028-08-01',18),(19,'MNA','2023-08-01','2028-08-01',19),(20,'MNA','2023-08-01','2028-08-01',20),(21,'MNA','2023-08-01','2028-08-01',21),(22,'MNA','2023-08-01','2028-08-01',22),(23,'MNA','2023-08-01','2028-08-01',23),(24,'MNA','2023-08-01','2028-08-01',24),(25,'MNA','2023-08-01','2028-08-01',25),(26,'MNA','2023-08-01','2028-08-01',26),(27,'MNA','2023-08-01','2028-08-01',27),(28,'MNA','2023-08-01','2028-08-01',28),(29,'MNA','2023-08-01','2028-08-01',29),(30,'MNA','2023-08-01','2028-08-01',30),(31,'MNA','2023-08-01','2028-08-01',31),(32,'MNA','2023-08-01','2028-08-01',32),(33,'MNA','2023-08-01','2028-08-01',33),(34,'MNA','2023-08-01','2028-08-01',34),(35,'MNA','2023-08-01','2028-08-01',35),(36,'MNA','2023-08-01','2028-08-01',36),(37,'MNA','2023-08-01','2028-08-01',37),(38,'MNA','2023-08-01','2028-08-01',38),(39,'MNA','2023-08-01','2028-08-01',39),(40,'MNA','2023-08-01','2028-08-01',40),(41,'MNA','2023-08-01','2028-08-01',41),(42,'MNA','2023-08-01','2028-08-01',42),(43,'MNA','2023-08-01','2028-08-01',43),(44,'MNA','2023-08-01','2028-08-01',44),(45,'MNA','2023-08-01','2028-08-01',45),(46,'MNA','2023-08-01','2028-08-01',46),(47,'MNA','2023-08-01','2028-08-01',47),(48,'MNA','2023-08-01','2028-08-01',48),(49,'MNA','2023-08-01','2028-08-01',49),(50,'MNA','2023-08-01','2028-08-01',50),(51,'MNA','2023-08-01','2028-08-01',51),(52,'MNA','2023-08-01','2028-08-01',52),(53,'MNA','2023-08-01','2028-08-01',53),(54,'MNA','2023-08-01','2028-08-01',54),(55,'MNA','2023-08-01','2028-08-01',55),(56,'MNA','2023-08-01','2028-08-01',56),(57,'MNA','2023-08-01','2028-08-01',57),(58,'MNA','2023-08-01','2028-08-01',58),(59,'MNA','2023-08-01','2028-08-01',59),(60,'MNA','2023-08-01','2028-08-01',60),(61,'MNA','2023-08-01','2028-08-01',61),(62,'MPA','2023-08-01','2028-08-01',62),(63,'MPA','2023-08-01','2028-08-01',63),(64,'MPA','2023-08-01','2028-08-01',64),(65,'MPA','2023-08-01','2028-08-01',65),(66,'MPA','2023-08-01','2028-08-01',66),(68,'MPA','2023-08-01','2028-08-01',68),(69,'MPA','2023-08-01','2028-08-01',69),(70,'MPA','2023-08-01','2028-08-01',70),(71,'MPA','2023-08-01','2028-08-01',71),(72,'MPA','2023-08-01','2028-08-01',72),(73,'MPA','2023-08-01','2028-08-01',73),(74,'MPA','2023-08-01','2028-08-01',74),(75,'MPA','2023-08-01','2028-08-01',75),(76,'MPA','2023-08-01','2028-08-01',76),(77,'MPA','2023-08-01','2028-08-01',77),(78,'MPA','2023-08-01','2028-08-01',78),(79,'MPA','2023-08-01','2028-08-01',79),(80,'MPA','2023-08-01','2028-08-01',80),(81,'MPA','2023-08-01','2028-08-01',81),(82,'MPA','2023-08-01','2028-08-01',82),(83,'MPA','2023-08-01','2028-08-01',83),(84,'MPA','2023-08-01','2028-08-01',84),(85,'MPA','2023-08-01','2028-08-01',85),(86,'MPA','2023-08-01','2028-08-01',86),(87,'MPA','2023-08-01','2028-08-01',87),(88,'MPA','2023-08-01','2028-08-01',88),(89,'MPA','2023-08-01','2028-08-01',89),(90,'MPA','2023-08-01','2028-08-01',90),(91,'MPA','2023-08-01','2028-08-01',91),(92,'MPA','2023-08-01','2028-08-01',92),(93,'MPA','2023-08-01','2028-08-01',93),(94,'MPA','2023-08-01','2028-08-01',94),(95,'MPA','2023-08-01','2028-08-01',95),(96,'MPA','2023-08-01','2028-08-01',96),(97,'MPA','2023-08-01','2028-08-01',97),(98,'MPA','2023-08-01','2028-08-01',98),(99,'MPA','2023-08-01','2028-08-01',99),(100,'MPA','2023-08-01','2028-08-01',100),(101,'MPA','2023-08-01','2028-08-01',101),(102,'MPA','2023-08-01','2028-08-01',102),(103,'MPA','2023-08-01','2028-08-01',103),(104,'MPA','2023-08-01','2028-08-01',104),(105,'MPA','2023-08-01','2028-08-01',105),(106,'MPA','2023-08-01','2028-08-01',106),(108,'MPA','2023-08-01','2028-08-01',108),(109,'MPA','2023-08-01','2028-08-01',109),(110,'MPA','2023-08-01','2028-08-01',110),(111,'MPA','2023-08-01','2028-08-01',111),(112,'MPA','2023-08-01','2028-08-01',112),(113,'MPA','2023-08-01','2028-08-01',113),(114,'MPA','2023-08-01','2028-08-01',114),(115,'MPA','2023-08-01','2028-08-01',115),(116,'MPA','2023-08-01','2028-08-01',116),(117,'MPA','2023-08-01','2028-08-01',117),(118,'MPA','2023-08-01','2028-08-01',118),(119,'MPA','2023-08-01','2028-08-01',119),(120,'MPA','2023-08-01','2028-08-01',120),(121,'MPA','2023-08-01','2028-08-01',121),(122,'MPA','2023-08-01','2028-08-01',122),(123,'MPA','2023-08-01','2028-08-01',123),(124,'MPA','2023-08-01','2028-08-01',124),(125,'MPA','2023-08-01','2028-08-01',125),(126,'MPA','2023-08-01','2028-08-01',126),(127,'MPA','2023-08-01','2028-08-01',127),(128,'MPA','2023-08-01','2028-08-01',128),(129,'MPA','2023-08-01','2028-08-01',129),(130,'MPA','2023-08-01','2028-08-01',130),(131,'MPA','2023-08-01','2028-08-01',131),(132,'MPA','2023-08-01','2028-08-01',132),(133,'MPA','2023-08-01','2028-08-01',133),(134,'MPA','2023-08-01','2028-08-01',134),(135,'MPA','2023-08-01','2028-08-01',135),(136,'MPA','2023-08-01','2028-08-01',136),(137,'MPA','2023-08-01','2028-08-01',137),(138,'MPA','2023-08-01','2028-08-01',138),(139,'MPA','2023-08-01','2028-08-01',139),(140,'MPA','2023-08-01','2028-08-01',140),(141,'MPA','2023-08-01','2028-08-01',141),(143,'MPA','2023-08-01','2028-08-01',143),(144,'MPA','2023-08-01','2028-08-01',144),(145,'MPA','2023-08-01','2028-08-01',145),(146,'MPA','2023-08-01','2028-08-01',146),(147,'MPA','2023-08-01','2028-08-01',147),(148,'MPA','2023-08-01','2028-08-01',148),(149,'MPA','2023-08-01','2028-08-01',149),(150,'MPA','2023-08-01','2028-08-01',150),(151,'MPA','2023-08-01','2028-08-01',151),(152,'MPA','2023-08-01','2028-08-01',152),(153,'MPA','2023-08-01','2028-08-01',153),(154,'MPA','2023-08-01','2028-08-01',154),(155,'MPA','2023-08-01','2028-08-01',155),(156,'MPA','2023-08-01','2028-08-01',156),(157,'MPA','2023-08-01','2028-08-01',157),(158,'MPA','2023-08-01','2028-08-01',158),(159,'MPA','2023-08-01','2028-08-01',159),(160,'MPA','2023-08-01','2028-08-01',160),(161,'MPA','2023-08-01','2028-08-01',161),(162,'MPA','2023-08-01','2028-08-01',162),(163,'MPA','2023-08-01','2028-08-01',163),(164,'MPA','2023-08-01','2028-08-01',164),(165,'MPA','2023-08-01','2028-08-01',165),(166,'MPA','2023-08-01','2028-08-01',166),(167,'MPA','2023-08-01','2028-08-01',167),(168,'MPA','2023-08-01','2028-08-01',168),(169,'MPA','2023-08-01','2028-08-01',169),(170,'MPA','2023-08-01','2028-08-01',170),(171,'MPA','2023-08-01','2028-08-01',171),(172,'MPA','2023-08-01','2028-08-01',172),(173,'MPA','2023-08-01','2028-08-01',173),(174,'MPA','2023-08-01','2028-08-01',174),(175,'MPA','2023-08-01','2028-08-01',175),(176,'MPA','2023-08-01','2028-08-01',176),(177,'MPA','2023-08-01','2028-08-01',177),(178,'MPA','2023-08-01','2028-08-01',178),(179,'MPA','2023-08-01','2028-08-01',179),(180,'MPA','2023-08-01','2028-08-01',180),(184,'MPA','2023-08-01','2028-08-01',184),(185,'MPA','2023-08-01','2028-08-01',185),(186,'MPA','2023-08-01','2028-08-01',186),(187,'MPA','2023-08-01','2028-08-01',187),(188,'MPA','2023-08-01','2028-08-01',188),(189,'MPA','2023-08-01','2028-08-01',189),(190,'MPA','2023-08-01','2028-08-01',190),(191,'MPA','2023-08-01','2028-08-01',191),(192,'MPA','2023-08-01','2028-08-01',192),(193,'MPA','2023-08-01','2028-08-01',193),(194,'MPA','2023-08-01','2028-08-01',194),(195,'MPA','2023-08-01','2028-08-01',195),(196,'MPA','2023-08-01','2028-08-01',196),(197,'MPA','2023-08-01','2028-08-01',197),(198,'MPA','2023-08-01','2028-08-01',198),(199,'MPA','2023-08-01','2028-08-01',199),(200,'MPA','2023-08-01','2028-08-01',200),(201,'MPA','2023-08-01','2028-08-01',201),(202,'MPA','2023-08-01','2028-08-01',202),(203,'MPA','2023-08-01','2028-08-01',203),(204,'MPA','2023-08-01','2028-08-01',204),(205,'MPA','2023-08-01','2028-08-01',205),(206,'MPA','2023-08-01','2028-08-01',206),(207,'MPA','2023-08-01','2028-08-01',207),(208,'MPA','2023-08-01','2028-08-01',208),(209,'MPA','2023-08-01','2028-08-01',209),(210,'MPA','2023-08-01','2028-08-01',210),(211,'MPA','2023-08-01','2028-08-01',211),(212,'MPA','2023-08-01','2028-08-01',212),(213,'MPA','2023-08-01','2028-08-01',213),(214,'MPA','2023-08-01','2028-08-01',214),(215,'MPA','2023-08-01','2028-08-01',215),(216,'MPA','2023-08-01','2028-08-01',216),(217,'MPA','2023-08-01','2028-08-01',217),(218,'MPA','2023-08-01','2028-08-01',218),(219,'MPA','2023-08-01','2028-08-01',219),(220,'MPA','2023-08-01','2028-08-01',220),(221,'MPA','2023-08-01','2028-08-01',221),(225,'MPA','2023-08-01','2028-08-01',225),(226,'MPA','2021-12-22','2024-12-22',226),(227,'MPA','2022-12-10','2025-12-01',227),(228,'MNA','2021-12-01','2025-12-02',228),(229,'MPA','2020-12-01','2025-12-03',229),(230,'MPA','2021-12-17','2026-04-10',230),(231,'MPA','2023-01-21','2025-01-07',231),(232,'MPA','2022-01-09','2026-01-16',232),(233,'MPA','2023-01-01','2026-01-08',233),(234,'MPA','2020-06-19','2026-06-19',234);
/*!40000 ALTER TABLE `system_elected` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `system_location`
--

DROP TABLE IF EXISTS `system_location`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `system_location` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `city` varchar(100) NOT NULL,
  `constituency_number` int NOT NULL,
  `province_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `system_location_province_id_constituency_number_370b4162_uniq` (`province_id`,`constituency_number`),
  CONSTRAINT `system_location_province_id_16948923_fk_system_province_id` FOREIGN KEY (`province_id`) REFERENCES `system_province` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=55 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `system_location`
--

LOCK TABLES `system_location` WRITE;
/*!40000 ALTER TABLE `system_location` DISABLE KEYS */;
INSERT INTO `system_location` VALUES (1,'Lahore',101,1),(2,'Faisalabad',102,1),(3,'Rawalpindi',103,1),(4,'Gujranwala',104,1),(5,'Karachi',201,2),(6,'Hyderabad',202,2),(7,'Sukkur',203,2),(8,'Larkana',204,2),(9,'Peshawar',301,3),(10,'Mardan',302,3),(11,'Abbottabad',303,3),(12,'Quetta',401,4),(13,'Gwadar',402,4),(14,'Turbat',403,4),(15,'Multan',105,1),(16,'Sialkot',106,1),(17,'Sahiwal',107,1),(18,'Bahawalpur',108,1),(19,'Okara',109,1),(20,'Kasur',110,1),(21,'Jhelum',111,1),(22,'Gujrat',112,1),(23,'Sheikhupura',113,1),(24,'Rahim Yar Khan',114,1),(25,'Mirpur Khas',205,2),(26,'Nawabshah',206,2),(27,'Thatta',207,2),(28,'Badin',208,2),(29,'Umerkot',209,2),(30,'Jacobabad',210,2),(31,'Shikarpur',211,2),(32,'Dadu',212,2),(33,'Tando Adam',213,2),(34,'Khairpur',214,2),(35,'Swat',304,3),(36,'Charsadda',305,3),(37,'Nowshera',306,3),(38,'Kohat',307,3),(39,'Bannu',308,3),(40,'Dera Ismail Khan',309,3),(41,'Mansehra',310,3),(42,'Haripur',311,3),(43,'Lower Dir',312,3),(44,'Upper Dir',313,3),(45,'Khuzdar',404,4),(46,'Chaman',405,4),(47,'Zhob',406,4),(48,'Sibi',407,4),(49,'Dera Bugti',408,4),(50,'Kalat',409,4),(51,'Panjgur',410,4),(52,'Awaran',411,4),(53,'Lasbela',412,4),(54,'Kech',413,4);
/*!40000 ALTER TABLE `system_location` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `system_nationalassembly`
--

DROP TABLE IF EXISTS `system_nationalassembly`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `system_nationalassembly` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `elected_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `elected_id` (`elected_id`),
  CONSTRAINT `system_nationalassembly_elected_id_0c0cd80a_fk_system_elected_id` FOREIGN KEY (`elected_id`) REFERENCES `system_elected` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=63 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `system_nationalassembly`
--

LOCK TABLES `system_nationalassembly` WRITE;
/*!40000 ALTER TABLE `system_nationalassembly` DISABLE KEYS */;
INSERT INTO `system_nationalassembly` VALUES (1,1),(2,2),(3,3),(4,4),(5,5),(6,6),(7,7),(8,8),(9,9),(10,10),(11,11),(12,12),(13,13),(14,14),(15,15),(16,16),(17,17),(18,18),(19,19),(20,20),(21,21),(22,22),(23,23),(24,24),(25,25),(26,26),(27,27),(28,28),(29,29),(30,30),(31,31),(32,32),(33,33),(34,34),(35,35),(36,36),(37,37),(38,38),(39,39),(40,40),(41,41),(42,42),(43,43),(44,44),(45,45),(46,46),(47,47),(48,48),(49,49),(50,50),(51,51),(52,52),(53,53),(54,54),(55,55),(56,56),(57,57),(58,58),(59,59),(60,60),(61,61),(62,228);
/*!40000 ALTER TABLE `system_nationalassembly` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `system_nationalcabinet`
--

DROP TABLE IF EXISTS `system_nationalcabinet`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `system_nationalcabinet` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `role` varchar(50) NOT NULL,
  `elected_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `system_nationalcabinet_role_elected_id_c64de585_uniq` (`role`,`elected_id`),
  KEY `system_nationalcabinet_elected_id_485e8f7c_fk_system_elected_id` (`elected_id`),
  CONSTRAINT `system_nationalcabinet_elected_id_485e8f7c_fk_system_elected_id` FOREIGN KEY (`elected_id`) REFERENCES `system_elected` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `system_nationalcabinet`
--

LOCK TABLES `system_nationalcabinet` WRITE;
/*!40000 ALTER TABLE `system_nationalcabinet` DISABLE KEYS */;
INSERT INTO `system_nationalcabinet` VALUES (6,'Defense Minister',6),(8,'Deputy Speaker',13),(9,'Education Minister',19),(13,'Federal Minister',11),(3,'Finance Minister',3),(5,'Foreign Minister',29),(10,'Health Minister',20),(12,'Information Minister',32),(4,'Interior Minister',10),(11,'Law Minister',15),(7,'President',14),(1,'Prime Minister',2),(2,'Speaker',228);
/*!40000 ALTER TABLE `system_nationalcabinet` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `system_party`
--

DROP TABLE IF EXISTS `system_party`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `system_party` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `party_name` varchar(100) NOT NULL,
  `party_leader` varchar(100) NOT NULL,
  `founded_date` date NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `party_name` (`party_name`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `system_party`
--

LOCK TABLES `system_party` WRITE;
/*!40000 ALTER TABLE `system_party` DISABLE KEYS */;
INSERT INTO `system_party` VALUES (1,'PTI','Imran Khan','1996-04-25'),(2,'PML-N','Nawaz Sharif','1988-01-01'),(3,'PPP','Bilawal Bhutto','1967-11-30'),(4,'MQM','Khalid Maqbool','1984-03-18'),(5,'JUI-F','Fazal ur Rehman','1988-01-01'),(6,'ANP','Aimal Wali','1986-07-31'),(7,'BNP','Akhtar Mengal','1996-01-01'),(8,'PML-Q','Chaudhry Shujaat','2002-01-01'),(9,'JI','Siraj ul Haq','1941-08-26'),(10,'IPP','Abdul Aleem Khan','2023-06-01');
/*!40000 ALTER TABLE `system_party` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `system_person`
--

DROP TABLE IF EXISTS `system_person`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `system_person` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `full_name` varchar(100) NOT NULL,
  `cnic` varchar(15) NOT NULL,
  `gender` varchar(6) NOT NULL,
  `date_of_birth` date NOT NULL,
  `location_id` bigint NOT NULL,
  `party_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `cnic` (`cnic`),
  KEY `system_person_location_id_89741487_fk_system_location_id` (`location_id`),
  KEY `system_person_party_id_c2a2120f_fk_system_party_id` (`party_id`),
  CONSTRAINT `system_person_location_id_89741487_fk_system_location_id` FOREIGN KEY (`location_id`) REFERENCES `system_location` (`id`),
  CONSTRAINT `system_person_party_id_c2a2120f_fk_system_party_id` FOREIGN KEY (`party_id`) REFERENCES `system_party` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=235 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `system_person`
--

LOCK TABLES `system_person` WRITE;
/*!40000 ALTER TABLE `system_person` DISABLE KEYS */;
INSERT INTO `system_person` VALUES (1,'Ali Raza','35201-1000001-1','Male','1966-01-01',2,2),(2,'Ahmed Tariq','35201-1000002-2','Male','1967-01-01',1,1),(3,'Bilal Abbas','35201-1000003-3','Male','1968-01-01',4,1),(4,'Usman Baloch','35201-1000004-4','Male','1969-01-01',5,5),(5,'Hamza Haider','35201-1000005-5','Male','1970-01-01',6,6),(6,'Faisal Chaudhry','35201-1000006-6','Male','1971-01-01',7,7),(7,'Zain Latif','35201-1000007-7','Male','1972-01-01',8,8),(8,'Saad Khan shah','35201-1000008-8','Male','1973-01-01',1,1),(9,'Imran Iqbal shah','35201-1000009-9','Male','1974-01-01',1,1),(10,'Kashif Qureshi','35201-1000010-0','Male','1975-01-01',11,1),(11,'Naveed Akhtar','35201-1000011-1','Male','1976-01-01',12,2),(12,'Salman Malik','35201-1000012-2','Male','1977-01-01',13,3),(13,'Rizwan Hussain','35201-1000013-3','Male','1978-01-01',14,4),(14,'Asif Rehman','35201-1000014-4','Male','1979-01-01',1,5),(15,'Farhan Sheikh','35201-1000015-5','Male','1980-01-01',2,6),(16,'Adnan Mehmood','35201-1000016-6','Male','1981-01-01',3,7),(17,'Hassan Siddiqui','35201-1000017-7','Male','1982-01-01',4,8),(18,'Shahbaz Shah','35201-1000018-8','Male','1983-01-01',5,9),(19,'Waqar Butt','35201-1000019-9','Male','1984-01-01',6,10),(20,'Junaid Yousaf','35201-1000020-0','Male','1985-01-01',7,1),(21,'Ali Raza','35201-1000021-1','Male','1986-01-01',8,2),(22,'Ahmed Tariq','35201-1000022-2','Male','1987-01-01',9,3),(23,'Bilal Abbas','35201-1000023-3','Male','1988-01-01',10,4),(24,'Usman Baloch','35201-1000024-4','Male','1989-01-01',11,5),(25,'Hamza Haider','35201-1000025-5','Male','1965-01-01',12,6),(26,'Faisal Chaudhry','35201-1000026-6','Male','1966-01-01',13,7),(27,'Zain Latif','35201-1000027-7','Male','1967-01-01',14,8),(28,'Saad Khan','35201-1000028-8','Male','1968-01-01',1,9),(29,'Imran Iqbal','35201-1000029-9','Male','1969-01-01',2,10),(30,'Kashif Qureshi','35201-1000030-0','Male','1970-01-01',3,1),(31,'Naveed Akhtar','35201-1000031-1','Male','1971-01-01',4,2),(32,'Salman Malik','35201-1000032-2','Male','1972-01-01',7,5),(33,'Rizwan Hussain','35201-1000033-3','Male','1973-01-01',6,4),(34,'Asif Rehman','35201-1000034-4','Male','1974-01-01',7,5),(35,'Farhan Sheikh','35201-1000035-5','Male','1975-01-01',8,6),(36,'Adnan Mehmood','35201-1000036-6','Male','1976-01-01',9,7),(37,'Hassan Siddiqui','35201-1000037-7','Male','1977-01-01',10,8),(38,'Shahbaz Shah','35201-1000038-8','Male','1978-01-01',11,9),(39,'Waqar Butt','35201-1000039-9','Male','1979-01-01',12,10),(40,'Junaid Yousaf','35201-1000040-0','Male','1980-01-01',13,1),(41,'Ali Raza','35201-1000041-1','Male','1981-01-01',14,2),(42,'Ahmed Tariq','35201-1000042-2','Male','1982-01-01',1,3),(43,'Bilal Abbas','35201-1000043-3','Male','1983-01-01',2,4),(44,'Usman Baloch','35201-1000044-4','Male','1984-01-01',3,5),(45,'Hamza Haider','35201-1000045-5','Male','1985-01-01',4,6),(46,'Faisal Chaudhry','35201-1000046-6','Male','1986-01-01',5,7),(47,'Zain Latif','35201-1000047-7','Male','1987-01-01',6,8),(48,'Saad Khan','35201-1000048-8','Male','1988-01-01',7,9),(49,'Imran Iqbal','35201-1000049-9','Male','1989-01-01',8,10),(50,'Kashif Qureshi','35201-1000050-0','Male','1965-01-01',9,1),(51,'Naveed Akhtar','35201-1000051-1','Male','1966-01-01',10,2),(52,'Salman Malik','35201-1000052-2','Male','1967-01-01',11,3),(53,'Rizwan Hussain','35201-1000053-3','Male','1968-01-01',12,4),(54,'Asif Rehman','35201-1000054-4','Male','1969-01-01',13,5),(55,'Farhan Sheikh','35201-1000055-5','Male','1970-01-01',14,6),(56,'Adnan Mehmood','35201-1000056-6','Male','1971-01-01',1,7),(57,'Hassan Siddiqui','35201-1000057-7','Male','1972-01-01',2,8),(58,'Shahbaz Shah','35201-1000058-8','Male','1973-01-01',3,9),(59,'Waqar Butt','35201-1000059-9','Male','1974-01-01',4,10),(60,'Junaid Yousaf','35201-1000060-0','Male','1975-01-01',5,1),(61,'Ali Raza','35201-1000061-1','Male','1976-01-01',6,2),(62,'Ahmed Tariq','35201-1000062-2','Male','1977-01-01',17,3),(63,'Bilal Abbas','35201-1000063-3','Male','1978-01-01',15,4),(64,'Usman Baloch','35201-1000064-4','Male','1979-01-01',15,5),(65,'Hamza shah','35201-1000065-5','Male','1980-01-01',1,4),(66,'Faisal Chaudhry','35201-1000066-6','Male','1981-01-01',17,7),(68,'Saad Shah Ali','35201-1000068-8','Male','1983-01-01',1,5),(69,'Imran Iqbal','35201-1000069-9','Male','1984-01-01',14,10),(70,'Kashif Qureshi','35201-1000070-0','Male','1985-01-01',1,1),(71,'Naveed Akhtar','35201-1000071-1','Male','1986-01-01',2,2),(72,'Salman Malik','35201-1000072-2','Male','1987-01-01',3,3),(73,'Rizwan Hussain','35201-1000073-3','Male','1988-01-01',4,4),(74,'Asif Rehman','35201-1000074-4','Male','1989-01-01',5,5),(75,'Farhan Sheikh','35201-1000075-5','Male','1965-01-01',6,6),(76,'Adnan Mehmood','35201-1000076-6','Male','1966-01-01',7,7),(77,'Hassan Siddiqui','35201-1000077-7','Male','1967-01-01',8,8),(78,'Shahbaz Shah','35201-1000078-8','Male','1968-01-01',9,9),(79,'Waqar Butt','35201-1000079-9','Male','1969-01-01',15,6),(80,'Junaid Yousaf','35201-1000080-0','Male','1970-01-01',11,1),(81,'Ali Raza','35201-1000081-1','Male','1971-01-01',12,2),(82,'Ahmed Tariq','35201-1000082-2','Male','1972-01-01',13,3),(83,'Bilal Abbas','35201-1000083-3','Male','1973-01-01',14,4),(84,'Usman Baloch','35201-1000084-4','Male','1974-01-01',1,5),(85,'Hamza Haider','35201-1000085-5','Male','1975-01-01',2,6),(86,'Faisal Chaudhry','35201-1000086-6','Male','1976-01-01',3,7),(87,'Zain Latif','35201-1000087-7','Male','1977-01-01',4,8),(88,'Saad Khan','35201-1000088-8','Male','1978-01-01',5,9),(89,'Imran Iqbal','35201-1000089-9','Male','1979-01-01',6,10),(90,'Kashif Qureshi','35201-1000090-0','Male','1980-01-01',7,1),(91,'Naveed Akhtar','35201-1000091-1','Male','1981-01-01',8,2),(92,'Salman Malik','35201-1000092-2','Male','1982-01-01',9,3),(93,'Rizwan Hussain','35201-1000093-3','Male','1983-01-01',16,4),(94,'Asif Rehman','35201-1000094-4','Male','1984-01-01',11,5),(95,'Farhan Sheikh','35201-1000095-5','Male','1985-01-01',12,6),(96,'Adnan Mehmood','35201-1000096-6','Male','1986-01-01',13,7),(97,'Hassan Siddiqui','35201-1000097-7','Male','1987-01-01',14,8),(98,'Shahbaz Shah','35201-1000098-8','Male','1988-01-01',1,9),(99,'Waqar Butt','35201-1000099-9','Male','1989-01-01',2,10),(100,'Junaid Yousaf','35201-1000100-0','Male','1965-01-01',3,1),(101,'Ali Raza','35201-1000101-1','Male','1966-01-01',4,2),(102,'Ahmed Tariq','35201-1000102-2','Male','1967-01-01',5,3),(103,'Bilal Abbas','35201-1000103-3','Male','1968-01-01',6,4),(104,'Usman Baloch','35201-1000104-4','Male','1969-01-01',7,5),(105,'Hamza Haider','35201-1000105-5','Male','1970-01-01',8,6),(106,'Faisal Chaudhry','35201-1000106-6','Male','1971-01-01',26,7),(108,'Saad Khan','35201-1000108-7','FeMale','1973-01-01',26,1),(109,'Imran Iqbal','35201-1000109-9','Male','1974-01-01',25,10),(110,'Kashif Qureshi','35201-1000110-0','Male','1975-01-01',13,1),(111,'Naveed Akhtar','35201-1000111-1','Male','1976-01-01',27,6),(112,'Salman Malik','35201-1000112-2','Male','1977-01-01',1,3),(113,'Rizwan Hussain','35201-1000113-3','Male','1978-01-01',27,4),(114,'Asif Rehman','35201-1000114-4','Male','1979-01-01',3,5),(115,'Farhan Sheikh','35201-1000115-5','Male','1980-01-01',4,6),(116,'Adnan Mehmood','35201-1000116-6','Male','1981-01-01',5,7),(117,'Hassan Siddiqui','35201-1000117-7','Male','1982-01-01',6,8),(118,'Shahbaz Shah','35201-1000118-8','Male','1983-01-01',7,9),(119,'Waqar Butt','35201-1000119-9','Male','1984-01-01',8,10),(120,'Junaid Yousaf','35201-1000120-0','Male','1985-01-01',9,1),(121,'Ali Raza','35201-1000121-1','Male','1986-01-01',10,2),(122,'Ahmed Tariq','35201-1000122-2','Male','1987-01-01',11,3),(123,'Bilal Abbas','35201-1000123-3','Male','1988-01-01',12,4),(124,'Usman Baloch','35201-1000124-4','Male','1989-01-01',13,5),(125,'Hamza Haider','35201-1000125-5','Male','1965-01-01',25,6),(126,'Faisal Chaudhry','35201-1000126-6','Male','1966-01-01',1,7),(127,'Zain Latif','35201-1000127-7','Male','1967-01-01',2,8),(128,'Saad Khan','35201-1000128-8','Male','1968-01-01',3,9),(129,'Imran Iqbal','35201-1000129-9','Male','1969-01-01',4,10),(130,'Kashif Qureshi','35201-1000130-0','Male','1970-01-01',5,1),(131,'Naveed Akhtar','35201-1000131-1','Male','1971-01-01',6,2),(132,'Salman Malik','35201-1000132-2','Male','1972-01-01',7,3),(133,'Rizwan Hussain','35201-1000133-3','Male','1973-01-01',8,4),(134,'Asif Rehman','35201-1000134-4','Male','1974-01-01',9,5),(135,'Farhan Sheikh','35201-1000135-5','Male','1975-01-01',25,6),(136,'Adnan Mehmood','35201-1000136-6','Male','1976-01-01',26,7),(137,'Hassan Siddiqui','35201-1000137-7','Male','1977-01-01',12,8),(138,'Shahbaz Shah','35201-1000138-8','Male','1978-01-01',13,9),(139,'Waqar Butt','35201-1000139-9','Male','1979-01-01',14,10),(140,'Junaid Yousaf','35201-1000140-0','Male','1980-01-01',1,1),(141,'Ali Raza','35201-1000141-1','Male','1981-01-01',2,2),(143,'Bilal Abbas','35201-1000143-3','Male','1983-01-01',4,4),(144,'Usman Baloch','35201-1000144-4','Male','1984-01-01',5,5),(145,'Hamza Haider','35201-1000145-5','Male','1985-01-01',6,6),(146,'Faisal Chaudhry','35201-1000146-6','Male','1986-01-01',7,7),(147,'Zain Latif','35201-1000147-7','Male','1987-01-01',9,1),(148,'Saad Khan','35201-1000148-8','Male','1988-01-01',9,9),(149,'Imran Iqbal','35201-1000149-9','Male','1989-01-01',10,10),(150,'Kashif Qureshi','35201-1000150-0','Male','1965-01-01',11,1),(151,'Naveed Akhtar','35201-1000151-1','Male','1966-01-01',36,2),(152,'Salman Malik','35201-1000152-2','Male','1967-01-01',39,3),(153,'Rizwan Hussain','35201-1000153-3','Male','1968-01-01',14,4),(154,'Asif Rehman','35201-1000154-4','Male','1969-01-01',1,5),(155,'Farhan Sheikh','35201-1000155-5','Male','1970-01-01',2,6),(156,'Adnan Mehmood','35201-1000156-6','Male','1971-01-01',3,7),(157,'Hassan Siddiqui','35201-1000157-7','Male','1972-01-01',4,8),(158,'Shahbaz Shah','35201-1000158-8','Male','1973-01-01',5,9),(159,'Waqar Butt','35201-1000159-9','Male','1974-01-01',6,10),(160,'Junaid Yousaf','35201-1000160-0','Male','1975-01-01',7,1),(161,'Ali Raza','35201-1000161-1','Male','1976-01-01',8,2),(162,'Ahmed Tariq','35201-1000162-2','Male','1977-01-01',9,3),(163,'Bilal Abbas','35201-1000163-3','Male','1978-01-01',10,4),(164,'Usman Baloch','35201-1000164-4','Male','1979-01-01',11,5),(165,'Hamza Haider','35201-1000165-5','Male','1980-01-01',12,6),(166,'Faisal Chaudhry','35201-1000166-6','Male','1981-01-01',13,7),(167,'Zain Latif','35201-1000167-7','Male','1982-01-01',14,8),(168,'Saad Khan','35201-1000168-8','Male','1983-01-01',1,9),(169,'Imran Iqbal','35201-1000169-9','Male','1984-01-01',2,10),(170,'Kashif Qureshi','35201-1000170-0','Male','1985-01-01',3,1),(171,'Naveed Akhtar','35201-1000171-1','Male','1986-01-01',4,2),(172,'Salman Malik','35201-1000172-2','Male','1987-01-01',5,3),(173,'Rizwan Hussain','35201-1000173-3','Male','1988-01-01',6,4),(174,'Asif Rehman','35201-1000174-4','Male','1989-01-01',7,5),(175,'Farhan Sheikh','35201-1000175-5','Male','1965-01-01',8,6),(176,'Adnan Mehmood','35201-1000176-6','Male','1966-01-01',9,7),(177,'Hassan Siddiqui','35201-1000177-7','Male','1967-01-01',10,8),(178,'Shahbaz Shah','35201-1000178-8','Male','1968-01-01',11,9),(179,'Waqar Butt','35201-1000179-9','Male','1969-01-01',12,10),(180,'Junaid Yousaf','35201-1000180-0','Male','1970-01-01',13,1),(184,'Usman Baloch','35201-1000184-4','Male','1974-01-01',3,5),(185,'Hamza Haider','35201-1000185-5','Male','1975-01-01',4,6),(186,'Faisal Chaudhry','35201-1000186-6','Male','1976-01-01',5,7),(187,'Zain Latif','35201-1000187-7','Male','1977-01-01',6,8),(188,'Saad Khan','35201-1000188-8','Male','1978-01-01',7,9),(189,'Imran Iqbal','35201-1000189-9','Male','1979-01-01',8,10),(190,'Kashif Qureshi','35201-1000190-0','Male','1980-01-01',9,1),(191,'Naveed Akhtar','35201-1000191-1','Male','1981-01-01',10,2),(192,'Salman Malik','35201-1000192-2','Male','1982-01-01',11,3),(193,'Rizwan Hussain','35201-1000193-3','Male','1983-01-01',12,4),(194,'Asif Rehman','35201-1000194-4','Male','1984-01-01',13,5),(195,'Farhan Sheikh','35201-1000195-5','Male','1985-01-01',14,6),(196,'Adnan Mehmood','35201-1000196-6','Male','1986-01-01',1,7),(197,'Hassan Siddiqui','35201-1000197-7','Male','1987-01-01',2,8),(198,'Shahbaz Shah','35201-1000198-8','Male','1988-01-01',3,9),(199,'Waqar Butt','35201-1000199-9','Male','1989-01-01',4,10),(200,'Junaid Yousaf','35201-1000200-0','Male','1965-01-01',5,1),(201,'Ali Raza','35201-1000201-1','Male','1966-01-01',6,2),(202,'Ahmed Tariq','35201-1000202-2','Male','1967-01-01',7,3),(203,'Bilal Abbas','35201-1000203-3','Male','1968-01-01',8,4),(204,'Usman Baloch','35201-1000204-4','Male','1969-01-01',9,5),(205,'Hamza Haider','35201-1000205-5','Male','1970-01-01',10,6),(206,'Faisal Chaudhry','35201-1000206-6','Male','1971-01-01',11,7),(207,'Zain Latif','35201-1000207-7','Male','1972-01-01',12,8),(208,'Saad Khan','35201-1000208-8','Male','1973-01-01',13,9),(209,'Imran Iqbal','35201-1000209-9','Male','1974-01-01',14,10),(210,'Kashif Qureshi','35201-1000210-0','Male','1975-01-01',1,1),(211,'Naveed Akhtar','35201-1000211-1','Male','1976-01-01',2,2),(212,'Salman Malik','35201-1000212-2','Male','1977-01-01',3,3),(213,'Rizwan Hussain','35201-1000213-3','Male','1978-01-01',4,4),(214,'Asif Rehman','35201-1000214-4','Male','1979-01-01',5,5),(215,'Farhan Sheikh','35201-1000215-5','Male','1980-01-01',6,6),(216,'Adnan Mehmood','35201-1000216-6','Male','1981-01-01',7,7),(217,'Hassan Siddiqui','35201-1000217-7','Male','1982-01-01',8,8),(218,'Shahbaz Shah','35201-1000218-8','Male','1983-01-01',9,9),(219,'Waqar Butt','35201-1000219-9','Male','1984-01-01',10,10),(220,'Junaid Yousaf','35201-1000220-0','Male','1985-01-01',11,1),(221,'Ali Raza','35201-1000221-1','Male','1986-01-01',12,2),(225,'Hamza Haider','35201-1000225-5','Male','1965-01-01',2,6),(226,'Rahat Karim','35202-2659701-3','Male','2006-12-22',1,1),(227,'Usama Mukhtar','35401-2659701-3','Male','2000-06-16',12,1),(228,'Ali Subhani','34686-9754312-9','male','1999-07-12',1,1),(229,'Zaid Ul Hassan','43202-2659701-3','Male','1995-04-12',5,5),(230,'Husnain Khan','45213-7542964-4','Male','1999-12-03',9,1),(231,'Rao Shehzad','54225-9742973-8','Male','2000-06-21',3,3),(232,'muhammad asad','542789997','Male','2000-01-08',1,4),(233,'fatima shafat','7657-8754579-9','Female','2000-01-08',14,4),(234,'haider ali','354789227612','Male','2000-08-20',35,5);
/*!40000 ALTER TABLE `system_person` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `system_province`
--

DROP TABLE IF EXISTS `system_province`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `system_province` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `province_name` varchar(15) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `province_name` (`province_name`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `system_province`
--

LOCK TABLES `system_province` WRITE;
/*!40000 ALTER TABLE `system_province` DISABLE KEYS */;
INSERT INTO `system_province` VALUES (4,'Balochistan'),(3,'KPK'),(1,'Punjab'),(2,'Sindh');
/*!40000 ALTER TABLE `system_province` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `system_provincialassembly`
--

DROP TABLE IF EXISTS `system_provincialassembly`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `system_provincialassembly` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `elected_id` bigint NOT NULL,
  `province_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `elected_id` (`elected_id`),
  KEY `system_provincialass_province_id_c877b0d0_fk_system_pr` (`province_id`),
  CONSTRAINT `system_provincialass_elected_id_b36c3ed7_fk_system_el` FOREIGN KEY (`elected_id`) REFERENCES `system_elected` (`id`),
  CONSTRAINT `system_provincialass_province_id_c877b0d0_fk_system_pr` FOREIGN KEY (`province_id`) REFERENCES `system_province` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=173 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `system_provincialassembly`
--

LOCK TABLES `system_provincialassembly` WRITE;
/*!40000 ALTER TABLE `system_provincialassembly` DISABLE KEYS */;
INSERT INTO `system_provincialassembly` VALUES (1,62,1),(2,63,1),(3,64,1),(4,65,1),(5,66,1),(7,68,1),(8,69,1),(9,70,1),(10,71,1),(11,72,1),(12,73,1),(13,74,1),(14,75,1),(15,76,1),(16,77,1),(17,78,1),(18,79,1),(19,80,1),(20,81,1),(21,82,1),(22,83,1),(23,84,1),(24,85,1),(25,86,1),(26,87,1),(27,88,1),(28,89,1),(29,90,1),(30,91,1),(31,92,1),(32,93,1),(33,94,1),(34,95,1),(35,96,1),(36,97,1),(37,98,1),(38,99,1),(39,100,1),(40,101,1),(41,102,1),(42,103,2),(43,104,2),(44,105,2),(45,106,2),(47,108,2),(48,109,2),(49,110,2),(50,111,2),(51,112,2),(52,113,2),(53,114,2),(54,115,2),(55,116,2),(56,117,2),(57,118,2),(58,119,2),(59,120,2),(60,121,2),(61,122,2),(62,123,2),(63,124,2),(64,125,2),(65,126,2),(66,127,2),(67,128,2),(68,129,2),(69,130,2),(70,131,2),(71,132,2),(72,133,2),(73,134,2),(74,135,2),(75,136,2),(76,137,2),(77,138,2),(78,139,2),(79,140,2),(80,141,2),(82,143,2),(83,144,3),(84,145,3),(85,146,3),(86,147,3),(87,148,3),(88,149,3),(89,150,3),(90,151,3),(91,152,3),(92,153,3),(93,154,3),(94,155,3),(95,156,3),(96,157,3),(97,158,3),(98,159,3),(99,160,3),(100,161,3),(101,162,3),(102,163,3),(103,164,3),(104,165,3),(105,166,3),(106,167,3),(107,168,3),(108,169,3),(109,170,3),(110,171,3),(111,172,3),(112,173,3),(113,174,3),(114,175,3),(115,176,3),(116,177,3),(117,178,3),(118,179,3),(119,180,3),(123,184,3),(124,185,4),(125,186,4),(126,187,4),(127,188,4),(128,189,4),(129,190,4),(130,191,4),(131,192,4),(132,193,4),(133,194,4),(134,195,4),(135,196,4),(136,197,4),(137,198,4),(138,199,4),(139,200,4),(140,201,4),(141,202,4),(142,203,4),(143,204,4),(144,205,4),(145,206,4),(146,207,4),(147,208,4),(148,209,4),(149,210,4),(150,211,4),(151,212,4),(152,213,4),(153,214,4),(154,215,4),(155,216,4),(156,217,4),(157,218,4),(158,219,4),(159,220,4),(160,221,4),(164,225,4),(165,226,1),(166,227,4),(167,229,2),(168,230,3),(169,231,1),(170,232,1),(171,233,4),(172,234,3);
/*!40000 ALTER TABLE `system_provincialassembly` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `system_provincialcabinet`
--

DROP TABLE IF EXISTS `system_provincialcabinet`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `system_provincialcabinet` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `role` varchar(50) NOT NULL,
  `elected_id` bigint NOT NULL,
  `province_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `system_provincialcabinet_province_id_role_7b1fa475_uniq` (`province_id`,`role`),
  KEY `system_provincialcab_elected_id_b2683a20_fk_system_el` (`elected_id`),
  CONSTRAINT `system_provincialcab_elected_id_b2683a20_fk_system_el` FOREIGN KEY (`elected_id`) REFERENCES `system_elected` (`id`),
  CONSTRAINT `system_provincialcab_province_id_c6885bd2_fk_system_pr` FOREIGN KEY (`province_id`) REFERENCES `system_province` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=42 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `system_provincialcabinet`
--

LOCK TABLES `system_provincialcabinet` WRITE;
/*!40000 ALTER TABLE `system_provincialcabinet` DISABLE KEYS */;
INSERT INTO `system_provincialcabinet` VALUES (1,'Chief Minister',65,1),(2,'Speaker',226,1),(4,'Speaker',229,2),(5,'Chief Minister',147,3),(6,'Speaker',230,3),(7,'Chief Minister',185,4),(8,'Speaker',227,4),(9,'Education Minister',79,1),(10,'Deputy Speaker',78,1),(11,'Chief Minister',105,2),(12,'Provincial Minister',65,1),(13,'Finance Minister',66,1),(14,'Health Minister',68,1),(15,'Agriculture Minister',72,1),(16,'Law Minister',73,1),(17,'Information Minister',88,1),(18,'Deputy Speaker',106,2),(19,'Provincial Minister',108,2),(20,'Finance Minister',106,2),(21,'Education Minister',112,2),(22,'Health Minister',114,2),(23,'Agriculture Minister',136,2),(24,'Law Minister',131,2),(25,'Information Minister',120,2),(26,'Deputy Speaker',167,3),(27,'Provincial Minister',180,3),(28,'Finance Minister',193,3),(29,'Education Minister',195,3),(30,'Health Minister',189,3),(31,'Agriculture Minister',185,3),(32,'Law Minister',184,3),(33,'Information Minister',175,3),(34,'Deputy Speaker',210,4),(35,'Provincial Minister',215,4),(36,'Finance Minister',217,4),(37,'Education Minister',220,4),(38,'Health Minister',203,4),(39,'Law Minister',199,4),(40,'Agriculture Minister',201,4),(41,'Information Minister',203,4);
/*!40000 ALTER TABLE `system_provincialcabinet` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `system_resolution`
--

DROP TABLE IF EXISTS `system_resolution`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `system_resolution` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `title` varchar(255) NOT NULL,
  `description` longtext NOT NULL,
  `status` varchar(50) NOT NULL,
  `national_assembly_id` bigint DEFAULT NULL,
  `provincial_assembly_id` bigint DEFAULT NULL,
  `proposer_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `system_resolution_national_assembly_id_156ea638_fk_system_na` (`national_assembly_id`),
  KEY `system_resolution_proposer_id_f59b49e0_fk_system_elected_id` (`proposer_id`),
  KEY `system_resolution_provincial_assembly__ee692919_fk_system_pr` (`provincial_assembly_id`),
  CONSTRAINT `system_resolution_national_assembly_id_156ea638_fk_system_na` FOREIGN KEY (`national_assembly_id`) REFERENCES `system_nationalassembly` (`id`),
  CONSTRAINT `system_resolution_provincial_assembly__ee692919_fk_system_pr` FOREIGN KEY (`provincial_assembly_id`) REFERENCES `system_provincialassembly` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `system_resolution`
--

LOCK TABLES `system_resolution` WRITE;
/*!40000 ALTER TABLE `system_resolution` DISABLE KEYS */;
INSERT INTO `system_resolution` VALUES (1,'Education Reform','Improve education','Passed National',1,1,NULL),(2,'Health Budget','Increase hospitals','Passed Provincial',2,42,NULL),(3,'Police Act','Reform policing','Passed National',NULL,83,NULL),(4,'Climate Policy','Environment protection','Rejected',3,124,NULL),(5,'IT Policy','Digital governance','Proposed',4,2,NULL),(6,'Water Act','Water conservation','Proposed',NULL,45,NULL),(7,'Agriculture Bill','Farmer subsidy','Passed Provincial',5,90,NULL),(8,'water resolution','Each person will have 2 litres per day max','Passed National',NULL,2,NULL),(9,'Holiday Resolution','Add the day of chrismas as holiday for our christian brothers and sisters.','Passed National',2,1,8),(10,'greetings ','evrery person under 18 should greet to there elders','Passed Provincial',NULL,2,NULL),(15,'Provincial Budget','Balochistan will also get 1/5 of punjab share in addition of its own share from next year','Rejected',NULL,2,NULL),(16,'Provincial Budget','Balochistan will also get 1/5 of punjab share in addition of its own share from next year','Passed Provincial',NULL,2,NULL),(17,'jgjfhdh','mjvhmxtgxg','Rejected',NULL,168,NULL),(18,'Assembly DressCode','All members of the assembly have to be in formal dressing when attending a session or in public appearances. ','Passed National',1,NULL,NULL),(19,'gjrtdjytdyt','jhgjfysrydyr','Rejected',NULL,166,NULL);
/*!40000 ALTER TABLE `system_resolution` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-03-18  1:01:51
