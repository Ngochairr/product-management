-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
--
-- Host: localhost    Database: product_management
-- ------------------------------------------------------
-- Server version	8.0.44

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
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `product_code` varchar(20) NOT NULL,
  `name` varchar(100) NOT NULL,
  `price` decimal(38,2) NOT NULL,
  `quantity` int DEFAULT '0',
  `category` varchar(255) NOT NULL,
  `description` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `product_code` (`product_code`)
) ENGINE=InnoDB AUTO_INCREMENT=87 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (3,'P003','Samsung Galaxy S24',899.99,20,'Electronics','Flagship Android smartphone','2025-11-29 01:24:17'),(4,'P004','Office Chair Ergonomics',199.99,50,'Furniture','Comfortable office chair with lumbar support','2025-11-29 01:24:17'),(5,'P005','Standing Desk',399.99,15,'Furniture','Adjustable height standing desk','2025-11-29 01:24:17'),(6,'P006','d',1.00,67,'Furniture','D','2025-11-28 20:28:58'),(47,'P077','Sony WH-1000XM5 Headphones',349.99,30,'Electronics','Noise-canceling wireless headphones','2025-12-05 11:26:17'),(48,'P007','Apple MacBook Air M3',1199.99,18,'Electronics','Lightweight laptop with M3 chip','2025-12-05 11:26:17'),(49,'P008','Logitech MX Master 3S Mouse',99.99,75,'Electronics','Advanced ergonomic wireless mouse','2025-12-05 11:26:17'),(50,'P009','4K Smart TV Samsung 55\"',599.99,12,'Electronics','Ultra HD Smart TV with HDR10+','2025-12-05 11:26:17'),(51,'P010','Bluetooth Speaker JBL Charge 5',149.99,40,'Electronics','Portable waterproof speaker','2025-12-05 11:26:17'),(52,'P011','Wooden Dining Table Set',699.99,5,'Furniture','Solid wood dining table with 4 chairs','2025-12-05 11:26:17'),(53,'P012','Queen-Sized Memory Foam Mattress',499.99,8,'Furniture','Cooling gel memory foam mattress','2025-12-05 11:26:17'),(54,'P013','Bookshelf 5-Tier Modern',129.99,20,'Furniture','Wooden minimalist bookshelf','2025-12-05 11:26:17'),(55,'P014','Recliner Sofa Chair',299.99,10,'Furniture','Comfortable recliner with soft cushioning','2025-12-05 11:26:17'),(56,'P015','Wardrobe Closet 3-Door',249.99,7,'Furniture','Spacious wardrobe for clothing storage','2025-12-05 11:26:17'),(57,'P016','Air Fryer Philips XL',179.99,25,'Home Appliances','Large capacity air fryer for healthy cooking','2025-12-05 11:26:17'),(58,'P017','Dyson V12 Cordless Vacuum',599.99,15,'Home Appliances','Lightweight powerful vacuum cleaner','2025-12-05 11:26:17'),(59,'P018','Microwave Oven Panasonic',129.99,30,'Home Appliances','1000W digital microwave oven','2025-12-05 11:26:17'),(60,'P019','Electric Kettle Steel 1.7L',39.99,60,'Home Appliances','Fast-boil stainless steel kettle','2025-12-05 11:26:17'),(61,'P020','Washing Machine LG 9kg',699.99,6,'Home Appliances','Energy-efficient front-load washer','2025-12-05 11:26:17'),(62,'P021','Winter Jacket Men',89.99,40,'Clothing','Warm insulated winter jacket','2025-12-05 11:26:17'),(63,'P022','Women’s Running Shoes Nike',129.99,50,'Clothing','Lightweight breathable running shoes','2025-12-05 11:26:17'),(64,'P023','Casual Men T-Shirt',19.99,100,'Clothing','Soft cotton T-shirt','2025-12-05 11:26:17'),(65,'P024','Women’s Handbag Leather',79.99,30,'Clothing','Premium leather handbag','2025-12-05 11:26:17'),(66,'P025','Men Formal Shoes',69.99,35,'Clothing','Elegant leather formal shoes','2025-12-05 11:26:17'),(67,'P026','Skincare Set L’Oréal',59.99,80,'Beauty','Daily skincare set for hydration','2025-12-05 11:26:17'),(68,'P027','Hair Dryer Philips',39.99,45,'Beauty','1400W compact hair dryer','2025-12-05 11:26:17'),(69,'P028','Perfume Dior Sauvage',129.99,20,'Beauty','Top-selling premium fragrance','2025-12-05 11:26:17'),(70,'P029','Makeup Brush Set 24pc',29.99,60,'Beauty','Professional makeup brushes','2025-12-05 11:26:17'),(71,'P030','Nail Polish Kit 12 Colors',19.99,70,'Beauty','Long-lasting nail polish set','2025-12-05 11:26:17'),(72,'P031','Yoga Mat Premium',29.99,80,'Sports','Non-slip yoga mat for workouts','2025-12-05 11:26:17'),(73,'P032','Adjustable Dumbbells 20kg',89.99,25,'Sports','Set of adjustable dumbbells','2025-12-05 11:26:17'),(74,'P033','Football Adidas Pro',49.99,50,'Sports','Professional training football','2025-12-05 11:26:17'),(75,'P034','Treadmill Foldable',699.99,5,'Sports','Space-saving home treadmill','2025-12-05 11:26:17'),(76,'P035','Cycling Helmet Adult',39.99,40,'Sports','Shock-resistant cycling helmet','2025-12-05 11:26:17'),(77,'P036','The Lord of the Rings Trilogy',39.99,40,'Books','Hardcover edition of LOTR trilogy','2025-12-05 11:26:17'),(78,'P037','Atomic Habits',19.99,100,'Books','Best-selling personal development book','2025-12-05 11:26:17'),(79,'P038','Harry Potter Complete Set',89.99,30,'Books','All 7 books boxed set','2025-12-05 11:26:17'),(80,'P039','Clean Code',49.99,20,'Books','Must-read programming book by Robert C. Martin','2025-12-05 11:26:17'),(81,'P040','The Art of War',14.99,80,'Books','Classic strategy book','2025-12-05 11:26:17'),(82,'P041','Lego Star Wars Starfighter',79.99,25,'Toys','Popular LEGO set for kids','2025-12-05 11:26:17'),(83,'P042','RC Car Off-road',59.99,35,'Toys','Durable remote-control racing car','2025-12-05 11:26:17'),(84,'P043','Barbie Dreamhouse Doll',89.99,40,'Toys','Barbie doll with accessories','2025-12-05 11:26:17'),(85,'P044','Puzzle 1000 Pieces',14.99,100,'Toys','Scenic landscape puzzle','2025-12-05 11:26:17'),(86,'P045','Building Blocks Mega Set',24.99,60,'Toys','Educational building block set for kids','2025-12-05 11:26:17');
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-12-05 22:58:31
