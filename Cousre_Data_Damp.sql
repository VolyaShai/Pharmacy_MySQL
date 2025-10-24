-- MariaDB dump 10.19  Distrib 10.5.12-MariaDB, for Linux (x86_64)
--
-- Host: mysql.hostinger.ro    Database: u574849695_22
-- ------------------------------------------------------
-- Server version	10.5.12-MariaDB-cll-lve

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `analogues_drug`
--

DROP TABLE IF EXISTS `analogues_drug`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `analogues_drug` (
  `drug_id` bigint(20) unsigned NOT NULL,
  `analogues_group_id` bigint(20) unsigned NOT NULL,
  KEY `drug_id` (`drug_id`),
  KEY `analogues_group_id` (`analogues_group_id`),
  CONSTRAINT `analogues_drug_ibfk_1` FOREIGN KEY (`drug_id`) REFERENCES `drugs` (`id`),
  CONSTRAINT `analogues_drug_ibfk_2` FOREIGN KEY (`analogues_group_id`) REFERENCES `analogues_group` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Препараты, входящие в группу';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `analogues_drug`
--

LOCK TABLES `analogues_drug` WRITE;
/*!40000 ALTER TABLE `analogues_drug` DISABLE KEYS */;
INSERT INTO `analogues_drug` VALUES (1,1),(2,2),(3,3),(4,4),(5,1),(6,2),(7,3),(8,4),(9,1),(10,2);
/*!40000 ALTER TABLE `analogues_drug` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `analogues_group`
--

DROP TABLE IF EXISTS `analogues_group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `analogues_group` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Название группы',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Список групп';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `analogues_group`
--

LOCK TABLES `analogues_group` WRITE;
/*!40000 ALTER TABLE `analogues_group` DISABLE KEYS */;
INSERT INTO `analogues_group` VALUES (1,'debitis'),(2,'amet'),(3,'dolores'),(4,'iusto');
/*!40000 ALTER TABLE `analogues_group` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `availability_drug`
--

DROP TABLE IF EXISTS `availability_drug`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `availability_drug` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `pharmacy_id` bigint(20) unsigned DEFAULT NULL,
  `drug_id` bigint(20) unsigned DEFAULT NULL,
  `value` int(10) unsigned DEFAULT NULL COMMENT 'Запас товарной позиции в аптеке',
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `pharmacy_id` (`pharmacy_id`),
  KEY `drug_id` (`drug_id`),
  CONSTRAINT `availability_drug_ibfk_1` FOREIGN KEY (`pharmacy_id`) REFERENCES `pharmacy` (`id`),
  CONSTRAINT `availability_drug_ibfk_2` FOREIGN KEY (`drug_id`) REFERENCES `drugs` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Запас в аптеке';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `availability_drug`
--

LOCK TABLES `availability_drug` WRITE;
/*!40000 ALTER TABLE `availability_drug` DISABLE KEYS */;
INSERT INTO `availability_drug` VALUES (1,1,1,1330,'2022-07-06 00:50:11','2022-12-24 03:16:35'),(2,2,2,838691386,'2022-12-06 09:30:58','2022-12-18 17:27:02'),(3,3,3,400260,'2022-07-18 08:17:35','2022-12-27 12:21:41'),(4,4,4,31,'2022-03-23 20:37:29','2023-01-08 06:58:15'),(5,5,5,32285,'2022-08-27 08:11:47','2022-12-21 01:35:39'),(6,6,6,847,'2022-01-29 19:36:20','2023-01-14 12:26:42'),(7,7,7,1,'2022-05-28 15:40:43','2023-01-15 11:05:49'),(8,8,8,2666418,'2022-11-08 05:16:35','2022-12-31 09:49:08'),(9,9,9,0,'2022-10-15 21:39:31','2022-12-28 21:49:09'),(10,10,10,6522326,'2022-12-30 18:55:37','2022-12-29 11:41:21'),(11,11,1,765,'2022-10-28 11:29:59','2023-01-12 02:14:38'),(12,12,2,59799003,'2022-08-08 00:46:22','2022-12-17 03:31:23');
/*!40000 ALTER TABLE `availability_drug` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `discount_user`
--

DROP TABLE IF EXISTS `discount_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `discount_user` (
  `user_id` bigint(20) unsigned DEFAULT NULL,
  `document_proof` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Документ подтвержающий скидку',
  `discounts_amount_id` bigint(20) unsigned NOT NULL,
  `started_at` datetime DEFAULT NULL,
  `finished_at` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  KEY `user_id` (`user_id`),
  KEY `discounts_amount_id` (`discounts_amount_id`),
  CONSTRAINT `discount_user_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  CONSTRAINT `discount_user_ibfk_2` FOREIGN KEY (`discounts_amount_id`) REFERENCES `discounts_amount` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Скидки пользователей';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `discount_user`
--

LOCK TABLES `discount_user` WRITE;
/*!40000 ALTER TABLE `discount_user` DISABLE KEYS */;
INSERT INTO `discount_user` VALUES (1,'aliquam',1,'1974-08-20 16:22:40','2022-12-24 22:34:41','2020-12-18 11:34:30','2022-05-29 02:55:43'),(2,'qui',2,'1998-09-01 17:07:00','2023-01-07 11:04:33','2022-05-04 10:09:45','2022-09-13 03:01:19'),(3,'nihil',3,'1985-07-23 04:37:08','2022-12-29 14:37:22','2015-03-05 08:54:30','2022-08-29 08:50:45'),(4,'consequuntur',1,'1998-05-05 21:31:11','2022-12-24 16:54:27','2018-01-24 04:21:17','2022-09-14 23:30:07');
/*!40000 ALTER TABLE `discount_user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `discounts_amount`
--

DROP TABLE IF EXISTS `discounts_amount`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `discounts_amount` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `type_discount` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Тип скидки',
  `discount` float unsigned DEFAULT NULL COMMENT 'Величина скидки от 0.0 до 1.0',
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Скидки типы и размер';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `discounts_amount`
--

LOCK TABLES `discounts_amount` WRITE;
/*!40000 ALTER TABLE `discounts_amount` DISABLE KEYS */;
INSERT INTO `discounts_amount` VALUES (1,'hic',0,'2022-09-23 00:56:31','2022-05-04 11:51:15'),(2,'rerum',1,'2018-03-10 12:31:23','2022-11-03 01:50:29'),(3,'autem',1,'2015-11-23 09:27:56','2022-06-06 15:42:47');
/*!40000 ALTER TABLE `discounts_amount` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `drugs`
--

DROP TABLE IF EXISTS `drugs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `drugs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Название препарата',
  `description` text COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Описание',
  `instruction` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Инструкция препарата',
  `recipe` bit(1) DEFAULT NULL,
  `substance` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Составляющее вещество',
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_name` (`name`(10))
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Препараты';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `drugs`
--

LOCK TABLES `drugs` WRITE;
/*!40000 ALTER TABLE `drugs` DISABLE KEYS */;
INSERT INTO `drugs` VALUES (1,'dolorem','Et ipsa veniam laborum recusandae. Est est porro quo necessitatibus provident illum.','odio','\0','laborum','2014-10-26 23:25:22','1980-12-03 23:36:12'),(2,'hic','Quia est est et at dolorem. Iure eum illo saepe ex similique placeat. Alias dolor ea cumque est temporibus labore.','unde','\0','eos','1974-06-27 19:30:34','2016-10-30 15:57:35'),(3,'aut','Neque aut sequi vel architecto est molestiae ut. Odio repellat assumenda tempora. Amet voluptatem excepturi maiores quia molestiae ab.','voluptatem','','consequuntur','1982-10-27 06:06:06','1998-09-09 16:13:03'),(4,'et','Eum expedita et minima praesentium dolorem magnam. Magnam nostrum molestias omnis expedita. Est praesentium ut dolor esse non qui.','voluptatum','\0','molestiae','2016-05-07 15:37:37','1992-08-22 22:37:31'),(5,'ducimus','Aut ea id aliquam ut modi sed officiis neque. Vero aliquam accusamus ut maxime illo maiores. Non autem debitis asperiores aut inventore delectus. Quia sint ipsum maxime nihil quisquam.','nemo','','est','2004-07-28 21:04:16','1997-01-28 04:55:35'),(6,'autem','Corporis iure vel rerum sunt iusto. Perferendis est quia aperiam. Adipisci eum eaque cupiditate hic. Cum quibusdam quibusdam officiis.','ad','','qui','1975-10-12 02:37:10','1987-10-23 21:18:19'),(7,'sit','Nemo adipisci et magnam aut eos quasi. Molestiae rerum dignissimos et hic rerum magni eum. Ipsum vel placeat voluptas quidem.','tempore','\0','numquam','1978-10-17 05:37:31','1994-04-16 23:11:43'),(8,'vero','In odio quis dolore architecto velit. Ad ut ut similique tenetur. Molestiae et vel praesentium nesciunt.','quidem','\0','dolores','2012-08-07 03:38:07','1977-08-03 00:00:19'),(9,'magni','Molestias hic blanditiis voluptas sint molestiae non aliquid. Sint blanditiis blanditiis et at illo aliquam autem. Incidunt accusamus fugiat et velit quo itaque ut. Excepturi praesentium officiis placeat aliquam molestiae. Rerum praesentium et aliquam dicta blanditiis.','eius','','ab','1983-05-28 19:27:18','1986-05-24 19:41:25'),(10,'fugiat','Aut reprehenderit sit dicta quos quae quisquam aut. Id esse voluptatibus beatae nostrum ullam enim. Ut nihil consectetur asperiores facilis quos aut quia doloremque.','eos','','ea','1986-01-23 16:59:09','1988-11-02 22:28:42');
/*!40000 ALTER TABLE `drugs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `network_pharmacy`
--

DROP TABLE IF EXISTS `network_pharmacy`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `network_pharmacy` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  UNIQUE KEY `id` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Сеть аптек';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `network_pharmacy`
--

LOCK TABLES `network_pharmacy` WRITE;
/*!40000 ALTER TABLE `network_pharmacy` DISABLE KEYS */;
INSERT INTO `network_pharmacy` VALUES (1,'et'),(2,'qui'),(3,'voluptatem'),(4,'rerum'),(5,'debitis'),(6,'nostrum');
/*!40000 ALTER TABLE `network_pharmacy` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `orders` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint(20) unsigned DEFAULT NULL,
  `pharmacy_id` bigint(20) unsigned DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`),
  KEY `pharmacy_id` (`pharmacy_id`),
  CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  CONSTRAINT `orders_ibfk_2` FOREIGN KEY (`pharmacy_id`) REFERENCES `pharmacy` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Заказы';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1,1,1,'2023-01-07 21:22:54','2023-01-07 06:51:10'),(2,2,2,'2022-09-26 01:19:03','2023-01-07 21:21:44'),(3,3,3,'2022-11-01 06:04:55','2022-12-24 21:20:34'),(4,4,4,'2022-04-06 20:17:01','2023-01-03 11:15:00'),(5,5,5,'2023-01-08 10:15:41','2023-01-01 11:15:36'),(6,6,6,'2022-07-09 06:32:21','2023-01-06 08:05:14');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders_products`
--

DROP TABLE IF EXISTS `orders_products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `orders_products` (
  `order_id` bigint(20) unsigned DEFAULT NULL,
  `drug_id` bigint(20) unsigned DEFAULT NULL,
  `total` int(10) unsigned DEFAULT 1 COMMENT 'Количество заказанных товарных позиций',
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  KEY `drug_id` (`drug_id`),
  KEY `order_id` (`order_id`),
  CONSTRAINT `orders_products_ibfk_1` FOREIGN KEY (`drug_id`) REFERENCES `drugs` (`id`),
  CONSTRAINT `orders_products_ibfk_2` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Состав заказа';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders_products`
--

LOCK TABLES `orders_products` WRITE;
/*!40000 ALTER TABLE `orders_products` DISABLE KEYS */;
INSERT INTO `orders_products` VALUES (1,1,3,'2022-03-09 06:26:57','2023-01-06 12:26:33'),(2,2,4,'2022-08-17 19:26:19','2022-12-18 10:55:44'),(3,3,6,'2022-05-28 22:31:57','2023-01-05 03:20:48'),(4,4,9,'2022-07-12 04:36:36','2023-01-01 01:08:28'),(5,5,4,'2022-08-29 06:07:10','2022-12-21 16:23:46'),(6,6,2,'2022-01-19 08:23:46','2023-01-11 06:59:48'),(1,7,5,'2022-05-29 15:30:31','2023-01-09 11:00:09'),(2,8,6,'2022-12-24 08:43:43','2022-12-18 00:19:52'),(3,9,1,'2022-05-05 22:23:37','2023-01-02 01:33:28');
/*!40000 ALTER TABLE `orders_products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pharmacy`
--

DROP TABLE IF EXISTS `pharmacy`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `pharmacy` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `network_pharmacy_id` bigint(20) unsigned NOT NULL,
  `adress` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Адрес аптеки',
  PRIMARY KEY (`id`,`network_pharmacy_id`),
  UNIQUE KEY `id` (`id`),
  KEY `network_pharmacy_id` (`network_pharmacy_id`),
  CONSTRAINT `pharmacy_ibfk_1` FOREIGN KEY (`network_pharmacy_id`) REFERENCES `network_pharmacy` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Аптека';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pharmacy`
--

LOCK TABLES `pharmacy` WRITE;
/*!40000 ALTER TABLE `pharmacy` DISABLE KEYS */;
INSERT INTO `pharmacy` VALUES (1,4,'624 Maye Valley\nNew Rasheed, AK 84376-7856'),(2,2,'381 Roberts Ranch\nPort Abdul, CA 47488'),(3,6,'1497 Kessler Forge\nNitzscheton, KY 34821'),(4,5,'65391 Wayne Plaza Suite 354\nBoganmouth, MI 09497'),(5,4,'943 Damion Spur\nKertzmannstad, ND 90898-1736'),(6,1,'063 Brandy Spring Suite 374\nCarloburgh, DE 10120'),(7,2,'333 Bruen Island Suite 819\nNorth Jairoville, MD 66110'),(8,6,'6780 Emerald Groves\nZboncakport, KY 93377-6281'),(9,4,'94383 Kozey Via Suite 181\nGuiseppeshire, LA 66632-8418'),(10,1,'80375 Rath Lights\nGradyton, SD 58383'),(11,3,'5128 Kertzmann Well Suite 765\nHeaneyview, IA 22310'),(12,1,'3902 Bahringer Turnpike Suite 590\nHirthemouth, DC 83420');
/*!40000 ALTER TABLE `pharmacy` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `price_drug`
--

DROP TABLE IF EXISTS `price_drug`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `price_drug` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `network_pharmacy_id` bigint(20) unsigned DEFAULT NULL,
  `drug_id` bigint(20) unsigned DEFAULT NULL,
  `price` int(10) unsigned DEFAULT NULL COMMENT 'Цена препарата в сети аптек',
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `network_pharmacy_id` (`network_pharmacy_id`),
  KEY `drug_id` (`drug_id`),
  CONSTRAINT `price_drug_ibfk_1` FOREIGN KEY (`network_pharmacy_id`) REFERENCES `network_pharmacy` (`id`),
  CONSTRAINT `price_drug_ibfk_2` FOREIGN KEY (`drug_id`) REFERENCES `drugs` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Цена в сети аптек';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `price_drug`
--

LOCK TABLES `price_drug` WRITE;
/*!40000 ALTER TABLE `price_drug` DISABLE KEYS */;
INSERT INTO `price_drug` VALUES (1,1,1,22415,'2005-07-16 05:21:31','2019-06-03 22:59:53'),(2,2,2,934,'1983-04-13 06:19:17','2010-02-22 09:52:42'),(3,3,3,225629288,'2006-01-21 04:59:55','2007-08-08 07:00:32'),(4,4,4,1,'1991-02-09 13:00:50','2000-11-03 00:44:03'),(5,5,5,28,'1971-07-27 04:13:27','2013-04-01 01:48:38'),(6,6,6,40534,'2010-02-20 13:06:15','1984-03-19 18:11:21'),(7,1,7,4048684,'1979-04-01 21:26:31','2014-11-18 08:18:19'),(8,2,8,865,'2011-06-28 10:38:03','2001-10-05 11:59:28'),(9,3,9,544,'2019-02-18 15:49:18','1999-04-30 06:36:45'),(10,4,10,193220,'2006-03-05 12:53:50','1998-01-06 14:13:48'),(11,5,1,56,'2006-01-04 12:22:16','2011-12-30 05:22:26'),(12,6,2,45279941,'1987-07-04 02:20:16','2020-01-05 03:43:09');
/*!40000 ALTER TABLE `price_drug` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'Имя покупателя',
  `birthday_at` date DEFAULT NULL COMMENT 'Дата рождения',
  `availability_discont` bit(1) DEFAULT b'0' COMMENT 'Наличие скидки у покупателя',
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='Покупатели';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'dolorem','2008-09-09','','2019-01-31 20:57:21','2011-07-12 23:45:19'),(2,'porro','1983-05-15','','1980-09-23 18:23:13','2012-01-13 01:20:01'),(3,'quo','1992-02-04','\0','1998-02-28 12:50:45','2019-04-04 16:15:26'),(4,'quisquam','2016-04-28','','2012-10-27 03:27:27','1986-09-06 17:15:46'),(5,'mollitia','2020-05-06','','1985-07-22 18:13:07','2005-06-18 13:18:06'),(6,'harum','2019-10-05','\0','2009-04-02 14:24:36','1979-01-25 17:54:22'),(7,'quisquam','2010-07-23','\0','1987-02-19 17:03:58','1983-11-05 14:38:51'),(8,'blanditiis','2006-12-18','\0','2021-04-29 13:53:45','2006-07-01 07:36:46');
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

-- Dump completed on 2023-01-16 19:48:21

UPDATE pharmacy.discounts_amount
	SET type_discount='pensioner'
	WHERE id=1;

UPDATE pharmacy.discounts_amount
	SET type_discount='disabled'
	WHERE id=2;

UPDATE pharmacy.discounts_amount
	SET type_discount='child'
	WHERE id=3;

