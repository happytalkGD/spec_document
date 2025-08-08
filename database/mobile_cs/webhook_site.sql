CREATE TABLE `webhook_site` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `site_id` varchar(100) DEFAULT NULL COMMENT '사이트 아이디 ',
  `site_name` varchar(100) DEFAULT NULL COMMENT '업체 명',
  `status` char(1) DEFAULT '1' COMMENT '1 : 사용 , 0 : 중지',
  `client_id` varchar(255) DEFAULT NULL,
  `client_secret` varchar(255) DEFAULT NULL,
  `reg_date` datetime DEFAULT NULL COMMENT '등록일',
  `last_reg_date` datetime DEFAULT NULL COMMENT '종료일',
  `ad_id` bigint DEFAULT NULL COMMENT '관리자',
  PRIMARY KEY (`id`),
  UNIQUE KEY `client_id` (`client_id`),
  UNIQUE KEY `site_id` (`site_id`),
  KEY `ad_id` (`ad_id`)
) ENGINE=InnoDB AUTO_INCREMENT=54 DEFAULT CHARSET=utf8mb3;