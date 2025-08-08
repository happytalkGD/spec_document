CREATE TABLE `site_limit_ip` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `site_id` bigint unsigned NOT NULL DEFAULT '0' COMMENT '사이트 번호',
  `sort` int NOT NULL DEFAULT '0' COMMENT '순서',
  `ip_addr` varchar(255) NOT NULL DEFAULT '' COMMENT 'IP Address',
  `reg_date` datetime NOT NULL COMMENT '등록일',
  PRIMARY KEY (`id`),
  KEY `site_id` (`site_id`)
) ENGINE=InnoDB AUTO_INCREMENT=58993 DEFAULT CHARSET=utf8mb3 COMMENT='상담평가';