/*
SQLyog Community v13.0.1 (64 bit)
MySQL - 8.0.22 : Database - recomendation
*********************************************************************
*/

/*!40101 SET NAMES utf8 */;

/*!40101 SET SQL_MODE=''*/;

/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
CREATE DATABASE /*!32312 IF NOT EXISTS*/`recomendation` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `recomendation`;

/*Table structure for table `auth_group` */

DROP TABLE IF EXISTS `auth_group`;

CREATE TABLE `auth_group` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `auth_group` */

/*Table structure for table `auth_group_permissions` */

DROP TABLE IF EXISTS `auth_group_permissions`;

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

/*Data for the table `auth_group_permissions` */

/*Table structure for table `auth_permission` */

DROP TABLE IF EXISTS `auth_permission`;

CREATE TABLE `auth_permission` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `content_type_id` int NOT NULL,
  `codename` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`),
  CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=69 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `auth_permission` */

insert  into `auth_permission`(`id`,`name`,`content_type_id`,`codename`) values 
(1,'Can add log entry',1,'add_logentry'),
(2,'Can change log entry',1,'change_logentry'),
(3,'Can delete log entry',1,'delete_logentry'),
(4,'Can view log entry',1,'view_logentry'),
(5,'Can add permission',2,'add_permission'),
(6,'Can change permission',2,'change_permission'),
(7,'Can delete permission',2,'delete_permission'),
(8,'Can view permission',2,'view_permission'),
(9,'Can add group',3,'add_group'),
(10,'Can change group',3,'change_group'),
(11,'Can delete group',3,'delete_group'),
(12,'Can view group',3,'view_group'),
(13,'Can add user',4,'add_user'),
(14,'Can change user',4,'change_user'),
(15,'Can delete user',4,'delete_user'),
(16,'Can view user',4,'view_user'),
(17,'Can add content type',5,'add_contenttype'),
(18,'Can change content type',5,'change_contenttype'),
(19,'Can delete content type',5,'delete_contenttype'),
(20,'Can view content type',5,'view_contenttype'),
(21,'Can add session',6,'add_session'),
(22,'Can change session',6,'change_session'),
(23,'Can delete session',6,'delete_session'),
(24,'Can view session',6,'view_session'),
(25,'Can add budget',7,'add_budget'),
(26,'Can change budget',7,'change_budget'),
(27,'Can delete budget',7,'delete_budget'),
(28,'Can view budget',7,'view_budget'),
(29,'Can add category',8,'add_category'),
(30,'Can change category',8,'change_category'),
(31,'Can delete category',8,'delete_category'),
(32,'Can view category',8,'view_category'),
(33,'Can add expert',9,'add_expert'),
(34,'Can change expert',9,'change_expert'),
(35,'Can delete expert',9,'delete_expert'),
(36,'Can view expert',9,'view_expert'),
(37,'Can add login',10,'add_login'),
(38,'Can change login',10,'change_login'),
(39,'Can delete login',10,'delete_login'),
(40,'Can view login',10,'view_login'),
(41,'Can add place',11,'add_place'),
(42,'Can change place',11,'change_place'),
(43,'Can delete place',11,'delete_place'),
(44,'Can view place',11,'view_place'),
(45,'Can add user',12,'add_user'),
(46,'Can change user',12,'change_user'),
(47,'Can delete user',12,'delete_user'),
(48,'Can view user',12,'view_user'),
(49,'Can add trip',13,'add_trip'),
(50,'Can change trip',13,'change_trip'),
(51,'Can delete trip',13,'delete_trip'),
(52,'Can view trip',13,'view_trip'),
(53,'Can add travel_agency',14,'add_travel_agency'),
(54,'Can change travel_agency',14,'change_travel_agency'),
(55,'Can delete travel_agency',14,'delete_travel_agency'),
(56,'Can view travel_agency',14,'view_travel_agency'),
(57,'Can add rating',15,'add_rating'),
(58,'Can change rating',15,'change_rating'),
(59,'Can delete rating',15,'delete_rating'),
(60,'Can view rating',15,'view_rating'),
(61,'Can add complaint',16,'add_complaint'),
(62,'Can change complaint',16,'change_complaint'),
(63,'Can delete complaint',16,'delete_complaint'),
(64,'Can view complaint',16,'view_complaint'),
(65,'Can add booking',17,'add_booking'),
(66,'Can change booking',17,'change_booking'),
(67,'Can delete booking',17,'delete_booking'),
(68,'Can view booking',17,'view_booking');

/*Table structure for table `auth_user` */

DROP TABLE IF EXISTS `auth_user`;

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

/*Data for the table `auth_user` */

insert  into `auth_user`(`id`,`password`,`last_login`,`is_superuser`,`username`,`first_name`,`last_name`,`email`,`is_staff`,`is_active`,`date_joined`) values 
(1,'pbkdf2_sha256$320000$EbHk7t3AUYcBlbymgJzxbw$tbp/dSJnx0m/qXtPSFrfD9kXjOEAsTb9rPQO1WDDLmc=','2023-05-12 22:43:04.639302',1,'admin','','','admin@gmail.com',1,1,'2023-05-07 08:23:50.814408');

/*Table structure for table `auth_user_groups` */

DROP TABLE IF EXISTS `auth_user_groups`;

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

/*Data for the table `auth_user_groups` */

/*Table structure for table `auth_user_user_permissions` */

DROP TABLE IF EXISTS `auth_user_user_permissions`;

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

/*Data for the table `auth_user_user_permissions` */

/*Table structure for table `django_admin_log` */

DROP TABLE IF EXISTS `django_admin_log`;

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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `django_admin_log` */

/*Table structure for table `django_content_type` */

DROP TABLE IF EXISTS `django_content_type`;

CREATE TABLE `django_content_type` (
  `id` int NOT NULL AUTO_INCREMENT,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `django_content_type` */

insert  into `django_content_type`(`id`,`app_label`,`model`) values 
(1,'admin','logentry'),
(3,'auth','group'),
(2,'auth','permission'),
(4,'auth','user'),
(5,'contenttypes','contenttype'),
(17,'Recomendation','booking'),
(7,'Recomendation','budget'),
(8,'Recomendation','category'),
(16,'Recomendation','complaint'),
(9,'Recomendation','expert'),
(10,'Recomendation','login'),
(11,'Recomendation','place'),
(15,'Recomendation','rating'),
(14,'Recomendation','travel_agency'),
(13,'Recomendation','trip'),
(12,'Recomendation','user'),
(6,'sessions','session');

/*Table structure for table `django_migrations` */

DROP TABLE IF EXISTS `django_migrations`;

CREATE TABLE `django_migrations` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `django_migrations` */

insert  into `django_migrations`(`id`,`app`,`name`,`applied`) values 
(1,'Recomendation','0001_initial','2023-04-29 06:23:57.885360'),
(2,'contenttypes','0001_initial','2023-04-29 06:23:57.961119'),
(3,'auth','0001_initial','2023-04-29 06:23:58.774518'),
(4,'admin','0001_initial','2023-04-29 06:23:58.973545'),
(5,'admin','0002_logentry_remove_auto_add','2023-04-29 06:23:58.995375'),
(6,'admin','0003_logentry_add_action_flag_choices','2023-04-29 06:23:59.013670'),
(7,'contenttypes','0002_remove_content_type_name','2023-04-29 06:23:59.143685'),
(8,'auth','0002_alter_permission_name_max_length','2023-04-29 06:23:59.242875'),
(9,'auth','0003_alter_user_email_max_length','2023-04-29 06:23:59.289411'),
(10,'auth','0004_alter_user_username_opts','2023-04-29 06:23:59.311719'),
(11,'auth','0005_alter_user_last_login_null','2023-04-29 06:23:59.387076'),
(12,'auth','0006_require_contenttypes_0002','2023-04-29 06:23:59.393584'),
(13,'auth','0007_alter_validators_add_error_messages','2023-04-29 06:23:59.416053'),
(14,'auth','0008_alter_user_username_max_length','2023-04-29 06:23:59.514172'),
(15,'auth','0009_alter_user_last_name_max_length','2023-04-29 06:23:59.613561'),
(16,'auth','0010_alter_group_name_max_length','2023-04-29 06:23:59.646647'),
(17,'auth','0011_update_proxy_permissions','2023-04-29 06:23:59.678791'),
(18,'auth','0012_alter_user_first_name_max_length','2023-04-29 06:23:59.761040'),
(19,'sessions','0001_initial','2023-04-29 06:23:59.819406'),
(20,'Recomendation','0002_auto_20230507_0922','2023-05-07 03:52:29.287905');

/*Table structure for table `django_session` */

DROP TABLE IF EXISTS `django_session`;

CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL,
  PRIMARY KEY (`session_key`),
  KEY `django_session_expire_date_a5c62663` (`expire_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `django_session` */

insert  into `django_session`(`session_key`,`session_data`,`expire_date`) values 
('3qwauta0bio300j71zu29gihck8xzvxq','.eJxVjEEOwiAQRe_C2hBIGRCX7j0DmRkGqRqalHZlvLtt0oVu_3vvv1XCdalp7TKnMauLsur0uxHyU9oO8gPbfdI8tWUeSe-KPmjXtynL63q4fwcVe91qEiwGcDgHz-BiccF5GcACkwkRDWVyTsgUBCQf2GVfmD1A3Nxivfp8AfRXOGs:1pxbTc:tpcQsdRjwTesChS22ta5fwXqw0o3DnBCV77wbqp2cdY','2023-05-26 22:43:04.791760'),
('o1ye0kc6fzm4vscukz78ev0tmq2lymi1','.eJxVjDsOwjAQBe_iGln-7NoxJT1nsHbthQSiRMqnQtwdLKVJOzPvfdQ4VHV13UVl2rc-76ssuSFl1YkxlbdMTdQXTc9Zl3naloF1S_RhV32fq4y3oz0d9LT2_7VnJGQI6FPBGqUzKToogMQMYMEG8uhC5yAFH10xJgGLPJzxBY0l9f0BUp847Q:1pvv9k:SKA3rUmfOjcd0QQ6jNclEojKQmtTxSCX0DXpX-U29fA','2023-05-22 07:19:36.472640'),
('v47h3qpjw7iib16wf75ave5bgdab124f','.eJxVjMsOwiAQRf-FtSE8ZqC4dN9vIDOAUjU0Ke3K-O_apAvd3nPOfYlI21rj1ssSpyzOQovT78aUHqXtIN-p3WaZ5rYuE8tdkQftcpxzeV4O9--gUq_f2jISMji0IWH2ZVDBG0iAxAygQTuyaNxgIDjrTVIqAJdyNcomVJrE-wO6djag:1pvwyR:TJzIqi8qaNIcDLnRWUfIuSHLDefs89XhjZRSP4HWEvI','2023-05-22 09:16:03.937542'),
('xx3fmurchvwswo6i04hq6soh1m4rb0hu','eyJsaWQiOjUsImNvbXBpZCI6MX0:1pser9:hvwxzVdzm3kTpryfDeaAPvZIpGVNZbt8Ue0XyP7uYwU','2023-05-13 07:18:55.481857');

/*Table structure for table `recomendation_booking` */

DROP TABLE IF EXISTS `recomendation_booking`;

CREATE TABLE `recomendation_booking` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `no_of_seats` int NOT NULL,
  `place_id_id` bigint NOT NULL,
  `user_id_id` bigint NOT NULL,
  `date` date NOT NULL,
  `status` varchar(900) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `Recomendation_bookin_place_id_id_7ffcaa0f_fk_Recomenda` (`place_id_id`),
  KEY `Recomendation_bookin_user_id_id_806c9813_fk_Recomenda` (`user_id_id`),
  CONSTRAINT `Recomendation_bookin_place_id_id_7ffcaa0f_fk_Recomenda` FOREIGN KEY (`place_id_id`) REFERENCES `recomendation_place` (`id`),
  CONSTRAINT `Recomendation_bookin_user_id_id_806c9813_fk_Recomenda` FOREIGN KEY (`user_id_id`) REFERENCES `recomendation_user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `recomendation_booking` */

insert  into `recomendation_booking`(`id`,`no_of_seats`,`place_id_id`,`user_id_id`,`date`,`status`) values 
(1,5,1,9,'2023-05-07','accepted'),
(2,4,1,1,'2023-05-07','accepted'),
(3,4,3,1,'2023-05-07','accepted'),
(4,6,1,1,'2023-05-08','accepted'),
(5,4,5,1,'2023-05-08','accepted'),
(6,6,6,10,'2023-05-08','accepted'),
(7,7,7,10,'2023-05-08','accepted'),
(8,7,9,10,'2023-05-08','accepted'),
(9,7,5,1,'2023-05-08','accepted'),
(10,6,6,1,'2023-05-08','accepted'),
(11,7,9,1,'2023-05-08','accepted'),
(12,7,10,1,'2023-05-08','accepted'),
(13,5,9,15,'2023-05-08','accepted');

/*Table structure for table `recomendation_budget` */

DROP TABLE IF EXISTS `recomendation_budget`;

CREATE TABLE `recomendation_budget` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `duration` varchar(50) NOT NULL,
  `amount` varchar(50) NOT NULL,
  `place_id_id` bigint NOT NULL,
  `ta_id_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `Recomendation_budget_place_id_id_b6bd8f76_fk_Recomenda` (`place_id_id`),
  KEY `Recomendation_budget_ta_id_id_ce8345eb_fk_Recomenda` (`ta_id_id`),
  CONSTRAINT `Recomendation_budget_place_id_id_b6bd8f76_fk_Recomenda` FOREIGN KEY (`place_id_id`) REFERENCES `recomendation_place` (`id`),
  CONSTRAINT `Recomendation_budget_ta_id_id_ce8345eb_fk_Recomenda` FOREIGN KEY (`ta_id_id`) REFERENCES `recomendation_travel_agency` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `recomendation_budget` */

insert  into `recomendation_budget`(`id`,`duration`,`amount`,`place_id_id`,`ta_id_id`) values 
(2,'6 days','6000',1,1),
(3,'7 days','12000',6,3),
(4,'1','2000',4,3),
(5,'4 days','5000',5,3),
(6,'4 days','53000',1,3),
(7,'14 days','15000',3,3),
(8,'1 day','600',9,3),
(9,'4 days','5600',7,5),
(10,'3 days','6000',10,5);

/*Table structure for table `recomendation_category` */

DROP TABLE IF EXISTS `recomendation_category`;

CREATE TABLE `recomendation_category` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `cat_name` varchar(50) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `recomendation_category` */

insert  into `recomendation_category`(`id`,`cat_name`) values 
(2,'Hill Areas'),
(3,'Waterfalls'),
(4,'Beach'),
(5,'Towns And Cities'),
(6,'Winter sport areas'),
(7,'Areas known for culture and heritage'),
(8,'Natural areas'),
(9,'Amusement Parks'),
(10,'Boating'),
(11,'Festivals');

/*Table structure for table `recomendation_complaint` */

DROP TABLE IF EXISTS `recomendation_complaint`;

CREATE TABLE `recomendation_complaint` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `date` varchar(50) NOT NULL,
  `complaint` varchar(50) NOT NULL,
  `reply` varchar(50) NOT NULL,
  `ta_id_id` bigint NOT NULL,
  `user_id_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `Recomendation_compla_ta_id_id_16d84257_fk_Recomenda` (`ta_id_id`),
  KEY `Recomendation_compla_user_id_id_cc1bef6c_fk_Recomenda` (`user_id_id`),
  CONSTRAINT `Recomendation_compla_ta_id_id_16d84257_fk_Recomenda` FOREIGN KEY (`ta_id_id`) REFERENCES `recomendation_travel_agency` (`id`),
  CONSTRAINT `Recomendation_compla_user_id_id_cc1bef6c_fk_Recomenda` FOREIGN KEY (`user_id_id`) REFERENCES `recomendation_user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `recomendation_complaint` */

insert  into `recomendation_complaint`(`id`,`date`,`complaint`,`reply`,`ta_id_id`,`user_id_id`) values 
(1,'2023-05-06 23:55:30.995905','they are irresponsible ','pending',1,9),
(2,'2023-05-06 23:55:51.495513','its not a comfort zone....','we are sorry ',1,9),
(3,'2023-05-08 10:22:26.746309','ffffg','we will solve your problems',1,1),
(4,'2023-05-15 17:28:08.054881','not properly working','pending',1,5);

/*Table structure for table `recomendation_expert` */

DROP TABLE IF EXISTS `recomendation_expert`;

CREATE TABLE `recomendation_expert` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `place_name` varchar(50) NOT NULL,
  `post` varchar(50) NOT NULL,
  `pin` int NOT NULL,
  `phone` bigint NOT NULL,
  `dob` varchar(50) NOT NULL,
  `login_id_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `Recomendation_expert_login_id_id_c36e2dc0_fk_Recomenda` (`login_id_id`),
  CONSTRAINT `Recomendation_expert_login_id_id_c36e2dc0_fk_Recomenda` FOREIGN KEY (`login_id_id`) REFERENCES `recomendation_login` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `recomendation_expert` */

insert  into `recomendation_expert`(`id`,`first_name`,`last_name`,`place_name`,`post`,`pin`,`phone`,`dob`,`login_id_id`) values 
(1,'Vaishnavi','Vyas','Kuttippuram','Kuttippuram',657345,9876543435,'5/6/1998',5),
(2,'Hisana','Badr','Ramanattukara','Ramanattukara',678765,9876453423,'12/3/1998',9);

/*Table structure for table `recomendation_login` */

DROP TABLE IF EXISTS `recomendation_login`;

CREATE TABLE `recomendation_login` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,
  `password` varchar(50) NOT NULL,
  `type` varchar(50) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=34 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `recomendation_login` */

insert  into `recomendation_login`(`id`,`username`,`password`,`type`) values 
(1,'afra','afra','user'),
(3,'akbar','akbar','travel_agency'),
(4,'anju','anju','expert'),
(5,'Vaishnavi','Vaishnavi','expert'),
(6,'Nuzrath','Nuzrath','user'),
(7,'alhind','alhind','travel_agency'),
(8,'admin','admin','admin'),
(9,'Hisana','Hisana','expert'),
(11,'aaa','kk','user'),
(12,'Anju','Anju','user'),
(13,'ammu','ammu','user'),
(14,'athira','athira','user'),
(16,'a','a','user'),
(17,'a','a','user'),
(18,'a','a','user'),
(19,'athi','123','user'),
(20,'','','expert'),
(21,'vaishu','vaishu','user'),
(22,'Shubayathra','shub','pending'),
(23,'Shubayathra','shub','pending'),
(24,'Shubayathra','shub','pending'),
(25,'Shubayathra','shub','travel_agency'),
(26,'rayan','rayan','travel_agency'),
(27,'rawabi','rawabi','travel_agency'),
(28,'shub','shub','travel_agency'),
(29,'Nihu','Nihu','user'),
(30,'Nihu','Nihu','user'),
(31,'n','n','user'),
(32,'m','m','user'),
(33,'p','p','user');

/*Table structure for table `recomendation_place` */

DROP TABLE IF EXISTS `recomendation_place`;

CREATE TABLE `recomendation_place` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `place_name` varchar(50) NOT NULL,
  `photo` varchar(100) NOT NULL,
  `video` varchar(100) NOT NULL,
  `description` varchar(50) NOT NULL,
  `latitude` double NOT NULL,
  `longitude` double NOT NULL,
  `cat_id_id` bigint NOT NULL,
  `eid_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `Recomendation_place_cat_id_id_dad8def9_fk_Recomenda` (`cat_id_id`),
  KEY `Recomendation_place_eid_id_863ee96b_fk_Recomendation_expert_id` (`eid_id`),
  CONSTRAINT `Recomendation_place_cat_id_id_dad8def9_fk_Recomenda` FOREIGN KEY (`cat_id_id`) REFERENCES `recomendation_category` (`id`),
  CONSTRAINT `Recomendation_place_eid_id_863ee96b_fk_Recomendation_expert_id` FOREIGN KEY (`eid_id`) REFERENCES `recomendation_expert` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `recomendation_place` */

insert  into `recomendation_place`(`id`,`place_name`,`photo`,`video`,`description`,`latitude`,`longitude`,`cat_id_id`,`eid_id`) values 
(1,'Munnar','bakel_pKqFAVR.jpeg','ooty video_FrnEM3T.mp4','Munnar is beautiful',23.7,43.67,2,1),
(3,'Manali','Manali_6ZWISyK.jpg','Mana_la6ZzBv.mp4','Manali is situated at 6,398 ft in the Himalayas.',32.239632,77.188713,2,1),
(4,'Fort Kochi','Kochi.jpg','Fort Kochi.mp4','It is the queen of arabian sea',9.9312,76.2673,4,1),
(5,'Banglore','b.jpg','Banglore.mp4','banglore is one of the most beautiful city',12.9716,77.5946,5,1),
(6,'Delhi ','D.jpg','Delhi.mp4','Beautiful place',28.7041,77.1025,7,1),
(7,'Kodaikanal','koda.jpg','Kodaikanal.mp4','Very beautiful place',10.2381,77.4892,8,1),
(8,'Thali Heritage Centre','Thali.jpg','Banglore_wAVFlqB.mp4','Thali is calicut',11.248826531169527,75.80825423934067,7,1),
(9,'Nila View Point','nila.jpg','nila view.mp4','Super view',10.84023436992428,76.02478346599933,8,1),
(10,'Vagamon','vagamon.jpg','vagamon.mp4','dwcdwcd',9.685067732095172,76.86710920322118,8,1);

/*Table structure for table `recomendation_rating` */

DROP TABLE IF EXISTS `recomendation_rating`;

CREATE TABLE `recomendation_rating` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `rating` varchar(50) NOT NULL,
  `date` date NOT NULL,
  `place_id_id` bigint NOT NULL,
  `user_id_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `Recomendation_rating_place_id_id_5da3f437_fk_Recomenda` (`place_id_id`),
  KEY `Recomendation_rating_user_id_id_01a3c475_fk_Recomenda` (`user_id_id`),
  CONSTRAINT `Recomendation_rating_place_id_id_5da3f437_fk_Recomenda` FOREIGN KEY (`place_id_id`) REFERENCES `recomendation_place` (`id`),
  CONSTRAINT `Recomendation_rating_user_id_id_01a3c475_fk_Recomenda` FOREIGN KEY (`user_id_id`) REFERENCES `recomendation_user` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=55 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `recomendation_rating` */

insert  into `recomendation_rating`(`id`,`rating`,`date`,`place_id_id`,`user_id_id`) values 
(1,'4.5','2023-05-07',1,1),
(2,'5','2023-05-07',1,2),
(5,'4','2023-05-07',1,3),
(8,'5.0','2023-05-07',3,3),
(9,'4.0','2023-05-07',3,2),
(10,'5.0','2023-05-07',3,5),
(11,'4.0','2023-05-07',3,6),
(12,'4.0','2023-05-07',3,6),
(13,'2.0','2023-05-07',1,1),
(14,'3.5','2023-05-07',1,1),
(15,'5.0','2023-05-08',4,1),
(16,'5.0','2023-05-08',5,1),
(17,'5.0','2023-05-08',5,5),
(18,'5.0','2023-05-08',4,4),
(19,'5.0','2023-05-08',4,4),
(20,'5.0','2023-05-08',5,1),
(21,'5.0','2023-05-08',9,10),
(22,'5.0','2023-05-08',7,10),
(23,'5.0','2023-05-08',9,10),
(24,'5.0','2023-05-08',5,1),
(25,'5.0','2023-05-08',6,1),
(26,'1.0','2023-05-08',3,1),
(27,'1.0','2023-05-08',3,1),
(28,'3.5','2023-05-08',1,1),
(29,'3.5','2023-05-08',1,1),
(30,'5.0','2023-05-08',9,10),
(31,'5.0','2023-05-08',7,10),
(32,'5.0','2023-05-08',9,1),
(33,'5.0','2023-05-08',7,1),
(34,'5.0','2023-05-08',7,1),
(35,'5.0','2023-05-08',9,1),
(36,'5.0','2023-05-08',9,10),
(37,'5.0','2023-05-08',10,10),
(38,'5.0','2023-05-08',10,1),
(39,'5.0','2023-05-08',10,1),
(40,'5.0','2023-05-08',10,1),
(41,'5.0','2023-05-08',1,4),
(42,'5.0','2023-05-08',1,4),
(43,'5.0','2023-05-08',1,1),
(44,'5.0','2023-05-08',8,1),
(45,'5.0','2023-05-08',1,9),
(46,'5.0','2023-05-08',10,10),
(47,'5.0','2023-05-08',9,10),
(48,'5.0','2023-05-08',10,1),
(49,'5.0','2023-05-08',10,1),
(50,'5.0','2023-05-08',7,13),
(51,'5.0','2023-05-08',9,13),
(52,'5.0','2023-05-08',4,14),
(53,'5.0','2023-05-08',9,15),
(54,'1.0','2023-05-08',6,15);

/*Table structure for table `recomendation_travel_agency` */

DROP TABLE IF EXISTS `recomendation_travel_agency`;

CREATE TABLE `recomendation_travel_agency` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `ta_name` varchar(50) NOT NULL,
  `ta_place` varchar(50) NOT NULL,
  `ta_post` varchar(50) NOT NULL,
  `ta_pin` int NOT NULL,
  `ta_mail` varchar(50) NOT NULL,
  `latitude` double NOT NULL,
  `longitude` double NOT NULL,
  `ta_phone` bigint NOT NULL,
  `expid_id` bigint NOT NULL,
  `login_id_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `Recomendation_travel_expid_id_b399ce98_fk_Recomenda` (`expid_id`),
  KEY `Recomendation_travel_login_id_id_1e8d0422_fk_Recomenda` (`login_id_id`),
  CONSTRAINT `Recomendation_travel_expid_id_b399ce98_fk_Recomenda` FOREIGN KEY (`expid_id`) REFERENCES `recomendation_expert` (`id`),
  CONSTRAINT `Recomendation_travel_login_id_id_1e8d0422_fk_Recomenda` FOREIGN KEY (`login_id_id`) REFERENCES `recomendation_login` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `recomendation_travel_agency` */

insert  into `recomendation_travel_agency`(`id`,`ta_name`,`ta_place`,`ta_post`,`ta_pin`,`ta_mail`,`latitude`,`longitude`,`ta_phone`,`expid_id`,`login_id_id`) values 
(1,'Akbar Travels','Valanchery','Valanchery',678654,'akbar567@gmail.com',11.3330572,75.7555004,9846573459,1,3),
(3,'AL RAYAN TOUR & TRAVELS','Ayankalam','Thavanur',679573,'alrayan@gmail.com',10.861227371285795,75.99087032174435,98463372839,2,26),
(4,'Rawabi Tours & Travel ','Ayankalam','Thavanur',679573,'rawabi@gmail.com',10.845426151288443,75.98457878807898,9594320439,1,27),
(5,'ShubhaYathra Travels','Kuttippuram','Thavanur',678545,'shub@gmail.com',10.845495952615641,76.04833014553961,9437658903,1,28);

/*Table structure for table `recomendation_trip` */

DROP TABLE IF EXISTS `recomendation_trip`;

CREATE TABLE `recomendation_trip` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `date` date NOT NULL,
  `budget_id_id` bigint NOT NULL,
  `user_id_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `Recomendation_trip_budget_id_id_4ba667b2_fk_Recomenda` (`budget_id_id`),
  KEY `Recomendation_trip_user_id_id_e69a838a_fk_Recomendation_user_id` (`user_id_id`),
  CONSTRAINT `Recomendation_trip_budget_id_id_4ba667b2_fk_Recomenda` FOREIGN KEY (`budget_id_id`) REFERENCES `recomendation_budget` (`id`),
  CONSTRAINT `Recomendation_trip_user_id_id_e69a838a_fk_Recomendation_user_id` FOREIGN KEY (`user_id_id`) REFERENCES `recomendation_user` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `recomendation_trip` */

/*Table structure for table `recomendation_user` */

DROP TABLE IF EXISTS `recomendation_user`;

CREATE TABLE `recomendation_user` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `place` varchar(50) NOT NULL,
  `post` varchar(50) NOT NULL,
  `pin` int NOT NULL,
  `phone` bigint NOT NULL,
  `dob` varchar(50) NOT NULL,
  `login_id_id` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `Recomendation_user_login_id_id_6ba40c47_fk_Recomenda` (`login_id_id`),
  CONSTRAINT `Recomendation_user_login_id_id_6ba40c47_fk_Recomenda` FOREIGN KEY (`login_id_id`) REFERENCES `recomendation_login` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

/*Data for the table `recomendation_user` */

insert  into `recomendation_user`(`id`,`first_name`,`last_name`,`place`,`post`,`pin`,`phone`,`dob`,`login_id_id`) values 
(1,'afra','fayas','valanchery','valanchery',679576,9846264704,'4/5/1994',1),
(2,'aa','hh','hh','kk',678909,898944,'16/8/1995',11),
(3,'anju','kk','kozhikode','kannur',678909,8089220909,'16/08/1995',12),
(4,'ammu','kk','kannur','aluva',678909,8089220908,'16/08/1995',13),
(5,'Athira','Athira','calicut','676456',657845,7902613259,'2/5/1998',14),
(6,'sss','ghh','hhh','hhhhh',345675,8912345678,'1/1/1993',16),
(7,'sss','ghh','hhh','hhhhh',345675,8912345678,'1/1/1993',17),
(8,'sss','ghh','hhh','hhhhh',345675,8912345678,'1/1/1993',18),
(9,'athira','k','calicut','calicut',986789,9098809890,'1997-06-07',19),
(10,'vaishu','vaishu','ktpm','ktpm',678876,9876543426,'22/5/1999',21),
(11,'Nihad','Nihad','Vayanad','Thondarang',675433,9866322278,'3/5/1999',29),
(12,'Nihad','Nihad','Vayanad','Thondarang',675433,9866322278,'3/5/1999',30),
(13,'N','N','n','n',654456,9876543269,'5/5/1999',31),
(14,'mushahida','mushahida','pang','pang',675345,8965345612,'2/5/1999',32),
(15,'p','p','p','p',675876,8765433242,'1/2/1999',33);

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
