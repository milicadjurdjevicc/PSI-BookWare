-- MySQL dump 10.13  Distrib 8.0.40, for Win64 (x86_64)
--
-- Host: localhost    Database: bookware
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
-- Table structure for table `app_book`
--

DROP TABLE IF EXISTS `app_book`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `app_book` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `site_id` varchar(30) NOT NULL,
  `title` varchar(100) NOT NULL,
  `author` varchar(100) NOT NULL,
  `description` longtext NOT NULL,
  `image` varchar(400) DEFAULT NULL,
  `average_rating` double NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=30 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `app_book`
--

LOCK TABLES `app_book` WRITE;
/*!40000 ALTER TABLE `app_book` DISABLE KEYS */;
INSERT INTO `app_book` VALUES (1,'sC5mAAAAMAAJ','The Wind-up Bird Chronicle','Haruki Murakami','Japan\'s most highly regarded novelist now vaults into the first ranks of international fiction writers with this heroically imaginative novel, which is at once a detective story, an account of a disintegrating marriage, and an excavation of the buried secrets of World War II. In a Tokyo suburb a young man named Toru Okada searches for his wife\'s missing cat. Soon he finds himself looking for his wife as well in a netherworld that lies beneath the placid surface of Tokyo. As these searches...','http://books.google.com/books/content?id=sC5mAAAAMAAJ&printsec=frontcover&img=1&zoom=1&imgtk=AFLRE72HhyU84HDVtguW3eD5EIQedeDQfuDzUAfxg1vdoKC3oXpxVBaZWL_BPwaSHAro3ZjtCD0yO7T8XNCH3uO3k4MI8CXeWLw5LZri3kZUoBddJl4bb0EP4VytoxaEK9ILfmTf1sf9&source=gbs_api',4),(4,'fH3bz1NdTQEC','Villette','Charlotte Brontë','Charlotte Brontë’s contemporary George Eliot wrote of Villette, “There is something almost preternatural in its power.” The deceptive stillness and security of a girls’ school provide the setting for this 1853 novel, Brontë’s last. Modelled on Brontë’s own experiences as a student and teacher in Brussels, Villette is the sombre but engrossing story of Lucy Snowe, an unmarried Englishwoman making her way in a culture deeply foreign to her. The heroine’s relationships with the fiery professor...','http://books.google.com/books/content?id=fH3bz1NdTQEC&printsec=frontcover&img=1&zoom=1&edge=curl&imgtk=AFLRE70EUUbD4rtdW6wcIwMcUZMcQ09DRnM_U0P9FA7VSHXUv8uI8n-G0aLgtT-enXAr2DNKSgVtkZ42LAXsBVm0JHRshDrcBen4DfOUUl1Trry4aRS5CyLUSaUBV2yrsLPgTqPvWFoj&source=gbs_api',0),(10,'g_B4dBvcC3MC','1Q84','Haruki Murakami','The year is 1984. Aomame sits in a taxi on the expressway in Tokyo. Her work is not the kind which can be discussed in public but she is in a hurry to carry out an assignment and, with the traffic at a stand-still, the driver proposes a solution. She agrees, but as a result of her actions starts to feel increasingly detached from the real world. She has been on a top-secret mission, and her next job will lead her to encounter the apparently superhuman founder of a religious cult. Meanwhile,...','http://books.google.com/books/content?id=g_B4dBvcC3MC&printsec=frontcover&img=1&zoom=1&imgtk=AFLRE72Iwzimp8IHi2qmgNZyxP1pXA1qPh6i4tuS7GuuB4YhNLjWzywbY5R8Fir15Yd95P-Anfoz0m5ytmt9phAWDtkmQMWWO0KUF0TdimlhODiS5lglIsi9Hp9mlnjXpGh7DwYMzg73&source=gbs_api',0),(13,'qbY7PgAACAAJ','The Plague','Albert Camus','Cut off from the rest of the world, living in fear, they each respond in their own way to the grim challenge of the deadly bacillus. Among them is Dr.Rieux, a humanitarian and healer, and it is through his eyes that we witness the devastating course of the epidemic. Written in 1947, just after the Nazi occupation of France, Camu\'s magnificent novel is also a story of courage and determination against the arbitrariness and seeming absurdity of human existence.','http://books.google.com/books/content?id=qbY7PgAACAAJ&printsec=frontcover&img=1&zoom=1&imgtk=AFLRE72dx6mCNqiL19egAFoGx6RLVy2mMEUM7TYKXisu-xBaB3UQBl0oSqXmaHFxGVxImQ4Nes6mLzSIUm9NJh7H8oK2yC8w_GliX7BVFxSkh5JEHiTGa7PxmSndEmr5kdFIuN2X789Z&source=gbs_api',0),(16,'EvqJCGeqKhsC','Pride and Prejudice','Jane Austen','This is Jane Austen\'s best-loved and most intimately known novel. From its famous opening sentence, the story of the Bennet family and of the novel\'s two protagonists, Elizabeth and Darcy, told with a wit that its author feared might prove \'rather too light and bright, and sparkling\', delights its most familiar readers as thoroughly as it does those who encounter it for the first time. And while she entertains us, she teaches us the wisdom of balance, the folly of \'pride\' and \'prejudice\'.','http://books.google.com/books/content?id=EvqJCGeqKhsC&printsec=frontcover&img=1&zoom=1&imgtk=AFLRE72TpdE5VRZ_s1PKfTNtOMcT25fsGAHiQp2iTWkb2DzfRtZKw8ljMYgXwDSfsARiMJReWDJcrcET4czdZMIo4kcIY4UTFUKA7WbMMjfyuCZyuXPHLc4p-60tZ5pyk4bhnwuDCJnL&source=gbs_api',5),(17,'MbbkFOnP7OkC','A Holiday of Love','Jude Deveraux, Arnette Lamb, Jill Barnett, Judith McNaught','When the weather outside is frightful, what better way to warm up than with four magnificent tales of love and adventure? Slip into a bubble bath or curl up in front of a roaring fire—and let New York Times bestselling romance authors Jude Deveraux, Judith McNaught, Arnette Lamb, and Jill Barnett whisk you away!In New York City in the late 1800s, a beautiful but clumsy angel turns a lonely man’s life around…In medieval Scotland, the intrigues of a Christmas Mass imperil two Highland lovers…In...','http://books.google.com/books/content?id=MbbkFOnP7OkC&printsec=frontcover&img=1&zoom=1&edge=curl&imgtk=AFLRE72ArNJoVWpiybmcjHxsqyEBz7pEKT_tFT-25adLXhEIpZcb3LAO3nx3Fp3N0uNhco7JLvro_zlMnCoAplf5KsV-UUnd5rcBOlWRzwQD0FRAqymaWXF-OqqeYjRQXJ1U9DuqQY-e&source=gbs_api',3),(18,'LUVbAAAAMAAJ','Sunset in St. Tropez','Danielle Steel','In her 55th bestselling novel, Danielle Steel explores the seasons of an extraordinary friendship, weaving the story of three couples, lifelong friends, for whom a month\'s holiday in St. Tropez becomes a summer of change, revelation, secrets, surprises, and new beginnings . . . As Diana Morrison laid the table for six at her elegant Central Park apartment, there was no warning of what was to come. Spending New Year\'s Eve together was a sacred tradition for Diana, her husband of thirty-two...','http://books.google.com/books/content?id=LUVbAAAAMAAJ&printsec=frontcover&img=1&zoom=1&imgtk=AFLRE70xnSlUVkNvNKB8nyBuJLur8M-eHWNlQZh-Qeo13Z9G4RCpvDmGlbc5y6-i1yxPRcnhLo51KgQqnWAMSlae3n2SMc_5Ji4vUFdyGyE9vpB6sWhVaKmYDep4etUiEjeTl2mgcaZc&source=gbs_api',4),(19,'SxPUCwAAQBAJ','Me Before You (Movie Tie-In)','Jojo Moyes','USA Today\'s top 100 books to read while stuck at home social distancing From the #1 New York Times bestselling author of The Giver of Stars, discover the love story that captured over 20 million hearts in Me Before You, After You, and Still Me. They had nothing in common until love gave them everything to lose . . . Louisa Clark is an ordinary girl living an exceedingly ordinary life—steady boyfriend, close family—who has barely been farther afield than their tiny village. She takes a badly...','http://books.google.com/books/publisher/content?id=SxPUCwAAQBAJ&printsec=frontcover&img=1&zoom=1&imgtk=AFLRE73C0MUILNmpPViDRHbz7WvH-Ymvn162B_ZP1NigynckS56l4Xd3dZvOd96GAVQKCjT27P-DCtgxtkji_2a8nmljAfPQ3Eu_9yr-rX-lRc_6aTNOsSIApa_KqVeWHZxYP6-AhsDC&source=gbs_api',4),(20,'mSwvswEACAAJ','Harry Potter and the Sorcerer\'s Stone','J. K. Rowling','Rescued from the outrageous neglect of his aunt and uncle, a young boy with a great destiny proves his worth while attending Hogwarts School of Witchcraft and Wizardry.','http://books.google.com/books/content?id=mSwvswEACAAJ&printsec=frontcover&img=1&zoom=1&imgtk=AFLRE70HXqHnEQMsY5iU43wQjNcUOas63TO0ZiciLBuqMIsBVvHqMNjR37hSIWBiGJSrTCqYGk_5E-VGK20a7u9XfxQHm5RHFF1alqpXSk_-1D6e_B2GZGs_NwP3NvdjAG-pyL1-1EED&source=gbs_api',4),(21,'s1gVAAAAYAAJ','Pride and Prejudice','Jane Austen','Austen’s most celebrated novel tells the story of Elizabeth Bennet, a bright, lively young woman with four sisters, and a mother determined to marry them to wealthy men. At a party near the Bennets’ home in the English countryside, Elizabeth meets the wealthy, proud Fitzwilliam Darcy. Elizabeth initially finds Darcy haughty and intolerable, but circumstances continue to unite the pair. Mr. Darcy finds himself captivated by Elizabeth’s wit and candor, while her reservations about his character...','http://books.google.com/books/content?id=s1gVAAAAYAAJ&printsec=frontcover&img=1&zoom=1&imgtk=AFLRE72TZnyyE37NvUuHay0NTlEbOnmqyq1vmvpDqsAgtKhep5XyNtgOb1sZuQPPG8RdgYENz6nRg7QH1WuSkSeM8nx47Dkc9vKWstTC8UICRcN6OiFZ1XeYL2ENpuJqw6JwZhZ_9_KE&source=gbs_api',5),(22,'WM-xDwAAQBAJ','Pride and Prejudice','Jane Austen','Reproduction of the original: Pride and Prejudice by Jane Austen','http://books.google.com/books/publisher/content?id=WM-xDwAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&imgtk=AFLRE733vGXkWlY0aWryiT6dzDMTOCKOKS90reKfaVmPCb0sk9rCWvwhTVqrifXvsj_KvWkS-uTF4NzwZBfFbpOQjVek5gupIbLmIuQjdyF8NDxBMHn0uA2Gzi0wmkJHXg03Hy--nff0&source=gbs_api',5),(23,'9xHCAgAAQBAJ','Frankenstein','Mary Shelley','Few creatures of horror have seized readers\' imaginations and held them for so long as the anguished monster of Mary Shelley\'s Frankenstein. The story of Victor Frankenstein\'s terrible creation and the havoc it caused has enthralled generations of readers and inspired countless writers of horror and suspense. Considering the novel\'s enduring success, it is remarkable that it began merely as a whim of Lord Byron\'s.\"We will each write a story,\" Byron announced to his next-door neighbors, Mary...','http://books.google.com/books/publisher/content?id=9xHCAgAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&imgtk=AFLRE70WBWpLzCY3_7M06s3PsEG3DG7ZD_61Qv8sE5Qc50Gq2rfa7YF4-X99ylA4EjKOfAVi5TvBwDRSEUQyaB-OQt3gCHXiwhGfICHv6tPFFESvbaHneukbysfyvpPgmxDXLVVvTQro&source=gbs_api',3),(24,'w9A98UIGNMAC','The Picture of Dorian Gray','Oscar Wilde','No description.','http://books.google.com/books/content?id=w9A98UIGNMAC&printsec=frontcover&img=1&zoom=1&imgtk=AFLRE71dS1GE9mQoM6ZT0CsTlhDOWbw0jk50swBn1-OnJxsK4PmVQuhoyd85D3BXNM38Wc9RYtjAGzLAMrVLlSk8qfN7m2vwvuKKMYk2PTikgsm-9yXYyBX19esscWjuRCbHZgtCiSt6&source=gbs_api',4),(25,'wq__EAAAQBAJ','Wuthering Heights',' Emily Bronte','At the centre of this novel is the passionate love between Catherine Earnshaw and Heathcliff - recounted with such emotional intensity that a plain tale of the Yorkshire moors acquires the depth and simplicity of ancient tragedy.This best-selling Norton Critical Edition is based on the 1847 first edition of the novel. For the Fourth Edition, the editor has collated the 1847 text with several modern editions and has corrected a number of variants, including accidentals. The text is accompanied...','http://books.google.com/books/publisher/content?id=wq__EAAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&imgtk=AFLRE70tOu-zRKZVtF6LN1O93CJX4qmdJG8gQ79xQ1pPwgBUJZbDtmv2a0uXO5KomKl62lpOyEyZwvgtxmZ9a0iK2S_2gPra2jf-HlBS6OB-NlXjqyJAJvHfhyzDXpSA0GtstGXgYX62&source=gbs_api',0),(27,'oQeTzgEACAAJ','The Picture of Dorian Gray','Oscar Wilde','Enthralled by his own exquisite portrait, Dorian Gray exchanges his soul for eternal youth and beauty. Influenced by his friend Lord Henry Wotton, he is drawn into a corrupt double life; indulging his desires in secret while remaining a gentleman inthe eyes of polite society. Only his portrait bears the traces of his decadence. The novel was a succès de scandale and the book was later used as evidence against Wilde at the Old Bailey in 1895. It has lost none of its power to fascinate and...','http://books.google.com/books/content?id=oQeTzgEACAAJ&printsec=frontcover&img=1&zoom=1&imgtk=AFLRE73uXUBKQ0UtUP6h9_m-VIZZvYPaOPNPxEddi5sYrF3PI1D2wbTZyQ6IaQBYlvO5MbOzq35UGeX7fO6PDcHE3gWKM0J1f4mt91jzFPlWkD2NRCpwU_NUlke79SMgX3D80NP65dgO&source=gbs_api',0),(28,'lSyvEAAAQBAJ','Notes from the Underground','Fyodor Dostoyevsky','Notes is considered by many to be one of the first existentialist novels. It presents itself as an excerpt from the rambling memoirs of a bitter, isolated, unnamed narrator (generally referred to by critics as the Underground Man) who is a retired civil servant living in St. Petersburg. The first part of the story is told in monologue form, or the underground man\'s diary, and attacks emerging Western philosophy, especially Nikolay Chernyshevsky\'s What Is to Be Done?. The second part of the...','http://books.google.com/books/publisher/content?id=lSyvEAAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&imgtk=AFLRE72kBVPJEnGtoSqgeSUnhr2zuN3xvFYhSetNo5gbtcicaPslIhpklQeM3WLIlso7j2Tmp4z_6LXP_fnTGhxdUrUdWYAtpnztU9NeBBnLDMuAI3_YtszMPM63ALHb5Y-WIapl5XpJ&source=gbs_api',0),(29,'9vVlAAAAMAAJ','Toxic Bachelors','Danielle Steel','They were best friends and the most daunting of bachelors. Charlie Harrington, a handsome philanthropist, has such high expectations for his perfect bride that no mortal need apply. Adam Weiss, a forty-something celebrity lawyer, prefers his women very young, very voluptuous, and very short-term. For Gray Hawk, a gifted artist with a knack for attracting troubled relationships, the idea of a family, particularly the family of the woman he is dating, is something he can\'t even imagine.','http://books.google.com/books/content?id=9vVlAAAAMAAJ&printsec=frontcover&img=1&zoom=1&imgtk=AFLRE71K6Zpj7KRjKAXjKc4_NEzYFKQnjVsguBXo4Ez0LvCEzmsH2x-_0Un2SJbfe1nQv5_F4ZpuGobewQPcNkUl6y8RKupIjdzeJgKSm8t6PWY5jETTxsh5iThy95V5pYPUfxkvQHG4&source=gbs_api',0);
/*!40000 ALTER TABLE `app_book` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `app_bookgenre`
--

DROP TABLE IF EXISTS `app_bookgenre`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `app_bookgenre` (
  `book_id` bigint NOT NULL,
  `genre_id` bigint NOT NULL,
  PRIMARY KEY (`book_id`,`genre_id`),
  KEY `app_bookgenre_genre_id_4d507ce0_fk_app_genre_id` (`genre_id`),
  CONSTRAINT `app_bookgenre_book_id_9ebdd4b8_fk_app_book_id` FOREIGN KEY (`book_id`) REFERENCES `app_book` (`id`),
  CONSTRAINT `app_bookgenre_genre_id_4d507ce0_fk_app_genre_id` FOREIGN KEY (`genre_id`) REFERENCES `app_genre` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `app_bookgenre`
--

LOCK TABLES `app_bookgenre` WRITE;
/*!40000 ALTER TABLE `app_bookgenre` DISABLE KEYS */;
/*!40000 ALTER TABLE `app_bookgenre` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `app_genre`
--

DROP TABLE IF EXISTS `app_genre`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `app_genre` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(30) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `app_genre`
--

LOCK TABLES `app_genre` WRITE;
/*!40000 ALTER TABLE `app_genre` DISABLE KEYS */;
/*!40000 ALTER TABLE `app_genre` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `app_inlist`
--

DROP TABLE IF EXISTS `app_inlist`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `app_inlist` (
  `book_id` bigint NOT NULL,
  `list_id` bigint NOT NULL,
  `date_added` date NOT NULL,
  PRIMARY KEY (`book_id`,`list_id`),
  KEY `app_inlist_list_id_877db177_fk_app_list_id` (`list_id`),
  CONSTRAINT `app_inlist_book_id_f3fcb023_fk_app_book_id` FOREIGN KEY (`book_id`) REFERENCES `app_book` (`id`),
  CONSTRAINT `app_inlist_list_id_877db177_fk_app_list_id` FOREIGN KEY (`list_id`) REFERENCES `app_list` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `app_inlist`
--

LOCK TABLES `app_inlist` WRITE;
/*!40000 ALTER TABLE `app_inlist` DISABLE KEYS */;
INSERT INTO `app_inlist` VALUES (1,5,'2025-10-23'),(4,7,'2025-10-22'),(10,6,'2025-10-22'),(13,11,'2025-10-22'),(19,16,'2025-10-22'),(20,17,'2025-10-22'),(25,5,'2025-10-23'),(27,5,'2025-10-23'),(28,5,'2025-10-23'),(29,15,'2025-10-23');
/*!40000 ALTER TABLE `app_inlist` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `app_like`
--

DROP TABLE IF EXISTS `app_like`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `app_like` (
  `user_id` bigint NOT NULL,
  `review_id` bigint NOT NULL,
  PRIMARY KEY (`review_id`,`user_id`),
  KEY `app_like_user_id_7eba102b_fk_app_user_id` (`user_id`),
  CONSTRAINT `app_like_review_id_dd9ad9bf_fk_app_review_id` FOREIGN KEY (`review_id`) REFERENCES `app_review` (`id`),
  CONSTRAINT `app_like_user_id_7eba102b_fk_app_user_id` FOREIGN KEY (`user_id`) REFERENCES `app_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `app_like`
--

LOCK TABLES `app_like` WRITE;
/*!40000 ALTER TABLE `app_like` DISABLE KEYS */;
INSERT INTO `app_like` VALUES (7,15);
/*!40000 ALTER TABLE `app_like` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `app_list`
--

DROP TABLE IF EXISTS `app_list`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `app_list` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `name` varchar(45) NOT NULL,
  `user_id` bigint NOT NULL,
  `default_list` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `app_list_user_id_b17a74ca_fk_app_user_id` (`user_id`),
  CONSTRAINT `app_list_user_id_b17a74ca_fk_app_user_id` FOREIGN KEY (`user_id`) REFERENCES `app_user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `app_list`
--

LOCK TABLES `app_list` WRITE;
/*!40000 ALTER TABLE `app_list` DISABLE KEYS */;
INSERT INTO `app_list` VALUES (5,'Read',5,1),(6,'Reading',5,1),(7,'Want to read',5,1),(11,'Favourite books',5,0),(12,'Read',6,1),(13,'Reading',6,1),(14,'Want to read',6,1),(15,'Read',7,1),(16,'Reading',7,1),(17,'Want to read',7,1);
/*!40000 ALTER TABLE `app_list` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `app_review`
--

DROP TABLE IF EXISTS `app_review`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `app_review` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `rating` int NOT NULL,
  `date` date NOT NULL,
  `num_of_likes` int NOT NULL,
  `num_of_reports` int NOT NULL,
  `book_id` bigint NOT NULL,
  `user_id` bigint NOT NULL,
  `comment` longtext,
  PRIMARY KEY (`id`),
  KEY `app_review_book_id_378fe186_fk_app_book_id` (`book_id`),
  KEY `app_review_user_id_54c922e0_fk_app_user_id` (`user_id`),
  CONSTRAINT `app_review_book_id_378fe186_fk_app_book_id` FOREIGN KEY (`book_id`) REFERENCES `app_book` (`id`),
  CONSTRAINT `app_review_user_id_54c922e0_fk_app_user_id` FOREIGN KEY (`user_id`) REFERENCES `app_user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `app_review`
--

LOCK TABLES `app_review` WRITE;
/*!40000 ALTER TABLE `app_review` DISABLE KEYS */;
INSERT INTO `app_review` VALUES (15,5,'2025-10-23',1,0,16,5,'Ipak sam se predomislila, najbolja je!'),(16,5,'2025-10-23',0,2,16,7,'Super knjiga!!');
/*!40000 ALTER TABLE `app_review` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `app_reviewreport`
--

DROP TABLE IF EXISTS `app_reviewreport`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `app_reviewreport` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `description` longtext NOT NULL,
  `review_id` bigint NOT NULL,
  `user_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `app_reviewreport_review_id_afe5340c_fk_app_review_id` (`review_id`),
  KEY `app_reviewreport_user_id_4c319390_fk_app_user_id` (`user_id`),
  CONSTRAINT `app_reviewreport_review_id_afe5340c_fk_app_review_id` FOREIGN KEY (`review_id`) REFERENCES `app_review` (`id`),
  CONSTRAINT `app_reviewreport_user_id_4c319390_fk_app_user_id` FOREIGN KEY (`user_id`) REFERENCES `app_user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `app_reviewreport`
--

LOCK TABLES `app_reviewreport` WRITE;
/*!40000 ALTER TABLE `app_reviewreport` DISABLE KEYS */;
INSERT INTO `app_reviewreport` VALUES (6,'Ne svidja mi se uopste ova recenzija',16,7),(7,'cringe',16,7);
/*!40000 ALTER TABLE `app_reviewreport` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `app_user`
--

DROP TABLE IF EXISTS `app_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `app_user` (
  `id` bigint NOT NULL AUTO_INCREMENT,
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
  `nickname` varchar(30) NOT NULL,
  `type` int NOT NULL,
  `icon` varchar(100) DEFAULT NULL,
  `private_information` varchar(100) NOT NULL,
  `read_books` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `app_user`
--

LOCK TABLES `app_user` WRITE;
/*!40000 ALTER TABLE `app_user` DISABLE KEYS */;
INSERT INTO `app_user` VALUES (1,'pbkdf2_sha256$1000000$6BeGTsbpeCkFnHb7kva3W1$9ihKNDXHVpq2i69w68uZYGwTkh7otfSob1j+zvqcz28=','2025-10-22 20:15:57.772421',1,'admin','','','admin@yahoo.com',1,1,'2025-10-06 11:26:28.284838','admin',2,NULL,'Default',0),(5,'pbkdf2_sha256$1000000$VwSK2lScKet9p4BPsmRx2P$rP9ze+kp2f4AeTuPoXVxhurpbCVpTiYj9OzmUDfcWKY=','2025-10-23 09:28:14.155265',0,'stevan','','','steva@gmail.com',0,1,'2025-10-22 17:20:17.612152','Steki',2,'profile_icons/testimage_et7NZJS_3JFlokL.png','Default',4),(6,'pbkdf2_sha256$1000000$1UcI2DRjJLXYep1q1sURtI$yw4ks2Rs+qFo5abH281pbHud4Nfj6PmKnyGK6DOaK9g=','2025-10-23 08:30:16.150574',0,'admin1','','','admin@gmail.com',0,1,'2025-10-22 23:08:52.284773','admin',3,'','Default',0),(7,'pbkdf2_sha256$1000000$oHDruqG4G2tbpNV8dcl1cg$H0bJoo+9poOCoQ7ouQ1xnYJ5OiVJHpLaIyjkdo8Jm84=','2025-10-23 19:16:18.753836',0,'teodora122','','','teodora.lazarevic510@gmail.com',0,1,'2025-10-22 23:47:59.563418','tejableja',1,'','negotinka',1);
/*!40000 ALTER TABLE `app_user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `app_user_groups`
--

DROP TABLE IF EXISTS `app_user_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `app_user_groups` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `group_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `app_user_groups_user_id_group_id_73b8e940_uniq` (`user_id`,`group_id`),
  KEY `app_user_groups_group_id_e774d92c_fk_auth_group_id` (`group_id`),
  CONSTRAINT `app_user_groups_group_id_e774d92c_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  CONSTRAINT `app_user_groups_user_id_e6f878f6_fk_app_user_id` FOREIGN KEY (`user_id`) REFERENCES `app_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `app_user_groups`
--

LOCK TABLES `app_user_groups` WRITE;
/*!40000 ALTER TABLE `app_user_groups` DISABLE KEYS */;
/*!40000 ALTER TABLE `app_user_groups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `app_user_user_permissions`
--

DROP TABLE IF EXISTS `app_user_user_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `app_user_user_permissions` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `user_id` bigint NOT NULL,
  `permission_id` int NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `app_user_user_permissions_user_id_permission_id_7c8316ce_uniq` (`user_id`,`permission_id`),
  KEY `app_user_user_permis_permission_id_4ef8e133_fk_auth_perm` (`permission_id`),
  CONSTRAINT `app_user_user_permis_permission_id_4ef8e133_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  CONSTRAINT `app_user_user_permissions_user_id_24780b52_fk_app_user_id` FOREIGN KEY (`user_id`) REFERENCES `app_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `app_user_user_permissions`
--

LOCK TABLES `app_user_user_permissions` WRITE;
/*!40000 ALTER TABLE `app_user_user_permissions` DISABLE KEYS */;
/*!40000 ALTER TABLE `app_user_user_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `app_viprequest`
--

DROP TABLE IF EXISTS `app_viprequest`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `app_viprequest` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `motivation` longtext NOT NULL,
  `user_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `app_viprequest_user_id_e9b8c060_fk_app_user_id` (`user_id`),
  CONSTRAINT `app_viprequest_user_id_e9b8c060_fk_app_user_id` FOREIGN KEY (`user_id`) REFERENCES `app_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `app_viprequest`
--

LOCK TABLES `app_viprequest` WRITE;
/*!40000 ALTER TABLE `app_viprequest` DISABLE KEYS */;
/*!40000 ALTER TABLE `app_viprequest` ENABLE KEYS */;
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
) ENGINE=InnoDB AUTO_INCREMENT=61 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `auth_permission`
--

LOCK TABLES `auth_permission` WRITE;
/*!40000 ALTER TABLE `auth_permission` DISABLE KEYS */;
INSERT INTO `auth_permission` VALUES (1,'Can add log entry',1,'add_logentry'),(2,'Can change log entry',1,'change_logentry'),(3,'Can delete log entry',1,'delete_logentry'),(4,'Can view log entry',1,'view_logentry'),(5,'Can add permission',2,'add_permission'),(6,'Can change permission',2,'change_permission'),(7,'Can delete permission',2,'delete_permission'),(8,'Can view permission',2,'view_permission'),(9,'Can add group',3,'add_group'),(10,'Can change group',3,'change_group'),(11,'Can delete group',3,'delete_group'),(12,'Can view group',3,'view_group'),(13,'Can add content type',4,'add_contenttype'),(14,'Can change content type',4,'change_contenttype'),(15,'Can delete content type',4,'delete_contenttype'),(16,'Can view content type',4,'view_contenttype'),(17,'Can add session',5,'add_session'),(18,'Can change session',5,'change_session'),(19,'Can delete session',5,'delete_session'),(20,'Can view session',5,'view_session'),(21,'Can add book',6,'add_book'),(22,'Can change book',6,'change_book'),(23,'Can delete book',6,'delete_book'),(24,'Can view book',6,'view_book'),(25,'Can add genre',7,'add_genre'),(26,'Can change genre',7,'change_genre'),(27,'Can delete genre',7,'delete_genre'),(28,'Can view genre',7,'view_genre'),(29,'Can add user',8,'add_user'),(30,'Can change user',8,'change_user'),(31,'Can delete user',8,'delete_user'),(32,'Can view user',8,'view_user'),(33,'Can add book genre',9,'add_bookgenre'),(34,'Can change book genre',9,'change_bookgenre'),(35,'Can delete book genre',9,'delete_bookgenre'),(36,'Can view book genre',9,'view_bookgenre'),(37,'Can add list',10,'add_list'),(38,'Can change list',10,'change_list'),(39,'Can delete list',10,'delete_list'),(40,'Can view list',10,'view_list'),(41,'Can add in list',11,'add_inlist'),(42,'Can change in list',11,'change_inlist'),(43,'Can delete in list',11,'delete_inlist'),(44,'Can view in list',11,'view_inlist'),(45,'Can add review',12,'add_review'),(46,'Can change review',12,'change_review'),(47,'Can delete review',12,'delete_review'),(48,'Can view review',12,'view_review'),(49,'Can add like',13,'add_like'),(50,'Can change like',13,'change_like'),(51,'Can delete like',13,'delete_like'),(52,'Can view like',13,'view_like'),(53,'Can add review report',14,'add_reviewreport'),(54,'Can change review report',14,'change_reviewreport'),(55,'Can delete review report',14,'delete_reviewreport'),(56,'Can view review report',14,'view_reviewreport'),(57,'Can add vip request',15,'add_viprequest'),(58,'Can change vip request',15,'change_viprequest'),(59,'Can delete vip request',15,'delete_viprequest'),(60,'Can view vip request',15,'view_viprequest');
/*!40000 ALTER TABLE `auth_permission` ENABLE KEYS */;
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
  `user_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  KEY `django_admin_log_user_id_c564eba6_fk_app_user_id` (`user_id`),
  CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  CONSTRAINT `django_admin_log_user_id_c564eba6_fk_app_user_id` FOREIGN KEY (`user_id`) REFERENCES `app_user` (`id`),
  CONSTRAINT `django_admin_log_chk_1` CHECK ((`action_flag` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_admin_log`
--

LOCK TABLES `django_admin_log` WRITE;
/*!40000 ALTER TABLE `django_admin_log` DISABLE KEYS */;
INSERT INTO `django_admin_log` VALUES (1,'2025-10-14 13:31:20.006324','1','admin',2,'[{\"changed\": {\"fields\": [\"Type\", \"Nickname\"]}}]',8,1),(2,'2025-10-14 13:32:01.794055','1','admin',2,'[{\"changed\": {\"fields\": [\"Email address\"]}}]',8,1),(3,'2025-10-14 14:37:42.100634','2','stevan',2,'[{\"changed\": {\"fields\": [\"Icon\"]}}]',8,1),(4,'2025-10-14 14:43:36.797776','2','stevan',2,'[{\"changed\": {\"fields\": [\"Icon\"]}}]',8,1),(5,'2025-10-14 14:50:23.910576','2','stevan',2,'[{\"changed\": {\"fields\": [\"Nickname\"]}}]',8,1),(6,'2025-10-15 17:57:26.623812','3','brisime',3,'',8,1),(7,'2025-10-21 19:42:06.243906','2','stevan',3,'',8,1),(8,'2025-10-22 14:00:51.339620','4','stevan',2,'[{\"changed\": {\"fields\": [\"Type\", \"Icon\"]}}]',8,1),(9,'2025-10-22 17:03:47.638805','4','stevan',3,'',8,1),(10,'2025-10-22 17:30:43.896128','5','stevan',2,'[{\"changed\": {\"fields\": [\"Type\", \"Icon\"]}}]',8,1);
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
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_content_type`
--

LOCK TABLES `django_content_type` WRITE;
/*!40000 ALTER TABLE `django_content_type` DISABLE KEYS */;
INSERT INTO `django_content_type` VALUES (1,'admin','logentry'),(6,'app','book'),(9,'app','bookgenre'),(7,'app','genre'),(11,'app','inlist'),(13,'app','like'),(10,'app','list'),(12,'app','review'),(14,'app','reviewreport'),(8,'app','user'),(15,'app','viprequest'),(3,'auth','group'),(2,'auth','permission'),(4,'contenttypes','contenttype'),(5,'sessions','session');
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
) ENGINE=InnoDB AUTO_INCREMENT=35 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_migrations`
--

LOCK TABLES `django_migrations` WRITE;
/*!40000 ALTER TABLE `django_migrations` DISABLE KEYS */;
INSERT INTO `django_migrations` VALUES (1,'contenttypes','0001_initial','2025-10-06 11:22:28.481726'),(2,'contenttypes','0002_remove_content_type_name','2025-10-06 11:22:28.673423'),(3,'auth','0001_initial','2025-10-06 11:22:29.216887'),(4,'auth','0002_alter_permission_name_max_length','2025-10-06 11:22:29.333766'),(5,'auth','0003_alter_user_email_max_length','2025-10-06 11:22:29.342357'),(6,'auth','0004_alter_user_username_opts','2025-10-06 11:22:29.351316'),(7,'auth','0005_alter_user_last_login_null','2025-10-06 11:22:29.359146'),(8,'auth','0006_require_contenttypes_0002','2025-10-06 11:22:29.369608'),(9,'auth','0007_alter_validators_add_error_messages','2025-10-06 11:22:29.397914'),(10,'auth','0008_alter_user_username_max_length','2025-10-06 11:22:29.423568'),(11,'auth','0009_alter_user_last_name_max_length','2025-10-06 11:22:29.443289'),(12,'auth','0010_alter_group_name_max_length','2025-10-06 11:22:29.477295'),(13,'auth','0011_update_proxy_permissions','2025-10-06 11:22:29.487335'),(14,'auth','0012_alter_user_first_name_max_length','2025-10-06 11:22:29.499294'),(15,'app','0001_initial','2025-10-06 11:22:31.763895'),(16,'admin','0001_initial','2025-10-06 11:22:32.045556'),(17,'admin','0002_logentry_remove_auto_add','2025-10-06 11:22:32.056694'),(18,'admin','0003_logentry_add_action_flag_choices','2025-10-06 11:22:32.071064'),(19,'sessions','0001_initial','2025-10-06 11:22:32.141110'),(20,'app','0002_user_icon','2025-10-14 14:29:51.822286'),(21,'app','0003_alter_book_image_alter_user_icon','2025-10-14 14:43:07.798199'),(22,'app','0004_list_default_list','2025-10-21 18:27:46.795854'),(23,'app','0005_inlist_date_added','2025-10-21 21:48:31.449882'),(24,'app','0006_alter_book_site_id','2025-10-21 23:17:30.250883'),(25,'app','0007_alter_book_image','2025-10-22 00:51:19.854883'),(26,'app','0008_alter_book_image','2025-10-22 00:53:36.972899'),(28,'app','0009_book_categories_book_num_of_pages_book_year','2025-10-22 19:16:49.839396'),(29,'app','0010_remove_book_categories_remove_book_num_of_pages_and_more','2025-10-22 19:16:50.104989'),(30,'app','0011_reviewreport_user','2025-10-22 20:37:19.514579'),(31,'app','0012_user_private_information_alter_user_type','2025-10-22 23:04:40.057803'),(32,'app','0013_alter_user_private_information','2025-10-22 23:05:22.217784'),(33,'app','0014_user_read_books','2025-10-23 08:42:44.673750'),(34,'app','0015_remove_user_level','2025-10-23 08:59:34.335131');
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
INSERT INTO `django_session` VALUES ('839twl86sn3521vm1m1acrwsi1vnno9z','.eJxVjMsOwiAQRf-FtSEM0NK6dO83kJmBkaqBpI-V8d-1SRe6veec-1IRt7XEbclznJI6q16dfjdCfuS6g3THemuaW13nifSu6IMu-tpSfl4O9--g4FK-dehJ2Jls2LvOknQDmNGio2CTyxSAxQ5ZDBChsE0o0IF4GsFLEmD1_gD1tDjY:1vBhxT:VvDISeuisbPA9ys0wLxpnwu2VkOeh5_SXhURhb6zNXo','2025-11-05 23:09:31.897933'),('qj9f41ehnniaopug0t9950ac9d59fhh9','.eJxVjMEOwiAQRP-FsyGWFrZ49O43kGWXlaqhSWlPxn-XJj3oaZJ5b-atAm5rDltNS5hYXRSo028XkZ6p7IAfWO6zprmsyxT1ruiDVn2bOb2uh_t3kLHmth5wEA9W0HggiGSJPDlpgVHsCA1biOwNwpmd9ILMQg7QjL7rY6c-XxmsOT0:1vC0nK:FmHLwz6yFrvGXAtAIqsCcbLeqlmQF2OeWYGxwOhjx1E','2025-11-06 19:16:18.757563'),('r3z4nprbwgdmjk0u0is7721dy7h76yws','.eJxVjEEOwiAQRe_C2hCEMqBL956BzDCDVA1NSrsy3l2bdKHb_977L5VwXWpau8xpZHVWXh1-N8L8kLYBvmO7TTpPbZlH0puid9r1dWJ5Xnb376Bir9-aouPA1ngBjpEHQlOYijcCyGApn8AYtoUCOAJEweyzAySOEIajU-8PDhM45w:1vBcku:KLv7-UoQ5QMfEuThpqwRuRMVGHW5vpug67SzBLVEBr8','2025-11-05 17:36:12.532264'),('w7q80nhl9o48ilty3a68r4tmdw9mdo5g','.eJxVjEEOwiAQRe_C2pCWDgy4dO8ZyMBMpWpoUtqV8e7apAvd_vfef6lI21ri1mSJE6uzsur0uyXKD6k74DvV26zzXNdlSnpX9EGbvs4sz8vh_h0UauVbpwHIYGK2hNkFMxroevSeEQxmBEEY0FBy3mVJnWMerQTog4AE76x6fwDcYzeV:1vBrM8:7WRnq4-2CBmkJUG6x0o4W4cYacl_HJyxJ4E6gV_Kozc','2025-11-06 09:11:36.567526');
/*!40000 ALTER TABLE `django_session` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-10-23 21:56:01
