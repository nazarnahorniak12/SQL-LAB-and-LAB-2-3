/*
  Lab 5 - queries from several tables (joins)
  DB: telecom  (information system for a telecom operator)
  Author: Nahorniak Nazar

  The script is STANDALONE. Part 0 creates the database, the final tables
  (state after Lab 3.1) and loads the data, then the lab tasks follow.
  MySQL Workbench: paste everything -> Ctrl+Shift+Enter (run all).
  Every SELECT opens its own "Result" tab at the bottom.
  No rights for CREATE DATABASE? -> comment out the first 2 lines of part 0
  and double-click your schema in the SCHEMAS panel.
  WARNING: the script drops and recreates tables office, staff, subscriber,
  tariff, contract, connection - do not run it in a shared schema that
  already has other tables with these names.
*/

/* ===================== PART 0: database + data ===================== */
CREATE DATABASE IF NOT EXISTS telecom;
USE telecom;

SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS `connection`;
DROP TABLE IF EXISTS `contract`;
DROP TABLE IF EXISTS `staff`;
DROP TABLE IF EXISTS `subscriber`;
DROP TABLE IF EXISTS `tariff`;
DROP TABLE IF EXISTS `office`;
SET FOREIGN_KEY_CHECKS = 1;

CREATE TABLE `office` (
    `office_id`    INT          NOT NULL,
    `office_name`  VARCHAR(30)  NOT NULL UNIQUE,
    `city`         VARCHAR(30)  NOT NULL DEFAULT 'Kyiv',
    `street`       VARCHAR(30)  NOT NULL,
    `building_no`  INT(3),
    PRIMARY KEY (`office_id`)
);
CREATE TABLE `staff` (
    `staff_id`    INT          NOT NULL,
    `user_name`   VARCHAR(30)  NOT NULL UNIQUE,
    `first_name`  VARCHAR(30)  NOT NULL,
    `last_name`   VARCHAR(30)  NOT NULL,
    `position`    VARCHAR(20)  NOT NULL,
    `hire_date`   DATE         NOT NULL,
    `office_id`   INT,
    `manager_id`  INT,
    `rate`        FLOAT        NOT NULL,
    `bonus`       FLOAT,
    PRIMARY KEY (`staff_id`),
    CONSTRAINT `staff_fk0` FOREIGN KEY (`office_id`)  REFERENCES `office`(`office_id`),
    CONSTRAINT `staff_fk1` FOREIGN KEY (`manager_id`) REFERENCES `staff`(`staff_id`)
);
CREATE TABLE `subscriber` (
    `subscriber_id`  INT          NOT NULL AUTO_INCREMENT,
    `first_name`     VARCHAR(30)  NOT NULL,
    `last_name`      VARCHAR(30)  NOT NULL,
    `gender`         VARCHAR(1)   NOT NULL,
    `birth_date`     DATE         NOT NULL,
    `phone_number`   BIGINT(15)   NOT NULL UNIQUE,
    `email`          VARCHAR(50)  UNIQUE,
    `address`        VARCHAR(80)  NOT NULL,
    `discount`       INT(2),
    PRIMARY KEY (`subscriber_id`)
);
CREATE TABLE `tariff` (
    `tariff_id`    INT           NOT NULL,
    `tariff_name`  VARCHAR(30)   NOT NULL UNIQUE,
    `tariff_type`  VARCHAR(10)   NOT NULL,
    `description`  VARCHAR(150)  NOT NULL,
    `minutes`      INT           NOT NULL,
    `sms`          INT           NOT NULL,
    `internet_gb`  INT           NOT NULL,
    `monthly_fee`  FLOAT         NOT NULL,
    PRIMARY KEY (`tariff_id`)
);
CREATE TABLE `contract` (
    `contract_id`      BIGINT(15)   NOT NULL,
    `staff_id`         INT          NOT NULL,
    `subscriber_id`    INT,
    `payment_type`     INT          NOT NULL,
    `contract_moment`  DATETIME     NOT NULL,
    `status`           VARCHAR(10)  NOT NULL DEFAULT 'active',
    PRIMARY KEY (`contract_id`),
    CONSTRAINT `contract_fk0` FOREIGN KEY (`staff_id`)      REFERENCES `staff`(`staff_id`),
    CONSTRAINT `contract_fk1` FOREIGN KEY (`subscriber_id`) REFERENCES `subscriber`(`subscriber_id`)
);
CREATE TABLE `connection` (
    `connection_id`        INT         NOT NULL AUTO_INCREMENT,
    `tariff_id`            INT         NOT NULL,
    `contract_id`          BIGINT(15)  NOT NULL,
    `activation_datetime`  DATETIME    NOT NULL,
    `months`               INT         NOT NULL DEFAULT 1,
    PRIMARY KEY (`connection_id`),
    CONSTRAINT `connection_fk1` FOREIGN KEY (`tariff_id`)   REFERENCES `tariff`(`tariff_id`),
    CONSTRAINT `connection_fk3` FOREIGN KEY (`contract_id`) REFERENCES `contract`(`contract_id`)
);

/* offices */
INSERT INTO `office` (office_id, office_name, city, street, building_no) VALUES
    (1, 'Kyiv Central', 'Kyiv', 'Khreshchatyk', 22),
    (2, 'Kyiv Left Bank', 'Kyiv', 'Brovarskyi Ave', 17),
    (3, 'Lviv Rynok', 'Lviv', 'Svobody Ave', 45),
    (4, 'Odesa Port', 'Odesa', 'Derybasivska', NULL),
    (5, 'Kharkiv North', 'Kharkiv', 'Nauky Ave', 9);

/* staff (managers first because of manager_id) */
INSERT INTO `staff` (staff_id, user_name, first_name, last_name, position, hire_date, office_id, manager_id, rate, bonus) VALUES
    (1, 'yhrytsiv', 'Yevhen', 'Hrytsiv', 'Director', '2012-02-01', 1, NULL, 120000, 30000),
    (2, 'hkozak', 'Hryhorii', 'Kozak', 'Office Manager', '2016-08-15', 1, 1, 60000, 8000),
    (3, 'ostasiuk', 'Oksana', 'Stasiuk', 'Senior Consultant', '2019-05-27', 1, 2, 38000, NULL),
    (4, 'kkuchma', 'Khrystyna', 'Kuchma', 'Consultant', '2020-11-20', 1, 3, 28000, NULL),
    (5, 'ldanyliuk', 'Larysa', 'Danyliuk', 'Consultant', '2022-05-04', 1, 3, 30000, 4000),
    (6, 'vsemeniuk', 'Volodymyr', 'Semeniuk', 'Consultant', '2018-02-28', 1, 3, 26000, NULL),
    (7, 'ymazur', 'Yurii', 'Mazur', 'Technician', '2014-11-19', 1, 2, 32000, NULL),
    (8, 'nkostiuk', 'Nataliia', 'Kostiuk', 'Office Manager', '2015-05-15', 2, 1, 60000, 10000),
    (9, 'aromaniuk', 'Anna', 'Romaniuk', 'Senior Consultant', '2016-05-17', 2, 8, 38000, 5000),
    (10, 'zpanchuk', 'Zoriana', 'Panchuk', 'Consultant', '2016-05-20', 2, 9, 26000, 3500);
INSERT INTO `staff` (staff_id, user_name, first_name, last_name, position, hire_date, office_id, manager_id, rate, bonus) VALUES
    (11, 'pfedoriv', 'Petro', 'Fedoriv', 'Consultant', '2022-09-03', 2, 9, 30000, NULL),
    (12, 'thordiienko', 'Taras', 'Hordiienko', 'Consultant', '2024-08-04', 2, 9, 30000, 3000),
    (13, 'ishapoval', 'Iryna', 'Shapoval', 'Office Manager', '2016-03-15', 3, 1, 60000, NULL),
    (14, 'syaremchuk', 'Sofiia', 'Yaremchuk', 'Senior Consultant', '2018-05-07', 3, 13, 38000, 5000),
    (15, 'svovk', 'Svitlana', 'Vovk', 'Consultant', '2014-07-06', 3, 14, 30000, 4000),
    (16, 'mkulyk', 'Mykhailo', 'Kulyk', 'Consultant', '2021-07-18', 3, 14, 28000, NULL),
    (17, 'dlytvyn', 'Dmytro', 'Lytvyn', 'Technician', '2019-05-07', 3, 13, 32000, NULL),
    (18, 'otymoshchuk', 'Olena', 'Tymoshchuk', 'Office Manager', '2014-02-15', 4, 1, 60000, 8000),
    (19, 'mdovzhenko', 'Mariia', 'Dovzhenko', 'Senior Consultant', '2015-08-19', 4, 18, 38000, 5000),
    (20, 'hkarpenko', 'Halyna', 'Karpenko', 'Consultant', '2013-03-23', 4, 19, 28000, 3000);
INSERT INTO `staff` (staff_id, user_name, first_name, last_name, position, hire_date, office_id, manager_id, rate, bonus) VALUES
    (21, 'vsokolova', 'Vasyl', 'Sokolova', 'Consultant', '2019-02-21', 4, 19, 26000, 4000),
    (22, 'rivaniuk', 'Roman', 'Ivaniuk', 'Office Manager', '2016-07-15', 5, 1, 60000, NULL),
    (23, 'abilous', 'Artur', 'Bilous', 'Senior Consultant', '2018-08-11', 5, 22, 38000, NULL),
    (24, 'yzaiets', 'Yuliia', 'Zaiets', 'Consultant', '2023-09-20', 5, 23, 30000, 3000),
    (25, 'lnesterenko', 'Liliia', 'Nesterenko', 'Consultant', '2022-01-27', 5, 23, 30000, NULL),
    (26, 'skharchenko', 'Serhii', 'Kharchenko', 'Consultant', '2022-09-23', 5, 23, 28000, 3000),
    (27, 'boleksiuk', 'Bohdan', 'Oleksiuk', 'Sales Agent', '2024-03-11', NULL, 1, 22000, NULL);

/* subscribers */
INSERT INTO `subscriber` (subscriber_id, first_name, last_name, gender, birth_date, phone_number, email, address, discount) VALUES
    (1, 'Petro', 'Hordiienko', 'M', '1997-03-22', 380689223311, 'petro.hordiienko1@gmail.com', 'Lviv, Pidhirna St 2', NULL),
    (2, 'Khrystyna', 'Bilous', 'F', '1999-06-17', 380989020865, 'khrystyna.bilous2@gmail.com', 'Lviv, Lesi Ukrainky Blvd 42', NULL),
    (3, 'Stepan', 'Pylypenko', 'M', '1991-05-10', 380933627183, 'stepan.pylypenko3@gmail.com', 'Kyiv, Kyivska St 57', 10),
    (4, 'Nataliia', 'Romaniuk', 'F', '1980-02-15', 380636691425, 'nataliia.romaniuk4@gmail.com', 'Kyiv, Pidhirna St 119', 15),
    (5, 'Yevhen', 'Karpenko', 'M', '2004-12-07', 380973188871, 'yevhen.karpenko5@gmail.com', 'Lviv, Franka St 78', NULL),
    (6, 'Viktoriia', 'Chorna', 'F', '1999-11-19', 380937305235, NULL, 'Kyiv, Shevchenka St 26', NULL),
    (7, 'Artur', 'Semeniuk', 'M', '1980-03-14', 380957054876, 'artur.semeniuk7@gmail.com', 'Odesa, Shevchenka St 106', 15),
    (8, 'Tetiana', 'Lytvyn', 'F', '1997-08-09', 380636548378, 'tetiana.lytvyn8@gmail.com', 'Kyiv, Sadova St 88', 10),
    (9, 'Bohdan', 'Prokopenko', 'M', '1965-03-20', 380632569114, 'bohdan.prokopenko9@gmail.com', 'Kyiv, Lesi Ukrainky Blvd 85', 10),
    (10, 'Halyna', 'Stasiuk', 'F', '1999-05-07', 380689348833, 'halyna.stasiuk10@gmail.com', 'Kyiv, Zelena St 102', NULL);
INSERT INTO `subscriber` (subscriber_id, first_name, last_name, gender, birth_date, phone_number, email, address, discount) VALUES
    (11, 'Oleh', 'Yaremchuk', 'M', '1988-08-08', 380977485370, 'oleh.yaremchuk11@gmail.com', 'Lviv, Hrushevskoho St 5', NULL),
    (12, 'Yuliia', 'Nesterenko', 'F', '1997-11-09', 380957497249, NULL, 'Odesa, Pidhirna St 28', NULL),
    (13, 'Dmytro', 'Sushko', 'M', '1965-01-08', 380989906812, 'dmytro.sushko13@gmail.com', 'Lviv, Tsentralna St 52', 10),
    (14, 'Zoriana', 'Fedoriv', 'F', '1997-02-15', 380956880610, 'zoriana.fedoriv14@gmail.com', 'Kyiv, Sadova St 26', 10),
    (15, 'Vasyl', 'Ivaniuk', 'M', '1997-08-27', 380959935058, 'vasyl.ivaniuk15@gmail.com', 'Lviv, Pidhirna St 59', NULL),
    (16, 'Sofiia', 'Tarasiuk', 'F', '2001-10-06', 380985584251, 'sofiia.tarasiuk16@gmail.com', 'Odesa, Pidhirna St 44', NULL),
    (17, 'Yurii', 'Kostiuk', 'M', '1994-03-06', 380636453619, 'yurii.kostiuk17@gmail.com', 'Kyiv, Naukova St 48', NULL),
    (18, 'Olena', 'Dovzhenko', 'F', '1980-07-15', 380735719654, NULL, 'Kyiv, Tsentralna St 8', 10),
    (19, 'Petro', 'Babiak', 'M', '2001-08-05', 380738585053, 'petro.babiak19@gmail.com', 'Kharkiv, Naukova St 48', NULL),
    (20, 'Khrystyna', 'Danyliuk', 'F', '2001-08-01', 380983371622, 'khrystyna.danyliuk20@gmail.com', 'Lviv, Tsentralna St 19', NULL);
INSERT INTO `subscriber` (subscriber_id, first_name, last_name, gender, birth_date, phone_number, email, address, discount) VALUES
    (21, 'Stepan', 'Kulyk', 'M', '1988-02-24', 380976216514, 'stepan.kulyk21@gmail.com', 'Kharkiv, Zelena St 85', NULL),
    (22, 'Nataliia', 'Oleksiuk', 'F', '2007-10-22', 380962268532, 'nataliia.oleksiuk22@gmail.com', 'Odesa, Franka St 95', NULL),
    (23, 'Yevhen', 'Kozak', 'M', '2007-04-03', 380931029316, 'yevhen.kozak23@gmail.com', 'Kyiv, Tsentralna St 58', 5),
    (24, 'Viktoriia', 'Shapoval', 'F', '1997-11-21', 380506204439, NULL, 'Kharkiv, Lesi Ukrainky Blvd 15', 15),
    (25, 'Artur', 'Zaiets', 'M', '2007-03-10', 380957300614, 'artur.zaiets25@gmail.com', 'Lviv, Sadova St 87', NULL),
    (26, 'Tetiana', 'Bezruk', 'F', '1997-10-22', 380953380542, 'tetiana.bezruk26@gmail.com', 'Lviv, Kyivska St 98', NULL),
    (27, 'Bohdan', 'Panchuk', 'M', '1980-12-05', 380501213387, 'bohdan.panchuk27@gmail.com', 'Kharkiv, Tsentralna St 110', 10),
    (28, 'Halyna', 'Sokolova', 'F', '2007-02-19', 380663925079, 'halyna.sokolova28@gmail.com', 'Kharkiv, Tsentralna St 81', NULL),
    (29, 'Oleh', 'Makarenko', 'M', '1994-11-01', 380967169526, 'oleh.makarenko29@gmail.com', 'Odesa, Franka St 83', 10),
    (30, 'Yuliia', 'Mazur', 'F', '2001-03-11', 380638099457, NULL, 'Lviv, Franka St 95', 15);
INSERT INTO `subscriber` (subscriber_id, first_name, last_name, gender, birth_date, phone_number, email, address, discount) VALUES
    (31, 'Dmytro', 'Tymoshchuk', 'M', '1980-04-26', 380736095762, 'dmytro.tymoshchuk31@gmail.com', 'Lviv, Zelena St 67', NULL),
    (32, 'Zoriana', 'Lozynska', 'F', '1972-01-17', 380508018791, 'zoriana.lozynska32@gmail.com', 'Lviv, Kyivska St 48', 5),
    (33, 'Vasyl', 'Kuchma', 'M', '2001-09-05', 380503232111, 'vasyl.kuchma33@gmail.com', 'Lviv, Franka St 100', 15),
    (34, 'Sofiia', 'Vovk', 'F', '1988-05-01', 380959708848, 'sofiia.vovk34@gmail.com', 'Kyiv, Zelena St 111', 15),
    (35, 'Yurii', 'Kharchenko', 'M', '1991-04-02', 380986987049, 'yurii.kharchenko35@gmail.com', 'Lviv, Hrushevskoho St 92', NULL);

/* tariffs */
INSERT INTO `tariff` (tariff_id, tariff_name, tariff_type, description, minutes, sms, internet_gb, monthly_fee) VALUES
    (1, 'Start', 'prepaid', 'Basic prepaid plan for calls', 100, 50, 3, 150),
    (2, 'Smart S', 'prepaid', 'Small package of calls and internet', 300, 100, 10, 220),
    (3, 'Smart M', 'prepaid', 'Medium package for active users', 800, 200, 25, 320),
    (4, 'Smart L', 'prepaid', 'Large package with more internet', 1500, 300, 50, 420),
    (5, 'Unlim', 'contract', 'Unlimited calls and internet', -1, -1, -1, 550),
    (6, 'Student', 'prepaid', 'Discounted plan for students', 500, 100, 30, 180),
    (7, 'Senior', 'prepaid', 'Plan with more minutes for seniors', 1000, 50, 2, 120),
    (8, 'Family 3', 'contract', 'Shared plan for three numbers', 2000, 500, 90, 690),
    (9, 'Business Pro', 'contract', 'Corporate plan with roaming bonus', 3000, 500, 100, 850),
    (10, 'Home Internet 100', 'contract', 'Fixed home internet 100 Mbit/s', 0, 0, -1, 250);
INSERT INTO `tariff` (tariff_id, tariff_name, tariff_type, description, minutes, sms, internet_gb, monthly_fee) VALUES
    (11, 'Home Internet 500', 'contract', 'Fixed home internet 500 Mbit/s', 0, 0, -1, 380),
    (12, 'Tourist', 'prepaid', 'Two-week plan for guests of the country', 200, 50, 20, 300),
    (13, 'Kids Watch', 'prepaid', 'Plan for smart watches', 60, 20, 1, 60),
    (14, 'Legacy Talk', 'prepaid', 'Archived plan without internet', 300, 100, 0, 90);

/* contracts (subscriber_id NULL = anonymous prepaid starter pack) */
INSERT INTO `contract` (contract_id, staff_id, subscriber_id, payment_type, contract_moment, status) VALUES
    (5000001, 20, 25, 3, '2025-03-21 16:23:00', 'active'),
    (5000002, 21, 30, 3, '2024-03-06 09:15:00', 'active'),
    (5000003, 11, 21, 2, '2024-02-12 09:38:00', 'active'),
    (5000004, 6, 8, 2, '2025-10-22 13:48:00', 'active'),
    (5000005, 26, 19, 3, '2024-03-07 11:09:00', 'active'),
    (5000006, 25, 34, 3, '2024-12-10 09:43:00', 'closed'),
    (5000007, 3, 19, 3, '2025-01-11 15:04:00', 'active'),
    (5000008, 8, 6, 3, '2024-06-27 15:27:00', 'active'),
    (5000009, 10, 24, 2, '2024-10-08 15:37:00', 'active'),
    (5000010, 26, 30, 2, '2025-11-21 12:37:00', 'active'),
    (5000011, 15, 20, 1, '2025-11-24 12:42:00', 'active'),
    (5000012, 11, 30, 3, '2025-07-16 13:35:00', 'active'),
    (5000013, 15, 13, 3, '2024-03-13 14:17:00', 'active'),
    (5000014, 20, 26, 3, '2024-12-07 13:20:00', 'active'),
    (5000015, 15, NULL, 1, '2025-09-28 11:26:00', 'active'),
    (5000016, 16, 33, 1, '2025-10-16 10:09:00', 'active'),
    (5000017, 6, 15, 2, '2025-05-23 11:39:00', 'active'),
    (5000018, 20, 16, 3, '2024-09-07 14:02:00', 'closed'),
    (5000019, 24, 6, 2, '2024-12-13 10:50:00', 'active'),
    (5000020, 11, 8, 3, '2025-11-27 15:04:00', 'active');
INSERT INTO `contract` (contract_id, staff_id, subscriber_id, payment_type, contract_moment, status) VALUES
    (5000021, 22, 28, 3, '2025-04-22 12:35:00', 'active'),
    (5000022, 9, 12, 1, '2024-04-05 11:21:00', 'active'),
    (5000023, 5, 23, 3, '2025-04-18 09:49:00', 'active'),
    (5000024, 10, 6, 3, '2024-07-11 15:58:00', 'closed'),
    (5000025, 14, 7, 3, '2024-05-02 16:51:00', 'active'),
    (5000026, 26, 10, 2, '2025-12-12 17:15:00', 'active'),
    (5000027, 4, 10, 3, '2025-03-19 16:38:00', 'active'),
    (5000028, 26, 13, 3, '2024-03-09 10:34:00', 'closed'),
    (5000029, 15, 9, 3, '2024-04-03 18:17:00', 'closed'),
    (5000030, 16, 5, 1, '2024-12-28 14:53:00', 'closed'),
    (5000031, 21, 34, 2, '2024-09-22 19:27:00', 'active'),
    (5000032, 21, 20, 3, '2024-09-20 12:58:00', 'active'),
    (5000033, 15, 12, 1, '2024-02-01 15:07:00', 'active'),
    (5000034, 12, 10, 3, '2024-09-23 18:54:00', 'active'),
    (5000035, 21, 32, 1, '2024-06-14 11:50:00', 'active'),
    (5000036, 11, 2, 2, '2024-08-25 16:15:00', 'active'),
    (5000037, 26, 20, 3, '2025-03-25 16:16:00', 'active'),
    (5000038, 26, 14, 2, '2025-11-26 16:50:00', 'active'),
    (5000039, 15, 32, 3, '2024-05-10 11:16:00', 'active'),
    (5000040, 11, 26, 2, '2024-11-13 19:41:00', 'active');
INSERT INTO `contract` (contract_id, staff_id, subscriber_id, payment_type, contract_moment, status) VALUES
    (5000041, 5, 33, 1, '2025-06-05 15:57:00', 'active'),
    (5000042, 19, 24, 3, '2024-10-21 14:28:00', 'active'),
    (5000043, 15, 7, 2, '2025-08-19 17:38:00', 'active'),
    (5000044, 5, 7, 3, '2024-08-23 09:47:00', 'active'),
    (5000045, 3, 27, 3, '2024-01-25 12:12:00', 'active'),
    (5000046, 25, 24, 2, '2024-09-04 16:43:00', 'active'),
    (5000047, 23, 19, 2, '2024-02-12 11:21:00', 'active'),
    (5000048, 11, NULL, 3, '2025-03-06 12:10:00', 'active'),
    (5000049, 25, 2, 2, '2024-07-06 14:27:00', 'closed'),
    (5000050, 26, 9, 1, '2024-07-21 13:50:00', 'closed'),
    (5000051, 14, 23, 3, '2025-08-11 19:05:00', 'active'),
    (5000052, 21, 13, 1, '2024-05-12 10:52:00', 'active'),
    (5000053, 24, 12, 1, '2025-05-13 17:43:00', 'active'),
    (5000054, 25, 10, 1, '2024-04-08 17:58:00', 'active'),
    (5000055, 19, 4, 2, '2024-09-05 15:39:00', 'closed'),
    (5000056, 3, 32, 1, '2024-02-11 11:50:00', 'closed'),
    (5000057, 25, 2, 3, '2025-04-10 11:20:00', 'active'),
    (5000058, 5, 7, 3, '2025-04-01 09:54:00', 'active'),
    (5000059, 11, 31, 3, '2025-11-20 09:38:00', 'active'),
    (5000060, 6, 26, 3, '2025-01-27 12:07:00', 'active');
INSERT INTO `contract` (contract_id, staff_id, subscriber_id, payment_type, contract_moment, status) VALUES
    (5000061, 25, 12, 3, '2025-04-17 14:56:00', 'active'),
    (5000062, 20, 6, 3, '2024-09-20 16:25:00', 'active'),
    (5000063, 21, NULL, 3, '2025-09-05 19:01:00', 'active'),
    (5000064, 12, 35, 3, '2025-11-27 09:27:00', 'active'),
    (5000065, 10, 21, 1, '2025-02-04 16:40:00', 'active'),
    (5000066, 11, 1, 3, '2024-04-12 12:15:00', 'closed'),
    (5000067, 12, 12, 3, '2024-09-17 18:05:00', 'active'),
    (5000068, 5, NULL, 3, '2024-03-06 17:56:00', 'active'),
    (5000069, 24, 8, 2, '2024-05-17 12:10:00', 'active'),
    (5000070, 26, NULL, 2, '2024-08-27 11:35:00', 'active'),
    (5000071, 12, 24, 3, '2025-03-19 15:06:00', 'active'),
    (5000072, 26, 7, 3, '2024-04-23 17:31:00', 'active'),
    (5000073, 16, 24, 3, '2024-03-12 13:51:00', 'closed'),
    (5000074, 20, NULL, 2, '2025-09-18 11:32:00', 'active'),
    (5000075, 5, 13, 3, '2024-03-23 16:47:00', 'active'),
    (5000076, 24, 13, 2, '2025-10-02 18:43:00', 'active'),
    (5000077, 4, 3, 2, '2024-01-25 10:01:00', 'active'),
    (5000078, 11, 28, 3, '2025-02-03 14:09:00', 'active'),
    (5000079, 3, 18, 2, '2025-04-23 14:04:00', 'active'),
    (5000080, 25, 23, 2, '2024-09-24 16:44:00', 'active');
INSERT INTO `contract` (contract_id, staff_id, subscriber_id, payment_type, contract_moment, status) VALUES
    (5000081, 3, NULL, 3, '2025-01-10 17:18:00', 'active'),
    (5000082, 8, 12, 2, '2024-07-25 13:03:00', 'active'),
    (5000083, 5, 27, 2, '2024-04-27 17:45:00', 'active'),
    (5000084, 11, 34, 2, '2025-07-03 15:56:00', 'active'),
    (5000085, 11, 12, 3, '2024-09-08 15:48:00', 'closed'),
    (5000086, 24, 10, 3, '2025-01-20 18:48:00', 'active'),
    (5000087, 12, 17, 2, '2025-11-12 18:13:00', 'active'),
    (5000088, 6, NULL, 3, '2025-07-18 18:17:00', 'active'),
    (5000089, 16, 5, 1, '2024-12-06 19:09:00', 'active'),
    (5000090, 9, 35, 2, '2024-02-09 15:37:00', 'active'),
    (5000091, 6, NULL, 3, '2025-07-20 18:05:00', 'active'),
    (5000092, 6, 3, 2, '2024-03-19 16:40:00', 'active'),
    (5000093, 9, NULL, 3, '2024-11-05 12:14:00', 'active'),
    (5000094, 26, 24, 2, '2025-11-09 14:13:00', 'active'),
    (5000095, 3, 22, 2, '2024-05-21 12:31:00', 'closed'),
    (5000096, 9, 23, 2, '2025-07-09 10:54:00', 'active'),
    (5000097, 5, 22, 3, '2024-01-18 15:55:00', 'active'),
    (5000098, 21, 14, 2, '2024-02-26 16:22:00', 'active'),
    (5000099, 16, 23, 1, '2025-11-15 15:05:00', 'active'),
    (5000100, 3, 15, 2, '2024-09-02 17:18:00', 'active');
INSERT INTO `contract` (contract_id, staff_id, subscriber_id, payment_type, contract_moment, status) VALUES
    (5000101, 5, 26, 3, '2024-03-02 09:11:00', 'active'),
    (5000102, 21, 9, 3, '2025-06-11 16:02:00', 'active'),
    (5000103, 18, 10, 2, '2025-06-15 10:20:00', 'active'),
    (5000104, 24, 13, 3, '2024-12-22 09:08:00', 'active'),
    (5000105, 16, 4, 3, '2025-08-05 11:26:00', 'active'),
    (5000106, 5, 23, 1, '2025-06-03 09:14:00', 'active'),
    (5000107, 24, NULL, 2, '2024-01-22 18:56:00', 'active'),
    (5000108, 25, 3, 2, '2024-03-16 15:41:00', 'active'),
    (5000109, 11, 27, 1, '2024-05-03 11:00:00', 'active'),
    (5000110, 8, 4, 3, '2024-03-14 19:37:00', 'closed'),
    (5000111, 26, 31, 3, '2025-05-18 16:35:00', 'active'),
    (5000112, 9, NULL, 3, '2025-05-07 18:09:00', 'active'),
    (5000113, 4, 31, 3, '2024-11-19 18:38:00', 'active'),
    (5000114, 21, 14, 1, '2025-04-06 16:43:00', 'active'),
    (5000115, 26, 8, 3, '2024-10-24 18:56:00', 'active'),
    (5000116, 16, 8, 2, '2024-11-26 19:41:00', 'closed'),
    (5000117, 14, 31, 3, '2025-06-05 11:53:00', 'active'),
    (5000118, 5, 21, 3, '2024-07-14 19:55:00', 'active'),
    (5000119, 25, 2, 2, '2025-02-28 10:22:00', 'active'),
    (5000120, 16, 27, 3, '2025-10-05 17:38:00', 'active');
INSERT INTO `contract` (contract_id, staff_id, subscriber_id, payment_type, contract_moment, status) VALUES
    (5000121, 5, 4, 3, '2024-06-15 16:29:00', 'active'),
    (5000122, 9, 33, 2, '2025-07-24 17:53:00', 'active'),
    (5000123, 27, 17, 2, '2024-09-07 11:52:00', 'active'),
    (5000124, 24, 35, 3, '2024-06-18 11:36:00', 'active'),
    (5000125, 6, 22, 1, '2025-03-28 11:09:00', 'active'),
    (5000126, 21, 20, 3, '2025-11-05 16:26:00', 'active'),
    (5000127, 24, 20, 2, '2024-01-15 09:19:00', 'active'),
    (5000128, 23, 16, 2, '2025-06-22 11:09:00', 'active'),
    (5000129, 26, 3, 1, '2025-02-03 10:07:00', 'active'),
    (5000130, 20, 21, 3, '2024-01-28 18:33:00', 'closed'),
    (5000131, 5, 21, 2, '2025-05-14 16:17:00', 'active'),
    (5000132, 26, 30, 3, '2024-05-11 09:03:00', 'active'),
    (5000133, 6, 1, 3, '2025-03-22 09:21:00', 'active'),
    (5000134, 16, 30, 1, '2024-08-04 09:21:00', 'active'),
    (5000135, 12, 25, 2, '2024-08-28 12:30:00', 'closed'),
    (5000136, 23, 16, 3, '2024-06-24 19:36:00', 'active'),
    (5000137, 24, 24, 3, '2025-03-13 13:45:00', 'active'),
    (5000138, 11, 26, 3, '2025-04-10 17:35:00', 'active'),
    (5000139, 26, 16, 3, '2024-03-27 19:58:00', 'active'),
    (5000140, 12, 22, 3, '2024-12-18 12:26:00', 'active');

/* connections */
INSERT INTO `connection` (connection_id, tariff_id, contract_id, activation_datetime, months) VALUES
    (1, 4, 5000001, '2025-03-21 16:59:00', 12),
    (2, 3, 5000002, '2024-03-06 09:21:00', 1),
    (3, 3, 5000002, '2024-03-06 09:44:00', 1),
    (4, 6, 5000003, '2024-02-12 10:42:00', 1),
    (5, 7, 5000004, '2025-10-22 14:16:00', 3),
    (6, 5, 5000004, '2025-10-22 14:02:00', 1),
    (7, 1, 5000005, '2024-03-07 11:50:00', 3),
    (8, 5, 5000006, '2024-12-10 09:52:00', 3),
    (9, 6, 5000006, '2024-12-10 10:42:00', 1),
    (10, 2, 5000006, '2024-12-10 10:51:00', 6),
    (11, 8, 5000007, '2025-01-11 16:18:00', 6),
    (12, 4, 5000008, '2024-06-27 15:49:00', 1),
    (13, 6, 5000008, '2024-06-27 16:50:00', 12),
    (14, 12, 5000009, '2024-10-08 16:38:00', 6),
    (15, 7, 5000010, '2025-11-21 13:08:00', 1),
    (16, 5, 5000010, '2025-11-21 13:24:00', 12),
    (17, 4, 5000010, '2025-11-21 13:13:00', 1),
    (18, 3, 5000011, '2025-11-24 13:26:00', 1),
    (19, 1, 5000011, '2025-11-24 13:29:00', 6),
    (20, 1, 5000012, '2025-07-16 15:01:00', 1),
    (21, 8, 5000013, '2024-03-13 14:34:00', 6),
    (22, 13, 5000014, '2024-12-07 14:11:00', 12),
    (23, 3, 5000015, '2025-09-28 12:11:00', 6),
    (24, 8, 5000015, '2025-09-28 11:42:00', 3),
    (25, 10, 5000015, '2025-09-28 11:46:00', 12);
INSERT INTO `connection` (connection_id, tariff_id, contract_id, activation_datetime, months) VALUES
    (26, 5, 5000016, '2025-10-16 10:31:00', 6),
    (27, 4, 5000017, '2025-05-23 12:08:00', 12),
    (28, 9, 5000017, '2025-05-23 12:12:00', 1),
    (29, 9, 5000018, '2024-09-07 15:29:00', 1),
    (30, 6, 5000018, '2024-09-07 15:15:00', 1),
    (31, 7, 5000019, '2024-12-13 11:45:00', 6),
    (32, 1, 5000019, '2024-12-13 11:31:00', 3),
    (33, 13, 5000020, '2025-11-27 16:30:00', 1),
    (34, 4, 5000021, '2025-04-22 13:03:00', 12),
    (35, 3, 5000021, '2025-04-22 14:01:00', 3),
    (36, 2, 5000021, '2025-04-22 13:23:00', 1),
    (37, 7, 5000022, '2024-04-05 11:28:00', 6),
    (38, 2, 5000022, '2024-04-05 12:14:00', 12),
    (39, 3, 5000023, '2025-04-18 10:18:00', 12),
    (40, 4, 5000024, '2024-07-11 16:20:00', 3),
    (41, 1, 5000025, '2024-05-02 17:37:00', 1),
    (42, 2, 5000025, '2024-05-02 17:42:00', 6),
    (43, 2, 5000025, '2024-05-02 17:08:00', 1),
    (44, 10, 5000026, '2025-12-12 18:21:00', 12),
    (45, 10, 5000026, '2025-12-12 17:38:00', 1),
    (46, 6, 5000027, '2025-03-19 18:03:00', 12),
    (47, 5, 5000028, '2024-03-09 11:56:00', 6),
    (48, 5, 5000029, '2024-04-03 19:40:00', 6),
    (49, 10, 5000030, '2024-12-28 16:20:00', 1),
    (50, 10, 5000031, '2024-09-22 20:09:00', 1);
INSERT INTO `connection` (connection_id, tariff_id, contract_id, activation_datetime, months) VALUES
    (51, 6, 5000032, '2024-09-20 13:19:00', 1),
    (52, 5, 5000033, '2024-02-01 15:18:00', 1),
    (53, 4, 5000034, '2024-09-23 19:35:00', 6),
    (54, 10, 5000035, '2024-06-14 13:18:00', 6),
    (55, 9, 5000036, '2024-08-25 16:59:00', 12),
    (56, 11, 5000036, '2024-08-25 17:29:00', 12),
    (57, 2, 5000037, '2025-03-25 17:05:00', 1),
    (58, 3, 5000038, '2025-11-26 17:42:00', 12),
    (59, 10, 5000039, '2024-05-10 11:26:00', 1),
    (60, 1, 5000040, '2024-11-13 20:39:00', 6),
    (61, 3, 5000040, '2024-11-13 20:45:00', 1),
    (62, 4, 5000041, '2025-06-05 16:13:00', 1),
    (63, 2, 5000042, '2024-10-21 15:25:00', 1),
    (64, 9, 5000042, '2024-10-21 15:07:00', 1),
    (65, 3, 5000043, '2025-08-19 18:33:00', 3),
    (66, 9, 5000043, '2025-08-19 18:47:00', 1),
    (67, 7, 5000044, '2024-08-23 09:55:00', 1),
    (68, 9, 5000044, '2024-08-23 10:17:00', 1),
    (69, 2, 5000045, '2024-01-25 13:22:00', 1),
    (70, 3, 5000046, '2024-09-04 18:12:00', 12),
    (71, 3, 5000047, '2024-02-12 12:44:00', 1),
    (72, 6, 5000047, '2024-02-12 11:56:00', 3),
    (73, 7, 5000048, '2025-03-06 12:53:00', 1),
    (74, 7, 5000049, '2024-07-06 14:52:00', 3),
    (75, 4, 5000049, '2024-07-06 14:52:00', 1);
INSERT INTO `connection` (connection_id, tariff_id, contract_id, activation_datetime, months) VALUES
    (76, 4, 5000050, '2024-07-21 14:05:00', 6),
    (77, 10, 5000050, '2024-07-21 14:41:00', 12),
    (78, 2, 5000050, '2024-07-21 14:48:00', 1),
    (79, 5, 5000051, '2025-08-11 20:09:00', 1),
    (80, 2, 5000052, '2024-05-12 11:11:00', 1),
    (81, 2, 5000052, '2024-05-12 12:20:00', 6),
    (82, 8, 5000053, '2025-05-13 17:48:00', 1),
    (83, 3, 5000053, '2025-05-13 18:36:00', 12),
    (84, 3, 5000054, '2024-04-08 18:30:00', 6),
    (85, 7, 5000054, '2024-04-08 18:34:00', 3),
    (86, 2, 5000055, '2024-09-05 17:08:00', 6),
    (87, 4, 5000056, '2024-02-11 11:56:00', 12),
    (88, 6, 5000057, '2025-04-10 12:10:00', 6),
    (89, 12, 5000058, '2025-04-01 10:38:00', 1),
    (90, 2, 5000058, '2025-04-01 10:16:00', 3),
    (91, 5, 5000058, '2025-04-01 10:31:00', 1),
    (92, 3, 5000059, '2025-11-20 10:01:00', 1),
    (93, 9, 5000059, '2025-11-20 10:44:00', 1),
    (94, 4, 5000059, '2025-11-20 09:50:00', 1),
    (95, 2, 5000060, '2025-01-27 12:33:00', 1),
    (96, 5, 5000061, '2025-04-17 16:12:00', 1),
    (97, 6, 5000062, '2024-09-20 16:50:00', 1),
    (98, 3, 5000063, '2025-09-05 20:27:00', 6),
    (99, 2, 5000063, '2025-09-05 19:17:00', 1),
    (100, 11, 5000063, '2025-09-05 19:14:00', 6);
INSERT INTO `connection` (connection_id, tariff_id, contract_id, activation_datetime, months) VALUES
    (101, 1, 5000064, '2025-11-27 10:40:00', 12),
    (102, 2, 5000065, '2025-02-04 17:03:00', 1),
    (103, 2, 5000066, '2024-04-12 13:02:00', 1),
    (104, 3, 5000067, '2024-09-17 19:13:00', 6),
    (105, 2, 5000068, '2024-03-06 18:30:00', 3),
    (106, 4, 5000068, '2024-03-06 18:57:00', 12),
    (107, 3, 5000068, '2024-03-06 18:50:00', 6),
    (108, 5, 5000069, '2024-05-17 12:15:00', 1),
    (109, 3, 5000069, '2024-05-17 12:26:00', 6),
    (110, 10, 5000069, '2024-05-17 12:43:00', 1),
    (111, 4, 5000070, '2024-08-27 11:46:00', 12),
    (112, 9, 5000071, '2025-03-19 16:11:00', 3),
    (113, 5, 5000071, '2025-03-19 16:28:00', 12),
    (114, 3, 5000072, '2024-04-23 17:57:00', 3),
    (115, 4, 5000073, '2024-03-12 14:15:00', 1),
    (116, 4, 5000074, '2025-09-18 12:53:00', 12),
    (117, 6, 5000074, '2025-09-18 11:53:00', 3),
    (118, 5, 5000075, '2024-03-23 16:55:00', 12),
    (119, 1, 5000076, '2025-10-02 19:43:00', 12),
    (120, 10, 5000076, '2025-10-02 20:06:00', 1),
    (121, 4, 5000077, '2024-01-25 11:13:00', 1),
    (122, 9, 5000078, '2025-02-03 15:29:00', 1),
    (123, 3, 5000079, '2025-04-23 15:27:00', 12),
    (124, 1, 5000080, '2024-09-24 17:24:00', 1),
    (125, 5, 5000081, '2025-01-10 17:54:00', 3);
INSERT INTO `connection` (connection_id, tariff_id, contract_id, activation_datetime, months) VALUES
    (126, 6, 5000081, '2025-01-10 18:29:00', 6),
    (127, 11, 5000082, '2024-07-25 13:17:00', 12),
    (128, 5, 5000083, '2024-04-27 18:35:00', 1),
    (129, 3, 5000083, '2024-04-27 18:21:00', 1),
    (130, 13, 5000084, '2025-07-03 16:15:00', 3),
    (131, 12, 5000085, '2024-09-08 16:00:00', 1),
    (132, 4, 5000085, '2024-09-08 17:14:00', 1),
    (133, 11, 5000086, '2025-01-20 19:17:00', 1),
    (134, 6, 5000086, '2025-01-20 20:16:00', 12),
    (135, 3, 5000087, '2025-11-12 18:56:00', 1),
    (136, 5, 5000087, '2025-11-12 18:39:00', 6),
    (137, 6, 5000087, '2025-11-12 18:38:00', 3),
    (138, 11, 5000088, '2025-07-18 19:33:00', 12),
    (139, 7, 5000088, '2025-07-18 19:44:00', 3),
    (140, 3, 5000088, '2025-07-18 19:06:00', 6),
    (141, 4, 5000089, '2024-12-06 20:31:00', 12),
    (142, 6, 5000090, '2024-02-09 16:37:00', 3),
    (143, 11, 5000090, '2024-02-09 16:06:00', 1),
    (144, 2, 5000090, '2024-02-09 16:10:00', 1),
    (145, 5, 5000091, '2025-07-20 18:43:00', 1),
    (146, 11, 5000091, '2025-07-20 18:44:00', 1),
    (147, 10, 5000092, '2024-03-19 17:30:00', 1),
    (148, 7, 5000092, '2024-03-19 17:12:00', 3),
    (149, 8, 5000092, '2024-03-19 17:42:00', 1),
    (150, 5, 5000093, '2024-11-05 13:40:00', 6);
INSERT INTO `connection` (connection_id, tariff_id, contract_id, activation_datetime, months) VALUES
    (151, 2, 5000093, '2024-11-05 12:43:00', 1),
    (152, 4, 5000093, '2024-11-05 13:18:00', 6),
    (153, 3, 5000094, '2025-11-09 15:38:00', 3),
    (154, 2, 5000095, '2024-05-21 14:01:00', 6),
    (155, 3, 5000095, '2024-05-21 13:08:00', 6),
    (156, 12, 5000096, '2025-07-09 11:59:00', 12),
    (157, 10, 5000096, '2025-07-09 11:46:00', 1),
    (158, 5, 5000096, '2025-07-09 11:01:00', 3),
    (159, 2, 5000097, '2024-01-18 17:11:00', 3),
    (160, 6, 5000098, '2024-02-26 17:18:00', 1),
    (161, 4, 5000099, '2025-11-15 15:31:00', 1),
    (162, 13, 5000099, '2025-11-15 16:00:00', 1),
    (163, 6, 5000099, '2025-11-15 16:09:00', 1),
    (164, 3, 5000100, '2024-09-02 17:50:00', 12),
    (165, 2, 5000100, '2024-09-02 18:36:00', 1),
    (166, 4, 5000100, '2024-09-02 17:54:00', 1),
    (167, 9, 5000101, '2024-03-02 09:23:00', 3),
    (168, 10, 5000101, '2024-03-02 10:00:00', 6),
    (169, 4, 5000102, '2025-06-11 16:07:00', 1),
    (170, 10, 5000102, '2025-06-11 17:11:00', 6),
    (171, 9, 5000102, '2025-06-11 17:32:00', 3),
    (172, 3, 5000103, '2025-06-15 11:13:00', 6),
    (173, 9, 5000104, '2024-12-22 10:17:00', 1),
    (174, 3, 5000105, '2025-08-05 12:45:00', 1),
    (175, 2, 5000105, '2025-08-05 12:24:00', 6);
INSERT INTO `connection` (connection_id, tariff_id, contract_id, activation_datetime, months) VALUES
    (176, 4, 5000105, '2025-08-05 12:47:00', 1),
    (177, 5, 5000106, '2025-06-03 09:29:00', 1),
    (178, 5, 5000106, '2025-06-03 09:57:00', 1),
    (179, 4, 5000107, '2024-01-22 19:57:00', 6),
    (180, 1, 5000108, '2024-03-16 16:04:00', 6),
    (181, 5, 5000108, '2024-03-16 16:33:00', 12),
    (182, 2, 5000109, '2024-05-03 12:26:00', 6),
    (183, 7, 5000109, '2024-05-03 11:11:00', 3),
    (184, 1, 5000110, '2024-03-14 19:50:00', 3),
    (185, 3, 5000110, '2024-03-14 19:53:00', 6),
    (186, 4, 5000111, '2025-05-18 17:59:00', 3),
    (187, 3, 5000111, '2025-05-18 16:57:00', 1),
    (188, 1, 5000111, '2025-05-18 17:52:00', 1),
    (189, 3, 5000112, '2025-05-07 19:35:00', 1),
    (190, 1, 5000112, '2025-05-07 18:58:00', 12),
    (191, 2, 5000113, '2024-11-19 19:02:00', 1),
    (192, 3, 5000113, '2024-11-19 19:09:00', 1),
    (193, 1, 5000113, '2024-11-19 18:47:00', 3),
    (194, 11, 5000114, '2025-04-06 17:15:00', 6),
    (195, 2, 5000115, '2024-10-24 19:08:00', 12),
    (196, 7, 5000115, '2024-10-24 19:19:00', 3),
    (197, 3, 5000115, '2024-10-24 19:04:00', 1),
    (198, 4, 5000116, '2024-11-26 19:57:00', 12),
    (199, 3, 5000116, '2024-11-26 20:54:00', 3),
    (200, 10, 5000117, '2025-06-05 13:20:00', 1);
INSERT INTO `connection` (connection_id, tariff_id, contract_id, activation_datetime, months) VALUES
    (201, 3, 5000117, '2025-06-05 12:30:00', 12),
    (202, 3, 5000118, '2024-07-14 20:06:00', 1),
    (203, 7, 5000118, '2024-07-14 20:51:00', 12),
    (204, 4, 5000118, '2024-07-14 20:59:00', 1),
    (205, 8, 5000119, '2025-02-28 11:03:00', 3),
    (206, 11, 5000119, '2025-02-28 11:35:00', 3),
    (207, 11, 5000120, '2025-10-05 17:46:00', 6),
    (208, 9, 5000120, '2025-10-05 18:37:00', 1),
    (209, 1, 5000121, '2024-06-15 16:56:00', 12),
    (210, 8, 5000121, '2024-06-15 17:55:00', 1),
    (211, 4, 5000121, '2024-06-15 16:45:00', 1),
    (212, 9, 5000122, '2025-07-24 18:27:00', 3),
    (213, 10, 5000122, '2025-07-24 18:09:00', 3),
    (214, 3, 5000122, '2025-07-24 18:23:00', 1),
    (215, 11, 5000123, '2024-09-07 12:01:00', 3),
    (216, 1, 5000123, '2024-09-07 13:19:00', 3),
    (217, 11, 5000124, '2024-06-18 12:14:00', 6),
    (218, 6, 5000125, '2025-03-28 11:34:00', 1),
    (219, 10, 5000126, '2025-11-05 17:07:00', 1),
    (220, 7, 5000127, '2024-01-15 10:21:00', 1),
    (221, 3, 5000128, '2025-06-22 11:58:00', 1),
    (222, 3, 5000129, '2025-02-03 11:27:00', 1),
    (223, 5, 5000129, '2025-02-03 10:51:00', 3),
    (224, 5, 5000129, '2025-02-03 10:48:00', 12),
    (225, 2, 5000130, '2024-01-28 20:03:00', 1);
INSERT INTO `connection` (connection_id, tariff_id, contract_id, activation_datetime, months) VALUES
    (226, 8, 5000130, '2024-01-28 19:30:00', 1),
    (227, 1, 5000131, '2025-05-14 17:07:00', 6),
    (228, 11, 5000131, '2025-05-14 17:09:00', 1),
    (229, 2, 5000132, '2024-05-11 09:54:00', 1),
    (230, 2, 5000132, '2024-05-11 10:33:00', 1),
    (231, 3, 5000133, '2025-03-22 10:19:00', 12),
    (232, 10, 5000134, '2024-08-04 09:47:00', 3),
    (233, 2, 5000135, '2024-08-28 13:52:00', 6),
    (234, 1, 5000135, '2024-08-28 12:46:00', 3),
    (235, 7, 5000136, '2024-06-24 20:00:00', 3),
    (236, 8, 5000136, '2024-06-24 20:42:00', 1),
    (237, 4, 5000137, '2025-03-13 13:52:00', 6),
    (238, 10, 5000138, '2025-04-10 18:16:00', 12),
    (239, 12, 5000138, '2025-04-10 18:28:00', 1),
    (240, 9, 5000138, '2025-04-10 18:48:00', 3),
    (241, 2, 5000139, '2024-03-27 21:25:00', 3),
    (242, 6, 5000139, '2024-03-27 21:06:00', 1),
    (243, 2, 5000140, '2024-12-18 12:51:00', 1),
    (244, 13, 5000140, '2024-12-18 12:45:00', 1);

/* ===================== PART 1: lab tasks - joins ===================== */

/* Task 5.1: list of managers (table alias "mgr") */
SELECT mgr.staff_id    AS "Manager ID",
       mgr.last_name   AS "Manager Last Name",
       mgr.first_name  AS "Manager First Name",
       mgr.position    AS "Manager Title",
       mgr.hire_date   AS "Manager Hire Date"
FROM staff mgr
WHERE mgr.position IN ('Director', 'Office Manager');

/* Task 5.2: every employee and his manager (self join) */
SELECT emp.staff_id    AS "Employee ID",
       emp.last_name   AS "Employee Last Name",
       emp.first_name  AS "Employee First Name",
       emp.position    AS "Employee Title",
       emp.hire_date   AS "Hire Date",
       mgr.staff_id    AS "Manager ID",
       mgr.last_name   AS "Manager Last Name",
       mgr.first_name  AS "Manager First Name",
       mgr.position    AS "Manager Title"
FROM staff emp, staff mgr
WHERE emp.manager_id = mgr.staff_id;

/* Task 5.3: employees and their offices (equijoin) */
SELECT emp.staff_id      AS "Employee ID",
       emp.last_name     AS "Employee Last Name",
       emp.first_name    AS "Employee First Name",
       emp.position      AS "Employee Title",
       ofc.office_name   AS "Office Name"
FROM staff emp, office ofc
WHERE emp.office_id = ofc.office_id;

/* Task 5.4: employees who signed contracts (INNER JOIN) */
SELECT emp.staff_id          AS "Employee ID",
       emp.last_name         AS "Employee Last Name",
       emp.first_name        AS "Employee First Name",
       emp.position          AS "Employee Title",
       c.contract_id         AS "Contract",
       c.contract_moment     AS "Contract moment"
FROM staff emp
INNER JOIN `contract` c ON emp.staff_id = c.staff_id;

/* Task 5.5: the same with NATURAL JOIN (common column: staff_id) */
SELECT staff_id         AS "Employee ID",
       last_name        AS "Employee Last Name",
       first_name       AS "Employee First Name",
       position         AS "Employee Title",
       contract_id      AS "Contract",
       contract_moment  AS "Contract moment"
FROM staff
NATURAL JOIN `contract`;

/* Task 5.6: employees, contracts and subscribers (JOIN of 3 tables) */
SELECT emp.staff_id         AS "Employee ID",
       emp.last_name        AS "Employee Last Name",
       c.contract_id        AS "Contract",
       c.contract_moment    AS "Contract moment",
       sub.subscriber_id    AS "Subscriber ID",
       sub.last_name        AS "Subscriber Last Name",
       sub.first_name       AS "Subscriber First Name"
FROM staff emp
JOIN `contract` c   ON emp.staff_id      = c.staff_id
JOIN subscriber sub ON c.subscriber_id   = sub.subscriber_id;

/* Task 5.7: contracts of anonymous subscribers (LEFT JOIN ... IS NULL) */
SELECT emp.staff_id         AS "Employee ID",
       emp.last_name        AS "Employee Last Name",
       c.contract_id        AS "Contract",
       c.contract_moment    AS "Contract moment",
       sub.last_name        AS "Subscriber Last Name"
FROM staff emp
JOIN `contract` c        ON emp.staff_id    = c.staff_id
LEFT JOIN subscriber sub ON c.subscriber_id = sub.subscriber_id
WHERE sub.subscriber_id IS NULL;

/* Task 5.8: organisational structure (employees + managers + offices) */
SELECT emp.staff_id                               AS "Employee ID",
       CONCAT(emp.first_name, ' ', emp.last_name) AS "Employee",
       emp.position                               AS "Title",
       ofc.office_name                            AS "Office",
       ofc.city                                   AS "City",
       mgr.staff_id                               AS "Manager ID",
       CONCAT(mgr.first_name, ' ', mgr.last_name) AS "Manager"
FROM staff emp
LEFT JOIN office ofc ON emp.office_id  = ofc.office_id
LEFT JOIN staff  mgr ON emp.manager_id = mgr.staff_id
ORDER BY emp.staff_id;

/* Task 5.9: who can / cannot consult subscribers (UNION) */
SELECT staff_id AS "Employee ID", last_name AS "Last Name", position AS "Title", 'Can consult' AS "Consulting"
FROM staff
WHERE position IN ('Consultant', 'Senior Consultant', 'Sales Agent')
UNION
SELECT staff_id, last_name, position, 'Cannot consult'
FROM staff
WHERE position NOT IN ('Consultant', 'Senior Consultant', 'Sales Agent')
ORDER BY 1;

/* ===================== PART 2: homework ===================== */

/* HW 1: every connected tariff with contract and subscriber, sorted by Connection ID */
/* way 1 - JOIN ... ON */
SELECT cn.connection_id       AS "Connection ID",
       t.tariff_name          AS "Tariff name",
       t.tariff_type          AS "Tariff type",
       c.contract_id          AS "Contract ID",
       c.contract_moment      AS "Contract moment",
       sub.last_name          AS "Subscriber last name",
       sub.first_name         AS "Subscriber first name"
FROM `connection` cn
JOIN tariff t            ON cn.tariff_id    = t.tariff_id
JOIN `contract` c        ON cn.contract_id  = c.contract_id
LEFT JOIN subscriber sub ON c.subscriber_id = sub.subscriber_id
ORDER BY cn.connection_id;

/* way 2 - tables in FROM + conditions in WHERE */
SELECT cn.connection_id       AS "Connection ID",
       t.tariff_name          AS "Tariff name",
       t.tariff_type          AS "Tariff type",
       c.contract_id          AS "Contract ID",
       c.contract_moment      AS "Contract moment",
       sub.last_name          AS "Subscriber last name",
       sub.first_name         AS "Subscriber first name"
FROM `connection` cn, tariff t, `contract` c, subscriber sub
WHERE cn.tariff_id    = t.tariff_id
  AND cn.contract_id  = c.contract_id
  AND c.subscriber_id = sub.subscriber_id
ORDER BY cn.connection_id;

/* HW 2: staff of office 'Lviv Rynok' and tariffs connected from 2024-07-01 to 2024-10-01 */
SELECT cn.connection_id       AS "Connection ID",
       emp.first_name         AS "Employee first name",
       emp.last_name          AS "Employee last name",
       t.tariff_name          AS "Tariff name",
       c.contract_id          AS "Contract ID",
       c.contract_moment      AS "Contract moment"
FROM staff emp
JOIN office ofc       ON emp.office_id  = ofc.office_id
JOIN `contract` c     ON emp.staff_id   = c.staff_id
JOIN `connection` cn  ON c.contract_id  = cn.contract_id
JOIN tariff t         ON cn.tariff_id   = t.tariff_id
WHERE ofc.office_name = 'Lviv Rynok'
  AND c.contract_moment BETWEEN '2024-07-01' AND '2024-10-01'
ORDER BY cn.connection_id;

/* HW 3: all subscribers, subscribers without contracts and contracts without subscribers
   (MySQL has no FULL OUTER JOIN -> LEFT JOIN UNION RIGHT JOIN) */
SELECT s.subscriber_id AS "Subscriber ID", s.last_name AS "Last Name", s.first_name AS "First Name",
       c.contract_id AS "Contract ID", c.contract_moment AS "Contract Moment"
FROM subscriber s
LEFT JOIN `contract` c ON s.subscriber_id = c.subscriber_id
UNION
SELECT s.subscriber_id, s.last_name, s.first_name, c.contract_id, c.contract_moment
FROM subscriber s
RIGHT JOIN `contract` c ON s.subscriber_id = c.subscriber_id
ORDER BY 4;
