CREATE TABLE `swear` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `non` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '욕',
  `use` char(1) NOT NULL DEFAULT 'Y' COMMENT '사용여부',
  `site_id` bigint unsigned DEFAULT '1' COMMENT '사이트번호',
  PRIMARY KEY (`id`),
  KEY `site_id` (`site_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6362636 DEFAULT CHARSET=utf8mb3;