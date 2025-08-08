CREATE TABLE `public_key` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `site_id` bigint unsigned NOT NULL,
  `key_name` varchar(50) NOT NULL DEFAULT '' COMMENT '키 생성시의 user name',
  `key_email` varchar(100) NOT NULL DEFAULT '' COMMENT '키 생성시의 email',
  `key_fingerprint` varchar(50) NOT NULL DEFAULT '' COMMENT '키 생성시의 fingerprint',
  `key_reg_date` datetime NOT NULL COMMENT '키 등록일시',
  `key_expire_date` date DEFAULT NULL COMMENT '키 만료일',
  PRIMARY KEY (`id`),
  KEY `site_id` (`site_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb3;