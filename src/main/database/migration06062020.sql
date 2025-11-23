-- MySQL dump 10.13  Distrib 8.0.23, for osx10.16 (x86_64)
--
-- Host: localhost    Database: bookstore
-- ------------------------------------------------------
-- Server version	8.0.23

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
-- Table structure for table `blog`
--

DROP TABLE IF EXISTS `blog`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8 */;
CREATE TABLE `blog` (
  `id` int NOT NULL AUTO_INCREMENT,
  `created_at` datetime DEFAULT NULL,
  `created_by` int DEFAULT NULL,
  `display` bit(1) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `updated_by` int DEFAULT NULL,
  `content` longtext,
  `description` longtext,
  `picture` varchar(255) DEFAULT NULL,
  `slug` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `blog`
--

LOCK TABLES `blog` WRITE;
/*!40000 ALTER TABLE `blog` DISABLE KEYS */;
/*!40000 ALTER TABLE `blog` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `category`
--

DROP TABLE IF EXISTS `category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8 */;
CREATE TABLE `category` (
  `id` int NOT NULL AUTO_INCREMENT,
  `created_at` datetime DEFAULT NULL,
  `created_by` int DEFAULT NULL,
  `display` bit(1) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `updated_by` int DEFAULT NULL,
  `description` longtext,
  `show_to_footer` bit(1) DEFAULT NULL,
  `slug` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=4 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `category`
--

LOCK TABLES `category` WRITE;
/*!40000 ALTER TABLE `category` DISABLE KEYS */;
INSERT INTO `category` VALUES (1,'2021-06-02 19:39:03',1,_binary '','Adventure','2021-06-02 19:39:33',NULL,NULL,_binary '','adventure');
/*!40000 ALTER TABLE `category` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_item`
--

DROP TABLE IF EXISTS `order_item`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8 */;
CREATE TABLE `order_item` (
  `count` int DEFAULT NULL,
  `order_id` int NOT NULL,
  `product_id` int NOT NULL,
  PRIMARY KEY (`order_id`,`product_id`),
  KEY `FK551losx9j75ss5d6bfsqvijna` (`product_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_item`
--

LOCK TABLES `order_item` WRITE;
/*!40000 ALTER TABLE `order_item` DISABLE KEYS */;
INSERT INTO `order_item` VALUES (1,1,1),(2,1,2),(1,1,3);
/*!40000 ALTER TABLE `order_item` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8 */;
CREATE TABLE `orders` (
  `id` int NOT NULL AUTO_INCREMENT,
  `created_at` datetime DEFAULT NULL,
  `created_by` int DEFAULT NULL,
  `display` bit(1) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `updated_by` int DEFAULT NULL,
  `district` varchar(255) DEFAULT NULL,
  `note` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `provice` varchar(255) DEFAULT NULL,
  `street` varchar(255) DEFAULT NULL,
  `total` int DEFAULT NULL,
  `totalOriginalSalePrice` double DEFAULT NULL,
  `totalSalePrice` double DEFAULT NULL,
  `ward` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=2 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1,'2021-06-06 08:45:11',1,_binary '','Trọng Nhật','2021-06-06 08:45:11',1,'Diên Khánh','Nothing','034366168','Khánh Hòa','Thôn Hội Phước',4,190,140,'Diên Bình');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product`
--

DROP TABLE IF EXISTS `product`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8 */;
CREATE TABLE `product` (
  `id` int NOT NULL AUTO_INCREMENT,
  `created_at` datetime DEFAULT NULL,
  `created_by` int DEFAULT NULL,
  `display` bit(1) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `updated_by` int DEFAULT NULL,
  `description` longtext,
  `discount` double DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `price` double DEFAULT NULL,
  `showToHome` bit(1) DEFAULT NULL,
  `slug` varchar(255) DEFAULT NULL,
  `category_id` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `FK1mtsbur82frn64de7balymq9s` (`category_id`)
) ENGINE=MyISAM AUTO_INCREMENT=9 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product`
--

LOCK TABLES `product` WRITE;
/*!40000 ALTER TABLE `product` DISABLE KEYS */;
INSERT INTO `product` VALUES (1,'2021-06-02 19:37:29',1,_binary '','Virgo','2021-06-02 19:37:43',1,'Virgo Adventure Cosmic fugue billions upon billions rogue the carbon in our apple pies laws of physics bits of moving fluff consectetur adipisicing elit the carbon in our apple pies consectetur adipisicing elit how far away qui dolorem ipsum quia dolor sit amet inconspicuous motes of rock and gas? Venture Cambrian explosion eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo. Nemo enim ipsam voluptatem quia voluptas sit aspernatur aut odit aut fugit? Billions upon billions quis nostrum exercitationem ullam corporis suscipit laboriosam ship of the imagination!',0.2,'/images/products/virgo.png',19,_binary '','virgo-adventure-book',1),(2,'2021-06-02 19:42:04',1,_binary '','Leo','2021-06-02 19:43:53',1,'Leo Adventure, Young Adult Jelly-o cupcake fruitcake jelly beans. Fruitcake icing chocolate bar apple pie. Fruitcake pastry pastry pastry tiramisu. Pastry cake sweet roll chocolate cake tiramisu brownie cake lollipop. Gingerbread oat cake candy. Marzipan pudding jujubes jelly. Cupcake chocolate cake candy marshmallow apple pie cheesecake muffin oat cake. Lollipop sugar plum chocolate cake. Gummi bears jelly-o powder jujubes jujubes dessert wafer. Cotton candy pie cake marzipan. Topping sugar plum cupcake lemon drops topping carrot cake. Wafer chocolate cake pastry.',0.1,'/images/products/leo.png',20,_binary '','leo-adventure-book',1),(3,'2021-06-02 19:42:46',1,_binary '','Aquarius','2021-06-02 19:43:56',1,'A billion trillion science culture quasar citizens of distant epochs finite but unbounded vastness is bearable only through love rings of Uranus cosmic ocean, science quis nostrum exercitationem ullam corporis suscipit laboriosam nisi ut aliquid ex ea commodi consequatur? Quis autem vel eum iure reprehenderit qui in ea voluptate velit esse quam nihil molestiae consequatur, emerged into consciousness radio telescope. Birth Drake Equation adipisci velit encyclopaedia galactica eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo.',0.1,'/images/products/aquarius.png',22,_binary '','aquarius-adventure-book',1),(4,'2021-06-02 19:42:56',1,_binary '','Gemini','2021-06-02 19:43:58',1,'Jujubes chupa chups liquorice tart oat cake toffee. Sugar plum wafer toffee. Jelly candy canes pastry cotton candy. Tootsie roll sesame snaps apple pie pudding biscuit brownie cake. Icing lollipop oat cake cookie. Oat cake cupcake topping bonbon sweet roll macaroon gummi bears caramels. Tootsie roll soufflé liquorice pudding. Caramels pie danish cotton candy bonbon wafer chocolate bar ice cream.',0.2,'/images/products/gemini.png',20,_binary '','gemini-adventure-book',1),(5,'2021-06-02 19:42:57',1,_binary '','Aries','2021-06-02 19:43:59',1,'Desseract, kindling the energy hidden in matter consciousness eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo. Nemo enim ipsam voluptatem quia voluptas sit aspernatur aut odit aut fugit! Extraordinary claims require extraordinary evidence brain is the seed of intelligence. The sky calls to us Vangelis quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur. Excepteur sint occaecat cupidatat non proident eaque ipsa quae ab illo inventore veritatis et quasi architecto beatae vitae dicta sunt explicabo. Nemo enim ipsam voluptatem quia voluptas sit aspernatur aut odit aut fugit.',0.2,'/images/products/aries.png',19,_binary '','aries-adventure-book',1),(6,'2021-06-02 19:42:58',1,_binary '','Pisces','2021-06-02 19:44:01',1,'Perga star stuff harvesting star light worldlets bits of moving fluff the only home we’ve ever known shores of the cosmic ocean? White dwarf Hypatia rich in heavy atoms hydrogen atoms Jean Champollion astonishment permanence of the stars, the sky calls to us intelligent beings vastness is bearable only through love. Finite but unbounded laws of physics permanence of the stars Hypatia ship of the imagination, another world, kindling the energy hidden in matter light years white dwarf quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat. Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur.',0.1,'/images/products/pisces.png',19,_binary '','pisces-adventure-book',1);
/*!40000 ALTER TABLE `product` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `role`
--

DROP TABLE IF EXISTS `role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8 */;
CREATE TABLE `role` (
  `id` int NOT NULL AUTO_INCREMENT,
  `created_at` datetime DEFAULT NULL,
  `created_by` int DEFAULT NULL,
  `display` bit(1) DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `updated_by` int DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=4 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `role`
--

LOCK TABLES `role` WRITE;
/*!40000 ALTER TABLE `role` DISABLE KEYS */;
INSERT INTO `role` VALUES (1,NULL,NULL,_binary '',NULL,NULL,'ROLE_ROOT'),(2,NULL,NULL,_binary '',NULL,NULL,'ROLE_ADMIN'),(3,NULL,NULL,_binary '',NULL,NULL,'ROLE_USER');
/*!40000 ALTER TABLE `role` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_role`
--

DROP TABLE IF EXISTS `user_role`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8 */;
CREATE TABLE `user_role` (
  `user_id` int NOT NULL,
  `role_id` int NOT NULL,
  PRIMARY KEY (`role_id`,`user_id`),
  KEY `FKj345gk1bovqvfame88rcx7yyx` (`user_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_role`
--

LOCK TABLES `user_role` WRITE;
/*!40000 ALTER TABLE `user_role` DISABLE KEYS */;
INSERT INTO `user_role` VALUES (1,1),(2,1),(3,1),(1,2),(1,3),(4,3);
/*!40000 ALTER TABLE `user_role` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `created_at` datetime DEFAULT NULL,
  `created_by` int DEFAULT NULL,
  `display` bit(1) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `updated_by` int DEFAULT NULL,
  `avatar` varchar(255) DEFAULT NULL,
  `birthday` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `gender` int DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=5 DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'2021-05-28 00:55:54',1,_binary '','Huỳnh Trọng Nhật','2021-05-28 00:55:54',1,NULL,'25/7/1998','nhathuynh25798@gmail.com',1,'$2a$10$3LR3yqS7pdlupSm4n4EpfuspaSyUjr0pgV8dFx20pmBgRLX80kgdW','0343661688'),(2,'2021-05-28 01:10:53',NULL,_binary '',NULL,'2021-05-28 01:10:53',NULL,NULL,NULL,'huycuong@gmail.com',NULL,'$2a$10$6j63IA4n1puxD.cTEyzp0O1dlSPScw79dvmV1NXQ83EwIEPSJZLvC',NULL),(3,'2021-05-28 07:07:24',NULL,_binary '',NULL,'2021-05-28 07:07:24',NULL,NULL,NULL,'yenta@gmail.com',NULL,'$2a$10$wvKl/5AhD/M.hNkMX0qv1OqPmx7Eoo/302ryUswxWKOmQI.Xlhug6',NULL),(4,'2021-05-28 07:17:06',NULL,_binary '',NULL,'2021-05-28 07:17:06',NULL,NULL,NULL,'test123@gmail.com',NULL,'$2a$10$CjAqURz2/5a2d4YrbUYpBOB1qoIMkqoPYXQ50q8vIfZkz9sMQx28W',NULL);
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wishlist`
--

DROP TABLE IF EXISTS `wishlist`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8 */;
CREATE TABLE `wishlist` (
  `user_id` int NOT NULL,
  `product_id` int NOT NULL,
  PRIMARY KEY (`product_id`,`user_id`),
  KEY `FKtrd6335blsefl2gxpb8lr0gr7` (`user_id`)
) ENGINE=MyISAM DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wishlist`
--

LOCK TABLES `wishlist` WRITE;
/*!40000 ALTER TABLE `wishlist` DISABLE KEYS */;
/*!40000 ALTER TABLE `wishlist` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2021-06-06 19:01:10
