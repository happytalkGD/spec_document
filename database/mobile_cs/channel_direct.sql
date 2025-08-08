CREATE TABLE `channel_direct` (
  `cd_id` int unsigned NOT NULL AUTO_INCREMENT,
  `site_id` bigint NOT NULL COMMENT 'site id',
  `shr_type` int DEFAULT NULL,
  `shr_uuid` varchar(255) DEFAULT '',
  `manager_id` int NOT NULL DEFAULT '0' COMMENT '매니저 users id 0 전체 임의 분배',
  `counselor_id` int NOT NULL DEFAULT '0' COMMENT '상담원 users id 전체 임의 분배',
  `cd_reg_date` datetime DEFAULT NULL COMMENT '등록일',
  PRIMARY KEY (`cd_id`),
  UNIQUE KEY `site_id_2` (`site_id`,`shr_type`,`shr_uuid`),
  KEY `site_id` (`site_id`),
  KEY `counselor_id` (`counselor_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2690 DEFAULT CHARSET=utf8mb3;