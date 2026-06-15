CREATE DATABASE  IF NOT EXISTS `pensionmanager`;
USE `pensionmanager`;

--
-- Table structure for table `student`
--

DROP TABLE IF EXISTS `members`;

CREATE TABLE `members` (
                           `id` int NOT NULL AUTO_INCREMENT,
                           `first_name`varchar(45) DEFAULT NULL,
                           `last_name` varchar(45) DEFAULT NULL,
                           `pps_number` varchar(9) DEFAULT NULL,
                           PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=utf8mb4;
