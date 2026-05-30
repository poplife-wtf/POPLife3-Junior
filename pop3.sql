/*
Navicat MySQL Data Transfer

Source Server         : Junior
Source Server Version : 50723
Source Host           : 149.202.65.236:3306
Source Database       : pop3

Target Server Type    : MYSQL
Target Server Version : 50723
File Encoding         : 65001

Date: 2018-10-31 00:01:40
*/

SET FOREIGN_KEY_CHECKS=0;

-- ----------------------------
-- Table structure for gangs
-- ----------------------------
DROP TABLE IF EXISTS `gangs`;
CREATE TABLE `gangs` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `owner` varchar(32) CHARACTER SET latin1 DEFAULT NULL,
  `name` varchar(32) CHARACTER SET latin1 DEFAULT NULL,
  `members` text CHARACTER SET latin1,
  `maxmembers` int(2) DEFAULT '8',
  `bank` int(100) DEFAULT '0',
  `active` tinyint(4) DEFAULT '1',
  PRIMARY KEY (`id`),
  UNIQUE KEY `name_UNIQUE` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=384 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of gangs
-- ----------------------------

-- ----------------------------
-- Table structure for houses
-- ----------------------------
DROP TABLE IF EXISTS `houses`;
CREATE TABLE `houses` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `pid` varchar(32) CHARACTER SET latin1 NOT NULL,
  `pos` varchar(64) CHARACTER SET latin1 DEFAULT NULL,
  `inventory` text CHARACTER SET latin1,
  `containers` text CHARACTER SET latin1,
  `owned` tinyint(4) DEFAULT '0',
  PRIMARY KEY (`id`,`pid`)
) ENGINE=InnoDB AUTO_INCREMENT=1315 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of houses
-- ----------------------------

-- ----------------------------
-- Table structure for players
-- ----------------------------
DROP TABLE IF EXISTS `players`;
CREATE TABLE `players` (
  `uid` int(12) NOT NULL AUTO_INCREMENT,
  `name` varchar(32) CHARACTER SET latin1 NOT NULL,
  `playerid` varchar(50) CHARACTER SET latin1 NOT NULL,
  `cash` int(100) NOT NULL DEFAULT '0',
  `bankacc` int(100) NOT NULL DEFAULT '0',
  `coplevel` enum('0','1','2','3','4','5','6','7') CHARACTER SET latin1 NOT NULL DEFAULT '0',
  `cop_licenses` text CHARACTER SET latin1,
  `civ_licenses` text CHARACTER SET latin1,
  `med_licenses` text CHARACTER SET latin1,
  `cop_gear` text CHARACTER SET latin1 NOT NULL,
  `med_gear` text CHARACTER SET latin1 NOT NULL,
  `mediclevel` enum('0','1','2','3','4','5') CHARACTER SET latin1 NOT NULL DEFAULT '0',
  `arrested` tinyint(1) NOT NULL DEFAULT '0',
  `aliases` text CHARACTER SET latin1 NOT NULL,
  `adminlevel` enum('0','1','2','3','4') CHARACTER SET latin1 NOT NULL DEFAULT '0',
  `donatorlvl` enum('0','1','2','3','4','5') CHARACTER SET latin1 NOT NULL DEFAULT '0',
  `civ_gear` text CHARACTER SET latin1 NOT NULL,
  `experiencia` text CHARACTER SET latin1,
  `jailtime` int(100) DEFAULT '0',
  `arrestreason` text CHARACTER SET latin1,
  `op_licenses` text CHARACTER SET latin1,
  `op_gear` text CHARACTER SET latin1 NOT NULL,
  `oplevel` enum('0','1','2','3','4','5') CHARACTER SET latin1 NOT NULL DEFAULT '0',
  `mafialvl` enum('0','1','2','3','4','5') CHARACTER SET latin1 NOT NULL DEFAULT '0',
  `terrolvl` enum('0','1','2','3','4','5') CHARACTER SET latin1 NOT NULL DEFAULT '0',
  `position` varchar(64) CHARACTER SET latin1 NOT NULL DEFAULT '"[]"',
  `insert_time` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `blacklist` int(11) DEFAULT '0',
  PRIMARY KEY (`uid`),
  UNIQUE KEY `playerid` (`playerid`),
  KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=6331 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of players
-- ----------------------------

-- ----------------------------
-- Table structure for politica
-- ----------------------------
DROP TABLE IF EXISTS `politica`;
CREATE TABLE `politica` (
  `id` varchar(50) CHARACTER SET latin1 NOT NULL,
  `nombre` varchar(50) CHARACTER SET latin1 NOT NULL,
  `votos` int(11) NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of politica
-- ----------------------------


-- ----------------------------
-- Table structure for logs
-- ----------------------------
DROP TABLE IF EXISTS `logs`;
CREATE TABLE `logs` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `pid` varchar(50) CHARACTER SET latin1 NOT NULL,
  `admin` varchar(50) CHARACTER SET latin1 NOT NULL,
  `log` varchar(50) CHARACTER SET latin1 NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of logs
-- ----------------------------

-- ----------------------------
-- Table structure for politicados
-- ----------------------------
DROP TABLE IF EXISTS `politicados`;
CREATE TABLE `politicados` (
  `votantes` varchar(50) CHARACTER SET latin1 DEFAULT NULL,
  `candidato` varchar(50) CHARACTER SET latin1 DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of politicados
-- ----------------------------

-- ----------------------------
-- Table structure for storages
-- ----------------------------
DROP TABLE IF EXISTS `storages`;
CREATE TABLE `storages` (
  `pid` varchar(32) CHARACTER SET latin1 NOT NULL,
  `inventario` text CHARACTER SET latin1,
  `capacidad` int(4) NOT NULL,
  `id` int(12) NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`id`),
  UNIQUE KEY `pid` (`pid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of storages
-- ----------------------------

-- ----------------------------
-- Table structure for vehicles
-- ----------------------------
DROP TABLE IF EXISTS `vehicles`;
CREATE TABLE `vehicles` (
  `id` int(12) NOT NULL AUTO_INCREMENT,
  `side` varchar(15) CHARACTER SET latin1 NOT NULL,
  `classname` varchar(64) CHARACTER SET latin1 NOT NULL,
  `type` varchar(12) CHARACTER SET latin1 NOT NULL,
  `pid` varchar(32) CHARACTER SET latin1 NOT NULL,
  `alive` tinyint(1) NOT NULL DEFAULT '1',
  `active` tinyint(1) NOT NULL DEFAULT '0',
  `plate` varchar(8) CHARACTER SET latin1 NOT NULL,
  `color` int(20) NOT NULL,
  `fuel` varchar(16) CHARACTER SET latin1 NOT NULL DEFAULT '"1"',
  PRIMARY KEY (`id`),
  KEY `side` (`side`),
  KEY `pid` (`pid`),
  KEY `type` (`type`)
) ENGINE=InnoDB AUTO_INCREMENT=349200 DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of vehicles
-- ----------------------------

-- ----------------------------
-- Table structure for wanted
-- ----------------------------
DROP TABLE IF EXISTS `wanted`;
CREATE TABLE `wanted` (
  `list` text,
  `id` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- ----------------------------
-- Records of wanted
-- ----------------------------

-- ----------------------------
-- Function structure for Desbuguear persona de banda
-- ----------------------------
DROP FUNCTION IF EXISTS `Desbuguear persona de banda`;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `Desbuguear persona de banda`() RETURNS int(11)
BEGIN
update gangs set members = replace (members , 'idusuario' ,'') where members like '%idusuario%';

Update gangs set members = replace (members , '``,' ,'') where members like '%``,%';
Return 0;
END
;;
DELIMITER ;

-- ----------------------------
-- Function structure for generateGUID
-- ----------------------------
DROP FUNCTION IF EXISTS `generateGUID`;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` FUNCTION `generateGUID`(
	`playerid` BIGINT
) RETURNS varchar(32) CHARSET utf8
BEGIN
 DECLARE temp text CHARSET ascii;
 DECLARE i int;

 SET i = 0;
 SET temp = "";

 WHILE i < 8 DO
    SET temp = CONCAT(temp, CHAR(playerid & 0xFF));
    SET playerid = playerid >> 8;
    SET i = i + 1;
 END WHILE;

RETURN MD5(CONCAT("BE", temp));
END
;;
DELIMITER ;
