-- MySQL dump 10.13  Distrib 8.0.46, for Linux (x86_64)
--
-- Host: localhost    Database: portfolio_cms
-- ------------------------------------------------------
-- Server version	8.0.46-0ubuntu0.24.04.6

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
-- Table structure for table `admins`
--

DROP TABLE IF EXISTS `admins`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admins` (
  `id` int NOT NULL AUTO_INCREMENT,
  `email` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password_hash` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admins`
--

LOCK TABLES `admins` WRITE;
/*!40000 ALTER TABLE `admins` DISABLE KEYS */;
INSERT INTO `admins` VALUES (1,'admin@rohit.in','$2y$10$fDHUtEzoLDtiueKPLibJ6u5mwatmqJyWDly.tiskgbmDshSjtxBgK','2026-12-12 09:48:53');
/*!40000 ALTER TABLE `admins` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `messages`
--

DROP TABLE IF EXISTS `messages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `messages` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(120) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `subject` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT 'Inquiry',
  `message` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_read` tinyint(1) DEFAULT '0',
  `created_at` bigint NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `messages`
--

LOCK TABLES `messages` WRITE;
/*!40000 ALTER TABLE `messages` DISABLE KEYS */;
INSERT INTO `messages` VALUES (1,'Rohit Kumar','dellofficial795@gmail.com','Free Products not purchase issue','C',0,1796917734079),(2,'Rohit Kumar','dellofficial795@gmail.com','Free Products not purchase issue','G',0,1796976994186);
/*!40000 ALTER TABLE `messages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `portfolio_data`
--

DROP TABLE IF EXISTS `portfolio_data`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `portfolio_data` (
  `section_key` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `json_value` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `updated_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`section_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `portfolio_data`
--

LOCK TABLES `portfolio_data` WRITE;
/*!40000 ALTER TABLE `portfolio_data` DISABLE KEYS */;
INSERT INTO `portfolio_data` VALUES ('about','{\"techStack\":[\"HTML5\",\"CSS2\",\"CSS3\",\"JavaScript (ES6+)\",\"React.js\",\"Node.js\",\"Next.js\",\"Express.js\",\"MongoDB\",\"Firebase\",\"Git\",\"GitHub\",\"Figma\",\"Adobe XD\"],\"text\":\"We build modern, scalable digital solutions with premium UI\\/UX and secure backend systems.  \\n Our focus is on innovation, reliability, and world‑class user experiences.\"}','2026-12-12 10:07:55'),('certifications','[{\"color\":\"blue\",\"description\":\"\",\"icon\":\"certificate\",\"title\":\"Certified in Full Stack Web Development (2025) — STP Computer Education\",\"year\":\"\"}]','2026-12-12 10:07:56'),('contact','{\"email\":\"dellofficial795@gmail.com\",\"location\":\"Howrah , West Bengal\",\"name\":\"Rohit Kumar\",\"phone\":\"+91 8017918011\"}','2026-12-12 10:07:57'),('education','[{\"icon\":\"fa fa-graduation-cap\",\"institution\":\"\",\"title\":\"Completed 10th (Matriculation) from BSEB with 70.2% (A Grade) in 2024.\",\"year\":\"\"},{\"icon\":\"fa fa-graduation-cap\",\"institution\":\"\",\"title\":\"Completed 12th (Intermediate) from BSEB with 63.6% (A Grade) in 2026.\",\"year\":\"\"}]','2026-12-12 10:07:57'),('footer','{\"copyright\":\"© 2027 Rohit Kumar • All Rights Reserved\",\"monogram\":\"RK\",\"origin\":\"Made with ❤️ from West Bengal, India\",\"role\":\"FULL-STACK DEVELOPER\",\"showTopBtn\":true,\"title\":\"ROHIT KUMAR\",\"updatedAt\":1797065007215}','2026-12-12 10:07:57'),('maintenance','{\"enabled\":false,\"mode\":\"fullscreen\",\"title\":\"Under Maintenance\",\"message\":\"We are working hard to make things even better. Please check back soon!\",\"updatedAt\":1797070790608}','2026-12-12 10:19:50'),('profile','{\"name\":\"ROHIT KUMAR\",\"photo\":\"assets\\/images\\/profile\\/avatar_20261212_110004_1e126f66.png\",\"resume\":\"assets\\/pdf\\/resume.pdf\",\"updatedAt\":1797073226348}','2026-12-12 11:00:26'),('projects','{\"-Oh35RkyHpEW77ylMDVI\":{\"desc\":\"NA\",\"image\":\"https:\\/\\/i.postimg.cc\\/RFJpzXD4\\/1.png\",\"tags\":[\"HTML\",\"CSS\",\"JS\"],\"title\":\"Job Application Tracker\",\"url\":\"https:\\/\\/cosmic-eclair-c780de.netlify.app\\/\"},\"-OhEAhau1LE0ip1ec_mD\":{\"desc\":\"NA\",\"image\":\"https:\\/\\/i.postimg.cc\\/kXT22hMy\\/chrome-14I2f-Js-Yjl.png\",\"tags\":[\"HTML\",\"CSS\",\"JS\",\"FIREBASE\"],\"title\":\"Portfolio with Admin Panel\",\"url\":\"https:\\/\\/astounding-pithivier-813fed.netlify.app\\/\"},\"-OqWgFCX7HZsARJuPgIM\":{\"desc\":\"NA\",\"image\":\"https:\\/\\/i.postimg.cc\\/8k2FkCy4\\/clipboard-2026-04-18-23-29.png\",\"tags\":[\"HTML\",\"CSS\",\"JS\"],\"title\":\"Digital Product Selling Website\",\"url\":\"https:\\/\\/endearing-sopapillas-6b8c81.netlify.app\\/\"}}','2026-12-12 10:46:57'),('services','{\"-Oh1AZa0KMmsimn_Hfkh\":{\"description\":\"Crafting elegant, user‑centric interfaces with glowing visuals and seamless workflows. I design modern, responsive layouts that balance aesthetics with functionality—ensuring every click feels intuitive and every screen looks world‑class.\",\"title\":\"Premium UI\\/UX Design\"},\"-Oh1AlkBVOVA5aWbPkhM\":{\"description\":\"End-to-end web solutions with modern front-end design and robust back-end architecture. I build responsive, scalable, and secure applications using the latest technologies, ensuring seamless user experience and efficient performance.\",\"title\":\"Full Stack Development\"},\"-Oh1B0_B2GRvEj-RCb2L\":{\"description\":\"Reliable, secure, and scalable backend deployment with automated routines and error‑proof configurations. I ensure smooth server setup, API integration, and database management—delivering performance‑optimized systems that are ready for real‑world scale.\",\"title\":\"Backend Deployment\"}}','2026-12-12 10:07:57'),('shareOptions','[{\"color\":\"#25d366\",\"enabled\":true,\"icon\":\"whatsapp\",\"label\":\"WhatsApp\",\"template\":\"https:\\/\\/wa.me\\/?text={url}%20{title}\"}]','2026-12-12 10:07:57'),('socials','[{\"icon\":\"github\",\"platform\":\"GitHub\",\"url\":\"https:\\/\\/github.com\\/Rohitkumarsaw\"},{\"icon\":\"linkedin-in\",\"platform\":\"LinkedIn\",\"url\":\"https:\\/\\/www.linkedin.com\\/in\\/rohit-kumar-saw\"},{\"icon\":\"twitter\",\"platform\":\"Twitter \\/ X\",\"url\":\"https:\\/\\/x.com\\/DELLOFFICIAL6\"},{\"icon\":\"instagram\",\"platform\":\"Instagram\",\"url\":\"https:\\/\\/www.instagram.com\\/rsgnsnvk18\\/\"},{\"icon\":\"whatsapp\",\"platform\":\"WhatsApp\",\"url\":\"https:\\/\\/wa.link\\/byvbcm\"},{\"icon\":\"telegram\",\"platform\":\"Telegram\",\"url\":\"https:\\/\\/t.me\\/Rsgnsnvk18\"}]','2026-12-12 10:07:58'),('stats','{\"yearsExp\":2,\"successRate\":80,\"projectsLive\":3}','2026-12-12 10:46:57'),('welcomeRoles','[\"FULL STACK WEB DEVELOPER\",\"VIDEO EDITOR\",\"App Developer\",\"AI&ML Student\"]','2026-12-12 10:20:30');
/*!40000 ALTER TABLE `portfolio_data` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-12 16:51:48
