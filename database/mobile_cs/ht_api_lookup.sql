CREATE TABLE `ht_api_lookup` (
  `hal_id` int unsigned NOT NULL AUTO_INCREMENT,
  `site_id` bigint DEFAULT NULL,
  `hal_token` varchar(255) DEFAULT NULL COMMENT 'haskey site_id 조합',
  `hal_haskey` varchar(255) DEFAULT NULL,
  `hal_regdate` datetime DEFAULT NULL COMMENT '등록일',
  `hal_status` enum('Y','N') DEFAULT 'Y' COMMENT 'Y : 사용 , N : 미사용',
  `ad_id` int DEFAULT NULL COMMENT '관리자  id',
  PRIMARY KEY (`hal_id`),
  UNIQUE KEY `hal_haskey` (`hal_haskey`),
  UNIQUE KEY `site_id` (`site_id`),
  KEY `hal_token` (`hal_token`,`hal_status`)
) ENGINE=InnoDB AUTO_INCREMENT=117 DEFAULT CHARSET=utf8mb3;