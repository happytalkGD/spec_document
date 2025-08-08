CREATE TABLE `customer_auth_key` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `token_type` char(4) DEFAULT 'jwt' COMMENT 'token 방식',
  `site_id` bigint NOT NULL,
  `key` varchar(255) NOT NULL DEFAULT '' COMMENT '암호화',
  `token` varchar(255) NOT NULL DEFAULT '',
  `status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '활성화',
  `ad_id` int DEFAULT NULL COMMENT 'ht_admin 관리자 id',
  `reg_date` datetime DEFAULT NULL COMMENT '등록일',
  PRIMARY KEY (`id`),
  UNIQUE KEY `key` (`key`,`token`),
  UNIQUE KEY `token_type` (`token_type`,`site_id`),
  KEY `site_id` (`site_id`,`status`)
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb3;