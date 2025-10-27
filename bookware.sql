-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: localhost    Database: bookware
-- ------------------------------------------------------
-- Server version	8.0.43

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
) ENGINE=InnoDB AUTO_INCREMENT=61 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `app_book`
--

LOCK TABLES `app_book` WRITE;
/*!40000 ALTER TABLE `app_book` DISABLE KEYS */;
INSERT INTO `app_book` VALUES (1,'sC5mAAAAMAAJ','The Wind-up Bird Chronicle','Haruki Murakami','Japan\'s most highly regarded novelist now vaults into the first ranks of international fiction writers with this heroically imaginative novel, which is at once a detective story, an account of a disintegrating marriage, and an excavation of the buried secrets of World War II. In a Tokyo suburb a young man named Toru Okada searches for his wife\'s missing cat. Soon he finds himself looking for his wife as well in a netherworld that lies beneath the placid surface of Tokyo. As these searches...','http://books.google.com/books/content?id=sC5mAAAAMAAJ&printsec=frontcover&img=1&zoom=1&imgtk=AFLRE72HhyU84HDVtguW3eD5EIQedeDQfuDzUAfxg1vdoKC3oXpxVBaZWL_BPwaSHAro3ZjtCD0yO7T8XNCH3uO3k4MI8CXeWLw5LZri3kZUoBddJl4bb0EP4VytoxaEK9ILfmTf1sf9&source=gbs_api',4),(4,'fH3bz1NdTQEC','Villette','Charlotte Brontë','Charlotte Brontë’s contemporary George Eliot wrote of Villette, “There is something almost preternatural in its power.” The deceptive stillness and security of a girls’ school provide the setting for this 1853 novel, Brontë’s last. Modelled on Brontë’s own experiences as a student and teacher in Brussels, Villette is the sombre but engrossing story of Lucy Snowe, an unmarried Englishwoman making her way in a culture deeply foreign to her. The heroine’s relationships with the fiery professor...','http://books.google.com/books/content?id=fH3bz1NdTQEC&printsec=frontcover&img=1&zoom=1&edge=curl&imgtk=AFLRE70EUUbD4rtdW6wcIwMcUZMcQ09DRnM_U0P9FA7VSHXUv8uI8n-G0aLgtT-enXAr2DNKSgVtkZ42LAXsBVm0JHRshDrcBen4DfOUUl1Trry4aRS5CyLUSaUBV2yrsLPgTqPvWFoj&source=gbs_api',0),(10,'g_B4dBvcC3MC','1Q84','Haruki Murakami','The year is 1984. Aomame sits in a taxi on the expressway in Tokyo. Her work is not the kind which can be discussed in public but she is in a hurry to carry out an assignment and, with the traffic at a stand-still, the driver proposes a solution. She agrees, but as a result of her actions starts to feel increasingly detached from the real world. She has been on a top-secret mission, and her next job will lead her to encounter the apparently superhuman founder of a religious cult. Meanwhile,...','http://books.google.com/books/content?id=g_B4dBvcC3MC&printsec=frontcover&img=1&zoom=1&imgtk=AFLRE72Iwzimp8IHi2qmgNZyxP1pXA1qPh6i4tuS7GuuB4YhNLjWzywbY5R8Fir15Yd95P-Anfoz0m5ytmt9phAWDtkmQMWWO0KUF0TdimlhODiS5lglIsi9Hp9mlnjXpGh7DwYMzg73&source=gbs_api',0),(13,'qbY7PgAACAAJ','The Plague','Albert Camus','Cut off from the rest of the world, living in fear, they each respond in their own way to the grim challenge of the deadly bacillus. Among them is Dr.Rieux, a humanitarian and healer, and it is through his eyes that we witness the devastating course of the epidemic. Written in 1947, just after the Nazi occupation of France, Camu\'s magnificent novel is also a story of courage and determination against the arbitrariness and seeming absurdity of human existence.','http://books.google.com/books/content?id=qbY7PgAACAAJ&printsec=frontcover&img=1&zoom=1&imgtk=AFLRE72dx6mCNqiL19egAFoGx6RLVy2mMEUM7TYKXisu-xBaB3UQBl0oSqXmaHFxGVxImQ4Nes6mLzSIUm9NJh7H8oK2yC8w_GliX7BVFxSkh5JEHiTGa7PxmSndEmr5kdFIuN2X789Z&source=gbs_api',0),(16,'EvqJCGeqKhsC','Pride and Prejudice','Jane Austen','This is Jane Austen\'s best-loved and most intimately known novel. From its famous opening sentence, the story of the Bennet family and of the novel\'s two protagonists, Elizabeth and Darcy, told with a wit that its author feared might prove \'rather too light and bright, and sparkling\', delights its most familiar readers as thoroughly as it does those who encounter it for the first time. And while she entertains us, she teaches us the wisdom of balance, the folly of \'pride\' and \'prejudice\'.','http://books.google.com/books/content?id=EvqJCGeqKhsC&printsec=frontcover&img=1&zoom=1&imgtk=AFLRE72TpdE5VRZ_s1PKfTNtOMcT25fsGAHiQp2iTWkb2DzfRtZKw8ljMYgXwDSfsARiMJReWDJcrcET4czdZMIo4kcIY4UTFUKA7WbMMjfyuCZyuXPHLc4p-60tZ5pyk4bhnwuDCJnL&source=gbs_api',4),(17,'MbbkFOnP7OkC','A Holiday of Love','Jude Deveraux, Arnette Lamb, Jill Barnett, Judith McNaught','When the weather outside is frightful, what better way to warm up than with four magnificent tales of love and adventure? Slip into a bubble bath or curl up in front of a roaring fire—and let New York Times bestselling romance authors Jude Deveraux, Judith McNaught, Arnette Lamb, and Jill Barnett whisk you away!In New York City in the late 1800s, a beautiful but clumsy angel turns a lonely man’s life around…In medieval Scotland, the intrigues of a Christmas Mass imperil two Highland lovers…In...','http://books.google.com/books/content?id=MbbkFOnP7OkC&printsec=frontcover&img=1&zoom=1&edge=curl&imgtk=AFLRE72ArNJoVWpiybmcjHxsqyEBz7pEKT_tFT-25adLXhEIpZcb3LAO3nx3Fp3N0uNhco7JLvro_zlMnCoAplf5KsV-UUnd5rcBOlWRzwQD0FRAqymaWXF-OqqeYjRQXJ1U9DuqQY-e&source=gbs_api',3),(18,'LUVbAAAAMAAJ','Sunset in St. Tropez','Danielle Steel','In her 55th bestselling novel, Danielle Steel explores the seasons of an extraordinary friendship, weaving the story of three couples, lifelong friends, for whom a month\'s holiday in St. Tropez becomes a summer of change, revelation, secrets, surprises, and new beginnings . . . As Diana Morrison laid the table for six at her elegant Central Park apartment, there was no warning of what was to come. Spending New Year\'s Eve together was a sacred tradition for Diana, her husband of thirty-two...','http://books.google.com/books/content?id=LUVbAAAAMAAJ&printsec=frontcover&img=1&zoom=1&imgtk=AFLRE70xnSlUVkNvNKB8nyBuJLur8M-eHWNlQZh-Qeo13Z9G4RCpvDmGlbc5y6-i1yxPRcnhLo51KgQqnWAMSlae3n2SMc_5Ji4vUFdyGyE9vpB6sWhVaKmYDep4etUiEjeTl2mgcaZc&source=gbs_api',4),(19,'SxPUCwAAQBAJ','Me Before You (Movie Tie-In)','Jojo Moyes','USA Today\'s top 100 books to read while stuck at home social distancing From the #1 New York Times bestselling author of The Giver of Stars, discover the love story that captured over 20 million hearts in Me Before You, After You, and Still Me. They had nothing in common until love gave them everything to lose . . . Louisa Clark is an ordinary girl living an exceedingly ordinary life—steady boyfriend, close family—who has barely been farther afield than their tiny village. She takes a badly...','http://books.google.com/books/publisher/content?id=SxPUCwAAQBAJ&printsec=frontcover&img=1&zoom=1&imgtk=AFLRE73C0MUILNmpPViDRHbz7WvH-Ymvn162B_ZP1NigynckS56l4Xd3dZvOd96GAVQKCjT27P-DCtgxtkji_2a8nmljAfPQ3Eu_9yr-rX-lRc_6aTNOsSIApa_KqVeWHZxYP6-AhsDC&source=gbs_api',4.5),(20,'mSwvswEACAAJ','Harry Potter and the Sorcerer\'s Stone','J. K. Rowling','Rescued from the outrageous neglect of his aunt and uncle, a young boy with a great destiny proves his worth while attending Hogwarts School of Witchcraft and Wizardry.','http://books.google.com/books/content?id=mSwvswEACAAJ&printsec=frontcover&img=1&zoom=1&imgtk=AFLRE70HXqHnEQMsY5iU43wQjNcUOas63TO0ZiciLBuqMIsBVvHqMNjR37hSIWBiGJSrTCqYGk_5E-VGK20a7u9XfxQHm5RHFF1alqpXSk_-1D6e_B2GZGs_NwP3NvdjAG-pyL1-1EED&source=gbs_api',4.67),(21,'s1gVAAAAYAAJ','Pride and Prejudice','Jane Austen','Austen’s most celebrated novel tells the story of Elizabeth Bennet, a bright, lively young woman with four sisters, and a mother determined to marry them to wealthy men. At a party near the Bennets’ home in the English countryside, Elizabeth meets the wealthy, proud Fitzwilliam Darcy. Elizabeth initially finds Darcy haughty and intolerable, but circumstances continue to unite the pair. Mr. Darcy finds himself captivated by Elizabeth’s wit and candor, while her reservations about his character...','http://books.google.com/books/content?id=s1gVAAAAYAAJ&printsec=frontcover&img=1&zoom=1&imgtk=AFLRE72TZnyyE37NvUuHay0NTlEbOnmqyq1vmvpDqsAgtKhep5XyNtgOb1sZuQPPG8RdgYENz6nRg7QH1WuSkSeM8nx47Dkc9vKWstTC8UICRcN6OiFZ1XeYL2ENpuJqw6JwZhZ_9_KE&source=gbs_api',4),(22,'WM-xDwAAQBAJ','Pride and Prejudice','Jane Austen','Reproduction of the original: Pride and Prejudice by Jane Austen','http://books.google.com/books/publisher/content?id=WM-xDwAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&imgtk=AFLRE733vGXkWlY0aWryiT6dzDMTOCKOKS90reKfaVmPCb0sk9rCWvwhTVqrifXvsj_KvWkS-uTF4NzwZBfFbpOQjVek5gupIbLmIuQjdyF8NDxBMHn0uA2Gzi0wmkJHXg03Hy--nff0&source=gbs_api',4),(23,'9xHCAgAAQBAJ','Frankenstein','Mary Shelley','Few creatures of horror have seized readers\' imaginations and held them for so long as the anguished monster of Mary Shelley\'s Frankenstein. The story of Victor Frankenstein\'s terrible creation and the havoc it caused has enthralled generations of readers and inspired countless writers of horror and suspense. Considering the novel\'s enduring success, it is remarkable that it began merely as a whim of Lord Byron\'s.\"We will each write a story,\" Byron announced to his next-door neighbors, Mary...','http://books.google.com/books/publisher/content?id=9xHCAgAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&imgtk=AFLRE70WBWpLzCY3_7M06s3PsEG3DG7ZD_61Qv8sE5Qc50Gq2rfa7YF4-X99ylA4EjKOfAVi5TvBwDRSEUQyaB-OQt3gCHXiwhGfICHv6tPFFESvbaHneukbysfyvpPgmxDXLVVvTQro&source=gbs_api',4),(24,'w9A98UIGNMAC','The Picture of Dorian Gray','Oscar Wilde','No description.','http://books.google.com/books/content?id=w9A98UIGNMAC&printsec=frontcover&img=1&zoom=1&imgtk=AFLRE71dS1GE9mQoM6ZT0CsTlhDOWbw0jk50swBn1-OnJxsK4PmVQuhoyd85D3BXNM38Wc9RYtjAGzLAMrVLlSk8qfN7m2vwvuKKMYk2PTikgsm-9yXYyBX19esscWjuRCbHZgtCiSt6&source=gbs_api',5),(25,'wq__EAAAQBAJ','Wuthering Heights',' Emily Bronte','At the centre of this novel is the passionate love between Catherine Earnshaw and Heathcliff - recounted with such emotional intensity that a plain tale of the Yorkshire moors acquires the depth and simplicity of ancient tragedy.This best-selling Norton Critical Edition is based on the 1847 first edition of the novel. For the Fourth Edition, the editor has collated the 1847 text with several modern editions and has corrected a number of variants, including accidentals. The text is accompanied...','http://books.google.com/books/publisher/content?id=wq__EAAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&imgtk=AFLRE70tOu-zRKZVtF6LN1O93CJX4qmdJG8gQ79xQ1pPwgBUJZbDtmv2a0uXO5KomKl62lpOyEyZwvgtxmZ9a0iK2S_2gPra2jf-HlBS6OB-NlXjqyJAJvHfhyzDXpSA0GtstGXgYX62&source=gbs_api',3),(28,'lSyvEAAAQBAJ','Notes from the Underground','Fyodor Dostoyevsky','Notes is considered by many to be one of the first existentialist novels. It presents itself as an excerpt from the rambling memoirs of a bitter, isolated, unnamed narrator (generally referred to by critics as the Underground Man) who is a retired civil servant living in St. Petersburg. The first part of the story is told in monologue form, or the underground man\'s diary, and attacks emerging Western philosophy, especially Nikolay Chernyshevsky\'s What Is to Be Done?. The second part of the...','http://books.google.com/books/publisher/content?id=lSyvEAAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&imgtk=AFLRE72kBVPJEnGtoSqgeSUnhr2zuN3xvFYhSetNo5gbtcicaPslIhpklQeM3WLIlso7j2Tmp4z_6LXP_fnTGhxdUrUdWYAtpnztU9NeBBnLDMuAI3_YtszMPM63ALHb5Y-WIapl5XpJ&source=gbs_api',4),(29,'oQeTzgEACAAJ','The Picture of Dorian Gray','Oscar Wilde','Enthralled by his own exquisite portrait, Dorian Gray exchanges his soul for eternal youth and beauty. Influenced by his friend Lord Henry Wotton, he is drawn into a corrupt double life; indulging his desires in secret while remaining a gentleman inthe eyes of polite society. Only his portrait bears the traces of his decadence. The novel was a succès de scandale and the book was later used as evidence against Wilde at the Old Bailey in 1895. It has lost none of its power to fascinate and...','http://books.google.com/books/content?id=oQeTzgEACAAJ&printsec=frontcover&img=1&zoom=1&imgtk=AFLRE70joFWUHoNmvVm7bR9ijd2dkfXGULbpVXTTX9llNX8OjhPdr6OheftiaTyn6Pl3Mge-V81-WJEJ_jn6QguaHhwrIEM9OlNw-MnAouLk-7eSdC6Prm7FTZSuwvi8Exsk359qZ5mc&source=gbs_api',5),(30,'03WquAAACAAJ','Jane Eyre','Charlotte Brontë','Bronte\'s infamous Gothic novel tells the story of orphan Jane, a child of unfortunate circumstances. Raised and treated badly by her aunt and cousins and eventually sent away to a cruel boarding school, it is not until Jane becomes a governess at Thornfield that she finds happiness. Meek, measured, but determined, Jane soon falls in love with her brooding and stormy master, Mr Rochester, but it is not long before strange and unnerving events occur in the house and Jane is forced to leave...','http://books.google.com/books/content?id=03WquAAACAAJ&printsec=frontcover&img=1&zoom=1&imgtk=AFLRE739Lzz22IT0bi1mogPVWDRJCzf_cQQXH63P3gb7yYAkBsm48ZMRMZ4cgV1X0ILh3nq74yZcrZQRsMekWGUAlMUPTvtgQtReQLaZQJK1MiWE0jDRLxyAdjO8tEgYPkRLWR9KulAD&source=gbs_api',3.33),(33,'uycf7ReHlYYC','Last Voyage of the Valentina','Santa Montefiore','Exotically beautiful but desperately unhappy, Alba lives on a houseboat on the Thames, where she enjoys a life of leisure and entertains an endless and unfulfilling succession of lovers. Though irresistible to men, her striking Mediterranean features and fiery temper distance her from her father and stepmother\'s aristocratic and highly traditional English family. When Alba discovers a portrait of her dead mother, Valentina -- a mysterious Italian beauty she\'d hardly known, whose story has...','http://books.google.com/books/content?id=uycf7ReHlYYC&printsec=frontcover&img=1&zoom=1&edge=curl&imgtk=AFLRE70wMgXdiLOJE-14fzyginFp5kh2vIEwPZiBoP4RozDxC3lvs6xmWgblt8fNgaBndaAVV1hn_IBJBbn1og94oJJpKnMxvYRse12rdgVHL-cgRRcYS4lUOR2krGolpmO8694idscR&source=gbs_api',0),(34,'74hNEAAAQBAJ','A Christmas Carol','Charles Dickens','\"What was merry Christmas to Scrooge? Out upon merry Christmas! What good had it ever done to him?\"Ebenezer Scrooge is a bad-tempered skinflint who hates Christmas and all it stands for, but a ghostly visitor foretells three apparitions who will thaw Scrooge\'s frozen heart. A Christmas Carol has gripped the public imagination since it was first published in 1843, and it is now as much a part of Christmas as mistletoe or plum pudding. This edition reprints the story alongside Dickens\'s four...','http://books.google.com/books/publisher/content?id=74hNEAAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&imgtk=AFLRE723sYUZdH3bENmTd8Jjru-4u5neZiSVrP3NPrgVhXHyd291gCFgtpvP_xp60-BXws5WWy2LA1kqELzsrn1KNGz7Y-LNOs3ZGTWgW7232urdq4kgBMbdf8KyXJnH3nyIlshfsUx-&source=gbs_api',0),(35,'bIMyAAAACAAJ','Ring','Kōji Suzuki','Stunning, cutting-edge thriller with a chilling supernatural twist from Japan\'s stylish new literary star. Asakawa is a hardworking journalist who has climbed his way up from local-news beat reporter to writer for his newspaper\'s weekly magazine. A chronic workaholic, he doesn\'t take much notice when his seventeen-year-old niece dies suddenly -- until a chance conversation reveals that another healthy teenager died at exactly the same time, in chillingly similar circumstances. Sensing a...','http://books.google.com/books/content?id=bIMyAAAACAAJ&printsec=frontcover&img=1&zoom=1&imgtk=AFLRE71TduNktuexSjwePehpzcFfES0NUwOdCP2T_lihYAt_b1ipz5cE8tdqlhEfW4A3TB11JFsRGYh_TxWajBcQ6XCiIvVkrO2OOwmPlCNbiH-BJeXpi5T7uXdTYhUwY-ukB2i4XxKz&source=gbs_api',3),(36,'MxIUDAAAQBAJ','Conservation Biology for All','Navjot S. Sodhi, Paul R. Ehrlich','Conservation Biology for All provides cutting-edge but basic conservation science to a global readership. A series of authoritative chapters have been written by the top names in conservation biology with the principal aim of disseminating cutting-edge conservation knowledge as widely as possible. Important topics such as balancing conversion and human needs, climate change, conservation planning, designing and analyzing conservation research, ecosystem services, endangered species...','http://books.google.com/books/publisher/content?id=MxIUDAAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&imgtk=AFLRE707INv_RsqKciI9o4CpHhdOomywVXROrxZcDIDcpfNHHgH6Snrd4A-WFiPpQg4Js5nLICHkCAlJM9LzQb9UVdh3fO7bjhCMXiUX312wdhNdFlrju4XHgimHxIG7QqxyLzEsJZ78&source=gbs_api',0),(37,'uLxCEQAAQBAJ','Medical Parasitology','Abhay R. Satoskar, Gary L. Simon, Peter J. Hotez, Moriya Tsuji','Infections caused by parasites are still a major global health problem. Although parasitic infections are responsible for a significant morbidity and mortality in the developing countries, they are also prevalent in the developed countries. Early diagnosis and treatment of a parasitic infection is not only critical for preventing morbidity and mort','http://books.google.com/books/publisher/content?id=uLxCEQAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&imgtk=AFLRE734dZ_kBrY84_Fc80AuxX47NYP2lwyj3lmN7yzB5KuBhdK1e4ah1daHDF7j15EmTNz_6nKPiO51qMLSCzz-qUiGuWDhh1VLr759fnmwQIZI5c4NcEPOXb79jxWXj-j_h-58sv5E&source=gbs_api',0),(38,'yRZYc-LPz1oC','Reinventing The Future','Thomas A. Bass','The scientists in this collection of interviews are explorers. They have changed the rules of the game - altered our perception of reality and the language used to describe it. \"There are two kinds of scientists, \" says Luc Montagnier, interviewed in this volume, \"the explorers who set out to discover new territories - either an island or an entire continent - and those who occupy these territories and build structures on them.\" This book is full of newly discovered continents. In eleven...','http://books.google.com/books/content?id=yRZYc-LPz1oC&printsec=frontcover&img=1&zoom=1&edge=curl&imgtk=AFLRE71REOYvCvjFlcCP6Y-8jCxsUjyNe42HD72jf28QLqShOdIxheIhTTrBjwHwzBTwPzOWreBc-RC-GiyqH2Gbg08xn8qUq5oWr2qOSc0UOkf2KSoP6cBxAIO0Lwk0_8P24Cg02srL&source=gbs_api',0),(39,'hn9WAAAAYAAJ','The Lion, the Witch and the Wardrobe','Clive Staples Lewis','\"The Lion, the Witch and the Wardrobe is a fantasy novel for children by C. S. Lewis, published by Geoffrey Bles in 1950. It is the first published and best known of seven novels in The Chronicles of Narnia (1950-1956). Among all the author\'s books it is also the most widely held in libraries.\"--Publisher\'s description.','http://books.google.com/books/content?id=hn9WAAAAYAAJ&printsec=frontcover&img=1&zoom=1&imgtk=AFLRE72ZvJIRUD7o88DdzgDp2yiUZlmVrFFXxHnCe6Nlpy5RFJEyvdaL2D6cIs-bLenZi6iqkC77xQelzFQ4kz89eaCm4PVzCB7dXmDoJU5O21K82puTyV91lQ3QB6YkKVNEwY5BISKo&source=gbs_api',0),(40,'gvB1DQAAQBAJ','Tales from the Shadowhunter Academy','Cassandra Clare, Sarah Rees Brennan, Maureen Johnson, Robin Wasserman','The New York Times and USA TODAY bestselling collection of short stories chronicling the adventures of Simon Lewis as he trains to become a Shadowhunter is now available in print for the first time with ten brand-new comic illustrations!Simon Lewis has been a human and a vampire, and now he is becoming a Shadowhunter. The events of City of Heavenly Fire left him stripped of his memories, and Simon isn’t sure who he is anymore. So when the Shadowhunter Academy reopens, Simon throws himself...','http://books.google.com/books/publisher/content?id=gvB1DQAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&imgtk=AFLRE73hBmjHdJghcyiYcevQn8ur-3KsqspYqzYM0FnRSX1-RlY2UvMsCWSE1Ell7RkCrsdd58r-LYL9U1uG21cufOBvT08LJW7fnpZueECgNXnsKU8h-1Mm_H-tetkDNneea6H_KbXV&source=gbs_api',0),(41,'xFIN97PzxxYC','Frankenstein','Mary Wollstonecraft Shelley','This revision of a widely adopted critical edition presents the 1831 text of Mary Shelley7;s English Romantic novel along with critical essays that introduce students to \"Frankenstein\" from contemporary psychoanalytic, Marxist, feminist, gender, and cultural studies perspectives. An additional essay demonstrates how various critical perspectives can be combined. In the second edition, 3 of the 6 essays are new. The text and essays are complemented by contextual documents, introductions (with...','http://books.google.com/books/content?id=xFIN97PzxxYC&printsec=frontcover&img=1&zoom=1&imgtk=AFLRE73rWcgyy4RqzhXr9zUV0RIuqpDIEgKQFCLblBoRXMlNmCzgR9rv2KEsuEkn4uu0TOsPSgX-X-0QksrgLu5APZUUy0Knnup3_fvaSAMaRZq08e6m88xTQpAHDrF-fEvT-3yQ66Re&source=gbs_api',0),(42,'30RbAAAAMAAJ','Special Delivery','Danielle Steel','In a novel that explores the fun and challenge, and occasional absurdity, of new beginnings, Danielle Steel tells the story of two people who find love where and when they least expect it. At fifty-nine, Jack Watson owns one of the most successful boutiques in Beverly Hills, has two adult children who are the light of his life, and his choice of Hollywood\'s most beautiful women. After a failed marriage in the distant past, and a brief, tragic affair years afterward, Jack has become the...','http://books.google.com/books/content?id=30RbAAAAMAAJ&printsec=frontcover&img=1&zoom=1&imgtk=AFLRE73JhV3Spf_sIODQp3Vh18xUz9opFy1qKoxuQWHNvp6DDDrsDFJ-2_1Q9CDSgeZGRdg0Ajgx1O25ODLt2PPZb0IbImEnS2lNCCebp6PDlrJAOA6oWYUKH0Jm-lr0-ThdYlGc18sh&source=gbs_api',4),(43,'9vVlAAAAMAAJ','Toxic Bachelors','Danielle Steel','They were best friends and the most daunting of bachelors. Charlie Harrington, a handsome philanthropist, has such high expectations for his perfect bride that no mortal need apply. Adam Weiss, a forty-something celebrity lawyer, prefers his women very young, very voluptuous, and very short-term. For Gray Hawk, a gifted artist with a knack for attracting troubled relationships, the idea of a family, particularly the family of the woman he is dating, is something he can\'t even imagine.','http://books.google.com/books/content?id=9vVlAAAAMAAJ&printsec=frontcover&img=1&zoom=1&imgtk=AFLRE71zKsVNOuXUGSu-66bBw8IqFY5fvUUFCfgB543imQ-JMv8Tj8bYYl4rmK4WSDotMrGqi1D0oq3RBTLkHptUqTnfMqXmcaXeLL91-YirV4m_x_WuhwlvpTk_3otZFAntDZ_hc-uy&source=gbs_api',5),(44,'5s9pBMAbzmgC','Hard Times','Charles Dickens','Hard Times is Dickens\'s shortest novel, and arguably his greatest triumph. A useful appendix of the author\'s working notes, together with an enlightening introduction and full explanatory notes, will ensure that this edition becomes the obvious choice for anyone studying the novel. Paul Schlike is Lecturer in English at the University of Aberdeen. -','http://books.google.com/books/content?id=5s9pBMAbzmgC&printsec=frontcover&img=1&zoom=1&edge=curl&imgtk=AFLRE72zFfzEuD56Y-_l-VM96qr548gL-EHoZqLE-7YuIXJ8AMYiXDLmpHAkQVjYmb_mW4mLFivOQPLQM7Z06-AZop6JJPatKmjxlPbpfxRPuOvNN2mZ6Ifh5U1Mwu575omrCAFspnm9&source=gbs_api',5),(45,'1YP-hfna5ewC','Thinner','Stephen King, Richard Bachman','Curse of the Old Gypsy Man… Billy Halleck, good husband, loving father, is both beneficiary and victim of the American Good Life: he has an expensive home, a nice family, and a rewarding career as a lawyer. But he is also fifty pounds overweight and, as his doctor keeps reminding him, heading into heart attack country. Then, in a moment of carelessness, Billy sideswipes an old gypsy woman as she is crossing the street—and her ancient father passes a bizarre and terrible judgment on him....','http://books.google.com/books/content?id=1YP-hfna5ewC&printsec=frontcover&img=1&zoom=1&imgtk=AFLRE72yxwe3t7mZJWNJA-65BEOZelv1ykMXZdJ3-bpA44fGG1QQq6DGZs4lSOzPKFZYSaf98vZLLfpAR2r7d1xUB8bRY6KNc5npihTLzxf6YilzaiiOTTaGt_XgFul8WSS4C0tegmLA&source=gbs_api',0),(46,'UrbaAAAAMAAJ','Science for All Americans','Floyd James Rutherford, Andrew Ahlgren','In order to compete in the modern world, any society today must rank education in science, mathematics, and technology as one of its highest priorities. It\'s a sad but true fact, however, that most Americans are not scientifically literate. International studies of educational performance reveal that U.S. students consistently rank near the bottom in science and mathematics. The latest study of the National Assessment of Educational Progress has found that despite some small gains recently,...','http://books.google.com/books/content?id=UrbaAAAAMAAJ&printsec=frontcover&img=1&zoom=1&imgtk=AFLRE732oxOEu27Rjbhedy4Y1KTr22lZFubC5OXMitmAQZJZCU8Gv7tBlvSuyzFK_Rb5KOde_To34vJ6M1rzFshzoNvi07vETz_-D4nbeY1Jai-Sv1VQxD0ZQJ-Myh3UsNO348xY6Vaq&source=gbs_api',0),(47,'gu78JKzMB2cC','David Balfour','Robert Louis Stevenson','For nearly a century, Scribner has exemplified the very best in publishing by pairing classic texts with the illustrative giants of the time, such as N. C. Wyeth and Maxfield Parrish. With the same commitment to the high standards established by the series\' founders, Atheneum Books for Young Readers is expanding the Scribner Illustrated Classics line over the next several years to include such modern-day classics as Jack London\'s The Call of the Wild and White Fang, J.M. Barrie\'s Peter Pan,...','http://books.google.com/books/content?id=gu78JKzMB2cC&printsec=frontcover&img=1&zoom=1&edge=curl&imgtk=AFLRE72j427ZbLniI0FsqDY1NnKZyfO4GMcBSjKMLYiCAIB4n178SBWMTDhc_MxIAKeJ6hhJWFeDCEYI9WZV_xVpemWigIWzwoB_9pVmPfezt_PSp0d7ULkatZG66Il5JDCqy56cGZNu&source=gbs_api',0),(48,'xYe5oTopUTAC','Industrial Chocolate Manufacture and Use','Steve T. Beckett','Since the third edition of this standard work in 1999, there has been a significant increase in the amount of chocolate manufactured worldwide. The fourth edition of Industrial Chocolate Manufacture and Use provides up-to-date coverage of all major aspects of chocolate manufacture and use, from the growing of cocoa beans to the packaging and marketing of the end product. Retaining the important and well-received key features of the previous edition, the fourth edition also contains completely...','http://books.google.com/books/content?id=xYe5oTopUTAC&printsec=frontcover&img=1&zoom=1&edge=curl&imgtk=AFLRE70onwiAwyzLON75FbTxzguMQqOar4LdpW6sWOJOgFMOKtdPZJcgIBxxGyp4tdbq8uqsiNoPBdnhwo_BsJbdsXvGsin_h5HhPewLeFnWzuypS3CwjgeeZkgPIlDjCa4sniWJMAeC&source=gbs_api',5),(49,'f36xnlfQyDwC','The Waste Lands','Stephen King','The third masterful novel in King\'s epic saga \"The Dark Tower.\" Roland, the Last Gunslinger, moves ever closer to the Dark Tower of his dreams and nightmares--as he crosses a desert of damnation in a macabre world that is a twisted mirror image of our own.','http://books.google.com/books/content?id=f36xnlfQyDwC&printsec=frontcover&img=1&zoom=1&imgtk=AFLRE71Zo1METm4ZikHkSbxo3IdEDooKTQwHDGEcycCXIsRjTWvjBPtoeM_VODmg4iV9dDHasaw0GexXHb5y3GrP_8osEW-KpsfLl3X22UhHttbU8g_a_foI18gl_27HcOFN0hz_fCkn&source=gbs_api',0),(50,'bqhaAAAAMAAJ','The Wind in the Willows','Kenneth Grahame','The Wind in the Willows is a classic of children\'s literature by Kenneth Grahame, first published in 1908. Alternately slow moving and fast paced, it focuses on four anthropomorphised animal characters in a pastoral version of England. The novel is notable for its mixture of mysticism, adventure, morality, and camaraderie and celebrated for its evocation of the nature of the Thames valley.','http://books.google.com/books/content?id=bqhaAAAAMAAJ&printsec=frontcover&img=1&zoom=1&edge=curl&imgtk=AFLRE70n7Nea1BdiHSs6GohjBIxnXVR4k-kP64T8y0H_Bztv2Xwhsu95NNFij4rEEvnHboFHHFC_-Smes8vXyCH7uCurRcK0fbkDBIBOOAlp2Bg3BKl3EmHazplbQjuvnHi54xsOZR-B&source=gbs_api',0),(51,'4dHXkNcpIXgC','Frankenstein','Mary Shelley','An ambitious young scientist who believes he\'s discovered the secret of life, Victor Frankenstein vows to create a perfect human. Much to his surprise, what he makes is not a thing of beauty but something ugly to behold. This monster, being hated by his own creator, becomes evil.','http://books.google.com/books/content?id=4dHXkNcpIXgC&printsec=frontcover&img=1&zoom=1&imgtk=AFLRE71Vg690-jwaerbxaMdKVD8CFkimlhGltPffm5XrTx-OP8g8xlqXtabwIWHBpSvaRQMJ9kguWamdlYXIJy9JsU06EfmrWI5ePRMI7vI0a8_zQrxAQtRp0BTdutB9NqTGMd6NeSgu&source=gbs_api',4),(52,'AzSPirLE9l4C','Lord Edgware Dies','Agatha Christie','John Moffatt stars as the great Belgian detective in this BBC Radio full-cast dramatization. \"Monsieur Poirot, somehow or other I\'ve just got to get rid of my husband!\" No sooner had she uttered the words than Lady Edgware\'s husband was dead, brutally stabbed in the neck. The evidence against her is overwhelming, the case cut and dried. But what was the truth behind it all? What enemies lurked in the background of the victim\'s life? Hercule Poirot is on the case, intrigued once more, ready to...','http://books.google.com/books/content?id=AzSPirLE9l4C&printsec=frontcover&img=1&zoom=1&imgtk=AFLRE73jKyg5mxXR59ycO69xfZi_aULa_ffEYZMtua7fhO1vkTTPPPtIaiQb8WiNvsVu7UoM3so5ZXPNRwn1J1Sowm5LCYbYYDm7s9uNi91_H8ddSQJSueizoK0MuL-gUVIobK7xwoFu&source=gbs_api',0),(53,'O5F9a-NotOAC','David Copperfield','Charles Dickens','\'I really think I have done it ingeniously and with a very complicated interweaving of truth and fiction.\' So wrote Dickens of David Copperfield (1850), the novel he called his \'favourite child\'. Through his hero Dickens draws openly on his own life, as David Copperfield recalls his experiences from childhood to the discovery of his vocation as a successful novelist. Rosa Dartle, Dora, Steerforth and Uriah Heep are among the characters who focus the hero\'s sexual and emotional drives, and Mr...','http://books.google.com/books/content?id=O5F9a-NotOAC&printsec=frontcover&img=1&zoom=1&imgtk=AFLRE730UrV7au3-FL8KTVcQxoMrYtbDOO43lc1h4wP5jCldGS7lRevUyBTYWvXJhprRfNXmVlPT3SHEY1IUaYcSJWL36MZHTxDGpROuJXRvMp59ARV1IVyOeCS4a2w4XTU67k19phTE&source=gbs_api',5),(54,'nPIrAQAAIAAJ','The Mystery of the Blue Train','Agatha Christie','A BBC full-cast radio drama starring Maurice Denham as the great Belgian detective. A millionaire strikes a deal on the seedier side of Paris and gives to his heartsick daughter, Ruth Kettering, the \"Heart of Fire,\" one of the world\'s legendary jewels. Legend has it that the possession of the jewel leads to death - but despite her father\'s protests, young Ruth decides to take it with her on the Blue Train to the French Riviera, where she has planned a reunion with her former lover. A few days...','http://books.google.com/books/content?id=nPIrAQAAIAAJ&printsec=frontcover&img=1&zoom=1&imgtk=AFLRE70lRa50x_uUhfa_BiJCV5svPfhHWo4OobfP41fsxn3fNEoQHMVFHHdJPozSVHO8wPorIqFwsHTQssT96b3QtJJf9avk_ti_lpnYnQmY6pjPoAggxwBWB1ThuIEgtLzszPAjjiQO&source=gbs_api',5),(55,'9_RvVRPMFeIC','Asian Horror Encyclopedia','Laurence C. Bush','The Asian Horror Encyclopedia is the first reference work of its kind in English. It covers Asian horror culture in literature, art, film and comics. From its roots in ancient Chinese folklore to the best-selling Japanese horror novelists of today, this book is a handy alphabetic reference, collecting scarce information from obscure sources.','http://books.google.com/books/content?id=9_RvVRPMFeIC&printsec=frontcover&img=1&zoom=1&edge=curl&imgtk=AFLRE73HqwclqWfofIKeZi2DL3cw4kNBeCzLkajflzMi26qfI_DVUe9_isJVeioChon0pXM5YY89ZHYKuN2pEOQiwu2lftu51zUlwyE9aXfj0HzQIGAsd0-vy6i28Fuony6K5Fu39z5a&source=gbs_api',0),(56,'cnorAQAAIAAJ','David Copperfield','Charles Dickens','In a book that is part fairy tale and part thinly veiled autobiography, Dickens transmutes his life experience into a brilliant series of comic and sentimental adventures in the spirit of the great eighteenth-century novelists he so much admired. Few readers can fail to be touched by David\'s fate, and fewer still to be delighted by his story. The cruel Murdstone, the feckless Micawber, the unctuous and sinister Uriah Heep, and David Copperfield himself, into whose portrait Dickens puts so...','http://books.google.com/books/content?id=cnorAQAAIAAJ&printsec=frontcover&img=1&zoom=1&imgtk=AFLRE72CYLoZsWxR1sMwn8PY40MTokFpFDjGvFU7_HqXwWPyfx87pol7Vv6cz1sOM12QNSuE1AQOg_NvC6ZyOHu6jD_aW-12__XBjILsx9fpEdYmj6wC380d3LUmfccwQdB8DSwxB0gN&source=gbs_api',5),(57,'-PVWACFDvmEC','Prince Charming','Julie Garwood','Bestselling author Julie Garwood\'s classic love story is filled with \"the humor, the sweetness, and the sensuality\" (Publishers Weekly) that have made her \"a trusted brand name in romantic fiction\" (People).Only her beloved grandmother, Lady Esther, knew how devastated Taylor Stapleton had been when her fiancé eloped with Taylor\'s cousin. Now dear Esther, one of London\'s richest and most formidable matriarchs, lies dying. But first she was going to help Taylor pull off the scam of the season....','http://books.google.com/books/content?id=-PVWACFDvmEC&printsec=frontcover&img=1&zoom=1&edge=curl&imgtk=AFLRE70q7yM34H4CI8cgcwXXs8pj6EwFB-Z6SwUICO66Uu0iostODRwoVE1GPJR6bX5CXgLc4eOCqWuVb3suXEiPlq7IeT4GK0361kV56Md3p9jqMpDmEH73Usy6vxFVRaF3JM9aaysS&source=gbs_api',4),(58,'2V1tHqi4hLEC','The Encyclopedia of Animals','Nepoznat','The Encyclopedia of Animals is a lavishly illustrated, authoritative, and comprehensive exploration of the rich and intriguing world of animals. Written by an international team of specialists, spectacularly adorned with a gallery of more than 2,000 color illustrations, and supplemented with distribution maps, detailed and beautifully rendered diagrams, and some of the world\'s finest wildlife photographs, this volume will become the standard by which all others are measured. Each page is...','http://books.google.com/books/content?id=2V1tHqi4hLEC&printsec=frontcover&img=1&zoom=1&edge=curl&imgtk=AFLRE70X6mgIRtvfcmcMgY-wFIc-TP-T95WcSLiMlxXNUZPvC4wnWMOkfYmx2N8BABrnVmbNueZMwfwfi-tPSeSsdCFeyTEbiH3-rE32jQ05EV3z1OoTHcFWl0GdZxamiFta80uk3Sep&source=gbs_api',0),(59,'103gCwAAQBAJ','Wuthering Heights','Emily Brontë','\"Catherine Earnshaw, semoga jiwamu mengembara sepanjang hidupku. Hantuilah diriku! Berubahlah dalam bentuk apa pun yang kau sukai, lalu rasukilah diriku, biarkan aku jadi gila karenanya!\"Heathcliff tergila-gila pada Catherine Earnshaw semenjak mereka baru saling mengenal. Hanya Catherine yang dapat membuat pria dingin itu menangis dan tertawa. Namun, Catherine ternyata lebih memilih Edgar Linton, bangsawan kaya yang menjadi saingan Heathcliff selama bertahun-tahun. Semuanya karena kelas...','http://books.google.com/books/publisher/content?id=103gCwAAQBAJ&printsec=frontcover&img=1&zoom=1&edge=curl&imgtk=AFLRE71XIzz3bDRR2FtV-yrJD__9ndWGzqqEsBenJC_57G3S_NeKXy5hcyUSJhaLUBOKQoGlfQA_5Bm-v9__4P-HtgJsB7zH42a7NTrElTGZ7PTPKagBj6csiL8u9VeuU-kLqwA6W6KC&source=gbs_api',0);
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
INSERT INTO `app_inlist` VALUES (1,5,'2025-10-23'),(4,7,'2025-10-22'),(10,6,'2025-10-22'),(13,11,'2025-10-22'),(16,5,'2025-10-23'),(16,21,'2025-10-26'),(16,41,'2025-10-27'),(17,21,'2025-10-26'),(17,26,'2025-10-26'),(17,38,'2025-10-27'),(17,41,'2025-10-27'),(18,21,'2025-10-26'),(18,32,'2025-10-27'),(19,16,'2025-10-22'),(19,26,'2025-10-26'),(19,32,'2025-10-27'),(19,35,'2025-10-27'),(19,41,'2025-10-27'),(20,17,'2025-10-22'),(20,38,'2025-10-27'),(23,32,'2025-10-27'),(24,5,'2025-10-23'),(25,5,'2025-10-23'),(28,5,'2025-10-23'),(28,41,'2025-10-27'),(29,5,'2025-10-23'),(30,5,'2025-10-23'),(30,21,'2025-10-26'),(30,26,'2025-10-26'),(30,35,'2025-10-27'),(30,38,'2025-10-27'),(30,42,'2025-10-27'),(33,5,'2025-10-26'),(33,35,'2025-10-27'),(34,5,'2025-10-26'),(34,41,'2025-10-27'),(35,5,'2025-10-26'),(35,32,'2025-10-27'),(35,35,'2025-10-27'),(36,5,'2025-10-26'),(37,5,'2025-10-26'),(38,5,'2025-10-26'),(39,5,'2025-10-26'),(40,5,'2025-10-26'),(40,26,'2025-10-26'),(41,5,'2025-10-26'),(41,41,'2025-10-27'),(42,21,'2025-10-26'),(42,35,'2025-10-27'),(42,41,'2025-10-27'),(43,21,'2025-10-26'),(43,35,'2025-10-27'),(43,38,'2025-10-27'),(44,21,'2025-10-26'),(44,26,'2025-10-26'),(44,32,'2025-10-27'),(44,38,'2025-10-27'),(45,21,'2025-10-26'),(46,21,'2025-10-26'),(47,26,'2025-10-26'),(47,38,'2025-10-27'),(48,26,'2025-10-26'),(48,35,'2025-10-27'),(49,26,'2025-10-26'),(50,26,'2025-10-26'),(52,34,'2025-10-27'),(52,35,'2025-10-27'),(53,32,'2025-10-27'),(54,37,'2025-10-27'),(54,38,'2025-10-27'),(55,35,'2025-10-27'),(56,35,'2025-10-27'),(56,41,'2025-10-27'),(57,38,'2025-10-27'),(58,38,'2025-10-27');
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
INSERT INTO `app_like` VALUES (5,10),(12,11),(13,18);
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
) ENGINE=InnoDB AUTO_INCREMENT=44 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `app_list`
--

LOCK TABLES `app_list` WRITE;
/*!40000 ALTER TABLE `app_list` DISABLE KEYS */;
INSERT INTO `app_list` VALUES (5,'Read',5,1),(6,'Reading',5,1),(7,'Want to read',5,1),(11,'Favourite books',5,0),(12,'Read',6,1),(13,'Reading',6,1),(14,'Want to read',6,1),(15,'Read',7,1),(16,'Reading',7,1),(17,'Want to read',7,1),(21,'Read',9,1),(22,'Reading',9,1),(23,'Want to read',9,1),(26,'Read',10,1),(27,'Reading',10,1),(28,'Want to read',10,1),(29,'Read',11,1),(30,'Reading',11,1),(31,'Want to read',11,1),(32,'Read',12,1),(33,'Reading',12,1),(34,'Want to read',12,1),(35,'Read',13,1),(36,'Reading',13,1),(37,'Want to read',13,1),(38,'Read',14,1),(39,'Reading',14,1),(40,'Want to read',14,1),(41,'Read',15,1),(42,'Reading',15,1),(43,'Want to read',15,1);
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
) ENGINE=InnoDB AUTO_INCREMENT=38 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `app_review`
--

LOCK TABLES `app_review` WRITE;
/*!40000 ALTER TABLE `app_review` DISABLE KEYS */;
INSERT INTO `app_review` VALUES (2,4,'2025-10-22',0,1,16,1,'ftfuguyf'),(3,3,'2025-10-22',0,1,17,1,'aaaaaaaa'),(4,4,'2025-10-22',0,0,18,1,'Super knjigaa'),(5,4,'2025-10-22',0,0,19,7,'Dobra knjiga!'),(6,4,'2025-10-22',0,0,20,7,'Kul!'),(10,4,'2025-10-23',1,0,1,5,'Ipak mislim da je dosta dobro'),(11,3,'2025-10-23',1,2,23,5,'brate brisi me'),(12,5,'2025-10-23',0,0,24,5,'ipak je masterpiece'),(15,3,'2025-10-23',0,0,25,5,'I thought it was alright.'),(16,4,'2025-10-23',0,0,28,5,'sad'),(17,1,'2025-10-23',0,2,30,5,'dffff'),(18,4,'2025-10-27',1,2,51,12,'Dobra knjiga, svidja mi se kraj.'),(19,4,'2025-10-27',0,1,16,12,'Bilo mi je malo dosadno, ali svidja mi se!'),(20,5,'2025-10-27',0,0,44,12,'Super knjiga!'),(21,5,'2025-10-27',0,0,20,12,'Ovo mi je bila omiljena knjiga kada sam bio mali...'),(22,4,'2025-10-27',0,0,18,12,'Dobra je'),(23,4,'2025-10-27',0,0,42,13,'Nije lose'),(24,5,'2025-10-27',0,0,19,13,'Jako emotivna i lepa knjiga..'),(25,5,'2025-10-27',0,0,48,13,'Nisam verovala da moze da bude ovoliko zanimljiva knjiga o cokoladi :)'),(26,5,'2025-10-27',0,0,43,13,''),(27,5,'2025-10-27',0,0,51,13,'Klasik, treba svako da je procita!'),(28,5,'2025-10-27',0,0,30,13,'Vredi procitati!'),(29,3,'2025-10-27',0,0,35,13,'Nije mi drzalo paznju'),(30,5,'2025-10-27',0,0,56,13,''),(31,4,'2025-10-27',0,0,57,14,'Lepa knjiga :)'),(32,3,'2025-10-27',0,0,17,14,'Bilo mi je malo dosadno'),(33,5,'2025-10-27',0,0,43,14,'Poucna knjiga!'),(34,5,'2025-10-27',0,0,44,14,'Jako interesantno i drzi paznju, svako treba da je procita!'),(35,5,'2025-10-27',0,0,20,14,'Uvek se vracam ovom serijalu :D'),(36,4,'2025-10-27',0,0,30,14,''),(37,5,'2025-10-27',0,0,54,14,'Misteriozno i napeto');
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
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `app_reviewreport`
--

LOCK TABLES `app_reviewreport` WRITE;
/*!40000 ALTER TABLE `app_reviewreport` DISABLE KEYS */;
INSERT INTO `app_reviewreport` VALUES (17,'Ova recenzija je neprikladna',2,10),(18,'Smatram da je ova recenzija nepotrebna',18,12),(19,'Nepotrebno',18,12),(20,'Nepotrebna recenzija',19,12),(21,'Ne svidja mi se',11,12),(22,'Neprikladno za ovaj sajt',11,13),(23,'Nepotrebno da stoji ovde',17,13),(24,'Nema smisla ova recenzija',3,14),(25,'Ova recenzija mi ne pomaze u dobijanju informacija o knjizi',17,14);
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
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `app_user`
--

LOCK TABLES `app_user` WRITE;
/*!40000 ALTER TABLE `app_user` DISABLE KEYS */;
INSERT INTO `app_user` VALUES (1,'pbkdf2_sha256$1000000$6BeGTsbpeCkFnHb7kva3W1$9ihKNDXHVpq2i69w68uZYGwTkh7otfSob1j+zvqcz28=','2025-10-26 16:05:13.952913',1,'admin','','','admin@yahoo.com',1,1,'2025-10-06 11:26:28.284838','admin',2,NULL,'Default',0),(5,'pbkdf2_sha256$1000000$VwSK2lScKet9p4BPsmRx2P$rP9ze+kp2f4AeTuPoXVxhurpbCVpTiYj9OzmUDfcWKY=','2025-10-27 11:58:09.023419',0,'stevan','','','steva@gmail.com',0,1,'2025-10-22 17:20:17.612152','Steki',2,'profile_icons/testimage_et7NZJS_3JFlokL.png','Default',16),(6,'pbkdf2_sha256$1000000$1UcI2DRjJLXYep1q1sURtI$yw4ks2Rs+qFo5abH281pbHud4Nfj6PmKnyGK6DOaK9g=','2025-10-23 08:30:16.150574',0,'admin1','','','admin@gmail.com',0,1,'2025-10-22 23:08:52.284773','admin',3,'','Default',0),(7,'pbkdf2_sha256$1000000$JJsMpG1qtBlwhNicnwtEvV$oycSEp/NaTqUYmM+JnFn6R6dMXp08Fqp4v+SpJ7au70=','2025-10-23 00:00:26.933835',0,'teodora122','','','teodora.lazarevic510@gmail.com',0,1,'2025-10-22 23:47:59.563418','tejableja',1,'','negotinka',0),(8,'pbkdf2_sha256$1000000$Aj0Razsu0kK5rlkjacOJRr$POgowExAFJNo+sv5GcgUg5e1wt5mgy3eLGOoRpJNsB8=','2025-10-26 22:13:24.220376',0,'admin2','','','',1,1,'2025-10-26 16:06:03.415561','',3,'profile_icons/noicon_odDeh2l.png','Default',0),(9,'pbkdf2_sha256$1000000$U5V0NfAbTmQUL93vzZ1OPn$Kbcl6NAI15Jtkw9r9hX42/aEEjOKy9bqTSvIv6eovZQ=','2025-10-26 17:59:07.835496',0,'teodorica','','','teodora.lazarevic@gmail.com',0,1,'2025-10-26 17:14:29.486110','teja',2,'','negotinka',9),(10,'pbkdf2_sha256$1000000$dLG2n4Hr1Odss6CUNabBex$f3thbgirjth7cHI8BdRmEqio/ScbjctHgAiS2QwCM8E=','2025-10-26 23:26:44.454037',0,'teodoraa','','','teodora@gmail.com',0,1,'2025-10-26 21:58:51.090328','teodora',1,'','negotinka',9),(11,'pbkdf2_sha256$1000000$oxi5LYdy50D46D4ygI4DRW$2LtTXIrzOzoGipyxX3UZbLKOowN3joHgyiAbQEq7xek=','2025-10-26 22:00:05.610523',0,'korisnik','','','korisnik@gmail.com',0,1,'2025-10-26 22:00:04.580612','kor',1,'','vesna',0),(12,'pbkdf2_sha256$1000000$1wr4OG8Ks8w78NqEozLgOZ$b9RGOS2HgOQ6gLJGdafnl6uzWUe58QkqKDnDwjjJE+0=','2025-10-27 10:20:29.605841',0,'marko12','','','marko12@gmail.com',0,1,'2025-10-27 10:20:28.879235','mare',1,'','fudbal',6),(13,'pbkdf2_sha256$1000000$Iu1fLPNaruSRtrlEF6bl7T$WUGL9zAs9OeaG5RO+VU8EyaDBwe9LUI8pdkVXu/Q6eQ=','2025-10-27 10:37:57.220930',0,'jovana','','','jovana@gmail.com',0,1,'2025-10-27 10:37:55.098895','jova',1,'','terasa',10),(14,'pbkdf2_sha256$1000000$lmrtQRK6Aus9gKKo2d3jlN$U/ICI2O7GcK1GaBDaY652C6CAdYvlUWVZxcqJubdXls=','2025-10-27 10:46:30.765579',0,'marija','','','marija@gmail.com',0,1,'2025-10-27 10:46:28.805658','mara',1,'','sendvic',9),(15,'pbkdf2_sha256$1000000$O7BWv7UmwUE7BGQyk5mtFn$U+ocE0kav5w9P/bHfZXN2ha45+W2yL691Mb/o9HTfFc=','2025-10-27 11:59:27.907797',0,'hocuvip','','','hocuvip@gmail.com',0,1,'2025-10-27 11:37:00.098112','vip!!',1,'','Default',8);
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
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `app_viprequest`
--

LOCK TABLES `app_viprequest` WRITE;
/*!40000 ALTER TABLE `app_viprequest` DISABLE KEYS */;
INSERT INTO `app_viprequest` VALUES (4,'Mislim da sam dovoljno knjiga procitala da mogu da postanem VIP korisnik :)',10),(5,'Mislim da sam dovoljno knjiga procitala da postanem VIP korisnik, to bi me motivisalo da nastavim :)',13);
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
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_admin_log`
--

LOCK TABLES `django_admin_log` WRITE;
/*!40000 ALTER TABLE `django_admin_log` DISABLE KEYS */;
INSERT INTO `django_admin_log` VALUES (1,'2025-10-14 13:31:20.006324','1','admin',2,'[{\"changed\": {\"fields\": [\"Type\", \"Nickname\"]}}]',8,1),(2,'2025-10-14 13:32:01.794055','1','admin',2,'[{\"changed\": {\"fields\": [\"Email address\"]}}]',8,1),(3,'2025-10-14 14:37:42.100634','2','stevan',2,'[{\"changed\": {\"fields\": [\"Icon\"]}}]',8,1),(4,'2025-10-14 14:43:36.797776','2','stevan',2,'[{\"changed\": {\"fields\": [\"Icon\"]}}]',8,1),(5,'2025-10-14 14:50:23.910576','2','stevan',2,'[{\"changed\": {\"fields\": [\"Nickname\"]}}]',8,1),(6,'2025-10-15 17:57:26.623812','3','brisime',3,'',8,1),(7,'2025-10-21 19:42:06.243906','2','stevan',3,'',8,1),(8,'2025-10-22 14:00:51.339620','4','stevan',2,'[{\"changed\": {\"fields\": [\"Type\", \"Icon\"]}}]',8,1),(9,'2025-10-22 17:03:47.638805','4','stevan',3,'',8,1),(10,'2025-10-22 17:30:43.896128','5','stevan',2,'[{\"changed\": {\"fields\": [\"Type\", \"Icon\"]}}]',8,1),(11,'2025-10-26 16:06:03.869074','8','admin2',1,'[{\"added\": {}}]',8,1),(12,'2025-10-26 16:06:55.782238','8','admin2',2,'[{\"changed\": {\"fields\": [\"Icon\", \"Staff status\"]}}]',8,1),(13,'2025-10-26 16:07:24.363811','8','admin2',2,'[{\"changed\": {\"fields\": [\"Type\"]}}]',8,1);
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
) ENGINE=InnoDB AUTO_INCREMENT=36 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `django_migrations`
--

LOCK TABLES `django_migrations` WRITE;
/*!40000 ALTER TABLE `django_migrations` DISABLE KEYS */;
INSERT INTO `django_migrations` VALUES (1,'contenttypes','0001_initial','2025-10-06 11:22:28.481726'),(2,'contenttypes','0002_remove_content_type_name','2025-10-06 11:22:28.673423'),(3,'auth','0001_initial','2025-10-06 11:22:29.216887'),(4,'auth','0002_alter_permission_name_max_length','2025-10-06 11:22:29.333766'),(5,'auth','0003_alter_user_email_max_length','2025-10-06 11:22:29.342357'),(6,'auth','0004_alter_user_username_opts','2025-10-06 11:22:29.351316'),(7,'auth','0005_alter_user_last_login_null','2025-10-06 11:22:29.359146'),(8,'auth','0006_require_contenttypes_0002','2025-10-06 11:22:29.369608'),(9,'auth','0007_alter_validators_add_error_messages','2025-10-06 11:22:29.397914'),(10,'auth','0008_alter_user_username_max_length','2025-10-06 11:22:29.423568'),(11,'auth','0009_alter_user_last_name_max_length','2025-10-06 11:22:29.443289'),(12,'auth','0010_alter_group_name_max_length','2025-10-06 11:22:29.477295'),(13,'auth','0011_update_proxy_permissions','2025-10-06 11:22:29.487335'),(14,'auth','0012_alter_user_first_name_max_length','2025-10-06 11:22:29.499294'),(15,'app','0001_initial','2025-10-06 11:22:31.763895'),(16,'admin','0001_initial','2025-10-06 11:22:32.045556'),(17,'admin','0002_logentry_remove_auto_add','2025-10-06 11:22:32.056694'),(18,'admin','0003_logentry_add_action_flag_choices','2025-10-06 11:22:32.071064'),(19,'sessions','0001_initial','2025-10-06 11:22:32.141110'),(20,'app','0002_user_icon','2025-10-14 14:29:51.822286'),(21,'app','0003_alter_book_image_alter_user_icon','2025-10-14 14:43:07.798199'),(22,'app','0004_list_default_list','2025-10-21 18:27:46.795854'),(23,'app','0005_inlist_date_added','2025-10-21 21:48:31.449882'),(24,'app','0006_alter_book_site_id','2025-10-21 23:17:30.250883'),(25,'app','0007_alter_book_image','2025-10-22 00:51:19.854883'),(26,'app','0008_alter_book_image','2025-10-22 00:53:36.972899'),(28,'app','0009_book_categories_book_num_of_pages_book_year','2025-10-22 19:16:49.839396'),(29,'app','0010_remove_book_categories_remove_book_num_of_pages_and_more','2025-10-22 19:16:50.104989'),(30,'app','0011_reviewreport_user','2025-10-22 20:37:19.514579'),(31,'app','0012_user_private_information_alter_user_type','2025-10-22 23:04:40.057803'),(32,'app','0013_alter_user_private_information','2025-10-22 23:05:22.217784'),(33,'app','0014_user_read_books','2025-10-23 08:42:44.673750'),(34,'app','0015_remove_user_level','2025-10-23 08:59:34.335131'),(35,'app','0016_delete_bookgenre_delete_genre','2025-10-23 19:48:28.560134');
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
INSERT INTO `django_session` VALUES ('839twl86sn3521vm1m1acrwsi1vnno9z','.eJxVjMsOwiAQRf-FtSEM0NK6dO83kJmBkaqBpI-V8d-1SRe6veec-1IRt7XEbclznJI6q16dfjdCfuS6g3THemuaW13nifSu6IMu-tpSfl4O9--g4FK-dehJ2Jls2LvOknQDmNGio2CTyxSAxQ5ZDBChsE0o0IF4GsFLEmD1_gD1tDjY:1vBhxT:VvDISeuisbPA9ys0wLxpnwu2VkOeh5_SXhURhb6zNXo','2025-11-05 23:09:31.897933'),('agbsjj4wnak4mxvgtjmje3ok6mu9f7bn','.eJxVjMsOwiAQRf-FtSFAh0dduvcbCDCDVA0kpV0Z_11JutDlvefkvJgP-1b83mn1C7Izk8BOv2cM6UF1ELyHems8tbqtS-RD4Qft_NqQnpfD_QuU0MvoyllmTaimnDQSxDRhROuIRHYzSANBOxJklfkOY6TSYEWeyIITWRr2_gAQGzeB:1vDKkA:lOaS_HrMEFnaj78jr58qLpZXq-AACAf1ZPh_XXkqHoA','2025-11-10 10:46:30.773149'),('mnryje84d70debxx10j5jv2wrdgiusni','.eJxVjEsOwjAMBe-SNYqSOIoJS_acobLrmBZQIvWzqrg7VOoCtm9m3mY6WpehW-cydaOYi_Hm9Lsx9c9SdyAPqvdm-1aXaWS7K_ags701Ka_r4f4dDDQP3xoU0Ofg8lk5SE4aGCChYoqAMWWSoJxLiAQBEFidi70gF48eSLN5fwDCjDdO:1vC0iA:g47gOgCLIN0bUXQQ8aPS7PtpsoLfKfzZoLVM1ir6eDY','2025-11-06 19:10:58.216078'),('r3z4nprbwgdmjk0u0is7721dy7h76yws','.eJxVjEEOwiAQRe_C2hCEMqBL956BzDCDVA1NSrsy3l2bdKHb_977L5VwXWpau8xpZHVWXh1-N8L8kLYBvmO7TTpPbZlH0puid9r1dWJ5Xnb376Bir9-aouPA1ngBjpEHQlOYijcCyGApn8AYtoUCOAJEweyzAySOEIajU-8PDhM45w:1vBcku:KLv7-UoQ5QMfEuThpqwRuRMVGHW5vpug67SzBLVEBr8','2025-11-05 17:36:12.532264'),('s1bh18t42zil01h2palc5fht7tawvhiy','.eJxVjEEOwiAQRe_C2pCWDgy4dO8ZyMBMpWpoUtqV8e7apAvd_vfef6lI21ri1mSJE6uzsur0uyXKD6k74DvV26zzXNdlSnpX9EGbvs4sz8vh_h0UauVbpwHIYGK2hNkFMxroevSeEQxmBEEY0FBy3mVJnWMerQTog4AE76x6fwDcYzeV:1vBtAs:LZaMcp1QG7XiqCy5quTAUwr39p4iTK9A6lBnm0KYvj0','2025-11-06 11:08:06.135353');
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

-- Dump completed on 2025-10-27 13:01:32
