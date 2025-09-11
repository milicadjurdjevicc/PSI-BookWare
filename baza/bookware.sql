CREATE DATABASE  IF NOT EXISTS `bookware` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `bookware`;
-- MySQL dump 10.13  Distrib 8.0.40, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: bookware
-- ------------------------------------------------------
-- Server version	8.0.40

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
-- Table structure for table `knjiga`
--

DROP TABLE IF EXISTS `knjiga`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `knjiga` (
  `id_knjige` int NOT NULL AUTO_INCREMENT,
  `url` varchar(200) NOT NULL,
  `prosecna_ocena` decimal(3,2) NOT NULL,
  PRIMARY KEY (`id_knjige`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `knjiga`
--

LOCK TABLES `knjiga` WRITE;
/*!40000 ALTER TABLE `knjiga` DISABLE KEYS */;
/*!40000 ALTER TABLE `knjiga` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `korisnik`
--

DROP TABLE IF EXISTS `korisnik`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `korisnik` (
  `id_korisnika` int NOT NULL AUTO_INCREMENT,
  `korisnicko_ime` varchar(20) NOT NULL,
  `lozinka` varchar(50) NOT NULL,
  `nadimak` varchar(30) NOT NULL,
  `email` varchar(50) NOT NULL,
  `tip` int NOT NULL,
  `nivo` int NOT NULL,
  PRIMARY KEY (`id_korisnika`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `korisnik`
--

LOCK TABLES `korisnik` WRITE;
/*!40000 ALTER TABLE `korisnik` DISABLE KEYS */;
/*!40000 ALTER TABLE `korisnik` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lista`
--

DROP TABLE IF EXISTS `lista`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `lista` (
  `id_liste` int NOT NULL AUTO_INCREMENT,
  `naziv` varchar(45) NOT NULL,
  `id_korisnika` int NOT NULL,
  PRIMARY KEY (`id_liste`),
  KEY `FK_lista_korisnik_idx` (`id_korisnika`),
  CONSTRAINT `FK_lista_korisnik` FOREIGN KEY (`id_korisnika`) REFERENCES `korisnik` (`id_korisnika`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lista`
--

LOCK TABLES `lista` WRITE;
/*!40000 ALTER TABLE `lista` DISABLE KEYS */;
/*!40000 ALTER TABLE `lista` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prijava_recenzije`
--

DROP TABLE IF EXISTS `prijava_recenzije`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prijava_recenzije` (
  ` id_prijave` int NOT NULL AUTO_INCREMENT,
  `id_recenzije` int NOT NULL,
  `opis` varchar(500) DEFAULT NULL,
  PRIMARY KEY (` id_prijave`),
  KEY `FK_prijava_recenzija_idx` (`id_recenzije`),
  CONSTRAINT `FK_prijava_recenzija` FOREIGN KEY (`id_recenzije`) REFERENCES `recenzija` (`id_recenzije`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prijava_recenzije`
--

LOCK TABLES `prijava_recenzije` WRITE;
/*!40000 ALTER TABLE `prijava_recenzije` DISABLE KEYS */;
/*!40000 ALTER TABLE `prijava_recenzije` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pripada`
--

DROP TABLE IF EXISTS `pripada`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pripada` (
  `id_pripada` int NOT NULL AUTO_INCREMENT,
  `id_zanra` int NOT NULL,
  `id_knjige` int NOT NULL,
  PRIMARY KEY (`id_pripada`),
  KEY `FK_pripada_zanr_idx` (`id_zanra`),
  KEY `FK_pripada_knjiga_idx` (`id_knjige`),
  CONSTRAINT `FK_pripada_knjiga` FOREIGN KEY (`id_knjige`) REFERENCES `knjiga` (`id_knjige`) ON UPDATE CASCADE,
  CONSTRAINT `FK_pripada_zanr` FOREIGN KEY (`id_zanra`) REFERENCES `zanr` (`id_zanra`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pripada`
--

LOCK TABLES `pripada` WRITE;
/*!40000 ALTER TABLE `pripada` DISABLE KEYS */;
/*!40000 ALTER TABLE `pripada` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `recenzija`
--

DROP TABLE IF EXISTS `recenzija`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `recenzija` (
  `id_recenzije` int NOT NULL AUTO_INCREMENT,
  `id_korisnika` int NOT NULL,
  `id_knjige` int NOT NULL,
  `ocena` int NOT NULL,
  `komentar` varchar(500) DEFAULT NULL,
  `datum` datetime NOT NULL,
  `broj_svidjanja` int NOT NULL,
  `broj_prijava` int NOT NULL,
  PRIMARY KEY (`id_recenzije`),
  KEY `FK_recenzija_korisnik_idx` (`id_korisnika`),
  KEY `FK_recenzija_knjiga_idx` (`id_knjige`),
  CONSTRAINT `FK_recenzija_knjiga` FOREIGN KEY (`id_knjige`) REFERENCES `knjiga` (`id_knjige`) ON UPDATE CASCADE,
  CONSTRAINT `FK_recenzija_korisnik` FOREIGN KEY (`id_korisnika`) REFERENCES `korisnik` (`id_korisnika`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `recenzija`
--

LOCK TABLES `recenzija` WRITE;
/*!40000 ALTER TABLE `recenzija` DISABLE KEYS */;
/*!40000 ALTER TABLE `recenzija` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `svidjanje`
--

DROP TABLE IF EXISTS `svidjanje`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `svidjanje` (
  `id_svidjanja` int NOT NULL AUTO_INCREMENT,
  `id_korisnika` int NOT NULL,
  `id_recenzije` int NOT NULL,
  PRIMARY KEY (`id_svidjanja`),
  KEY `FK_svidjanje_korisnik_idx` (`id_korisnika`),
  KEY `FK_svidjanje_recenzija_idx` (`id_recenzije`),
  CONSTRAINT `FK_svidjanje_korisnik` FOREIGN KEY (`id_korisnika`) REFERENCES `korisnik` (`id_korisnika`) ON UPDATE CASCADE,
  CONSTRAINT `FK_svidjanje_recenzija` FOREIGN KEY (`id_recenzije`) REFERENCES `recenzija` (`id_recenzije`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `svidjanje`
--

LOCK TABLES `svidjanje` WRITE;
/*!40000 ALTER TABLE `svidjanje` DISABLE KEYS */;
/*!40000 ALTER TABLE `svidjanje` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `u_listi`
--

DROP TABLE IF EXISTS `u_listi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `u_listi` (
  `id_u_listi` int NOT NULL AUTO_INCREMENT,
  `id_knjige` int NOT NULL,
  `id_liste` int NOT NULL,
  PRIMARY KEY (`id_u_listi`),
  KEY `FK_uListi_lista_idx` (`id_liste`),
  KEY `FK_uListi_knjiga_idx` (`id_knjige`),
  CONSTRAINT `FK_uListi_knjiga` FOREIGN KEY (`id_knjige`) REFERENCES `knjiga` (`id_knjige`) ON UPDATE CASCADE,
  CONSTRAINT `FK_uListi_lista` FOREIGN KEY (`id_liste`) REFERENCES `lista` (`id_liste`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `u_listi`
--

LOCK TABLES `u_listi` WRITE;
/*!40000 ALTER TABLE `u_listi` DISABLE KEYS */;
/*!40000 ALTER TABLE `u_listi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vip_zahtev`
--

DROP TABLE IF EXISTS `vip_zahtev`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vip_zahtev` (
  `id_zahteva` int NOT NULL AUTO_INCREMENT,
  `id_korisnika` int NOT NULL,
  `motivacija` varchar(500) DEFAULT NULL,
  PRIMARY KEY (`id_zahteva`),
  KEY `FK_zahtev_korisnik_idx` (`id_korisnika`),
  CONSTRAINT `FK_zahtev_korisnik` FOREIGN KEY (`id_korisnika`) REFERENCES `korisnik` (`id_korisnika`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vip_zahtev`
--

LOCK TABLES `vip_zahtev` WRITE;
/*!40000 ALTER TABLE `vip_zahtev` DISABLE KEYS */;
/*!40000 ALTER TABLE `vip_zahtev` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `zanr`
--

DROP TABLE IF EXISTS `zanr`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `zanr` (
  `id_zanra` int NOT NULL AUTO_INCREMENT,
  `naziv` varchar(30) NOT NULL,
  PRIMARY KEY (`id_zanra`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `zanr`
--

LOCK TABLES `zanr` WRITE;
/*!40000 ALTER TABLE `zanr` DISABLE KEYS */;
/*!40000 ALTER TABLE `zanr` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-09-11 13:08:00
