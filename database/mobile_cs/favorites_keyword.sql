CREATE TABLE `favorites_keyword` (
  `idx` int NOT NULL AUTO_INCREMENT,
  `site_id` bigint unsigned NOT NULL COMMENT '사이트ID',
  `keyword` varchar(100) NOT NULL DEFAULT '' COMMENT '키워드',
  `selected_order` tinyint(1) DEFAULT '0' COMMENT '선택순서',
  `reg_date` datetime DEFAULT NULL COMMENT '등록일',
  PRIMARY KEY (`idx`),
  KEY `site_id` (`site_id`,`selected_order`)
) ENGINE=InnoDB AUTO_INCREMENT=863 DEFAULT CHARSET=utf8mb3 COMMENT='관심키워드';