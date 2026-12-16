/*
  Lab 3 - physical data model
  Subject area: information system for a telecom operator   (DB: telecom)
  Author: Nahorniak Nazar
  DBMS:   MySQL 5.7 / 8.x

  Mapping to the common schema "company":
      office      -> department
      staff       -> employee
      subscriber  -> customer
      tariff      -> product
      connection  -> orders

  How to run: MySQL Workbench -> paste the script -> Ctrl+Shift+Enter.
  The script can be run many times (old tables are dropped first).
  No rights to create a database? Comment out CREATE DATABASE / USE
  and double-click your own schema in the SCHEMAS panel.
*/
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

/* office - офіси обслуговування абонентів */
CREATE TABLE `office` (
    `office_id`    INT          NOT NULL,
    `office_name`  VARCHAR(30)  NOT NULL,
    `city`         VARCHAR(30)  NOT NULL DEFAULT 'Kyiv',
    `street`       VARCHAR(30)  NOT NULL,
    `building_no`  INT(3)       NOT NULL,
    PRIMARY KEY (`office_id`)
);

/* staff - працівники оператора; manager_id -> staff (рекурсивний зв'язок) */
CREATE TABLE `staff` (
    `staff_id`    INT          NOT NULL,
    `user_name`   VARCHAR(30)  NOT NULL,
    `first_name`  VARCHAR(30)  NOT NULL,
    `last_name`   VARCHAR(30)  NOT NULL,
    `position`    VARCHAR(15)  NOT NULL,
    `hire_date`   DATE         NOT NULL,
    `office_id`   INT,
    `manager_id`  INT,
    `rate`        FLOAT        NOT NULL,
    `bonus`       FLOAT,
    PRIMARY KEY (`staff_id`)
);

/* subscriber - абоненти */
CREATE TABLE `subscriber` (
    `subscriber_id`  INT          NOT NULL AUTO_INCREMENT,
    `first_name`     VARCHAR(30)  NOT NULL,
    `last_name`      VARCHAR(30)  NOT NULL,
    `gender`         VARCHAR(1)   NOT NULL,
    `birth_date`     DATE         NOT NULL,
    `phone_number`   INT(12)      NOT NULL,
    `email`          VARCHAR(50)  NOT NULL,
    `address`        VARCHAR(80)  NOT NULL,
    `discount`       INT(2),
    PRIMARY KEY (`subscriber_id`)
);

/* tariff - тарифні плани; -1 у minutes / sms / internet_gb = безліміт */
CREATE TABLE `tariff` (
    `tariff_id`    INT           NOT NULL,
    `tariff_name`  VARCHAR(30)   NOT NULL,
    `tariff_type`  VARCHAR(10)   NOT NULL,
    `description`  VARCHAR(150)  NOT NULL,
    `minutes`      INT           NOT NULL,
    `sms`          INT           NOT NULL,
    `internet_gb`  INT           NOT NULL,
    `monthly_fee`  FLOAT         NOT NULL,
    PRIMARY KEY (`tariff_id`)
);

/* connection - підключення абонента до тарифу; payment_type: 1 cash, 2 card, 3 online */
CREATE TABLE `connection` (
    `connection_id`      INT       NOT NULL AUTO_INCREMENT,
    `staff_id`           INT       NOT NULL,
    `tariff_id`          INT       NOT NULL,
    `subscriber_id`      INT       NOT NULL,
    `payment_type`       INT       NOT NULL,
    `connection_moment`  DATETIME  NOT NULL,
    `months`             INT       NOT NULL,
    PRIMARY KEY (`connection_id`)
);

/* foreign keys */
ALTER TABLE `staff` ADD CONSTRAINT `staff_fk0`
    FOREIGN KEY (`office_id`) REFERENCES `office`(`office_id`);
ALTER TABLE `staff` ADD CONSTRAINT `staff_fk1`
    FOREIGN KEY (`manager_id`) REFERENCES `staff`(`staff_id`);
ALTER TABLE `connection` ADD CONSTRAINT `connection_fk0`
    FOREIGN KEY (`staff_id`) REFERENCES `staff`(`staff_id`);
ALTER TABLE `connection` ADD CONSTRAINT `connection_fk1`
    FOREIGN KEY (`tariff_id`) REFERENCES `tariff`(`tariff_id`);
ALTER TABLE `connection` ADD CONSTRAINT `connection_fk2`
    FOREIGN KEY (`subscriber_id`) REFERENCES `subscriber`(`subscriber_id`);

SHOW TABLES;
