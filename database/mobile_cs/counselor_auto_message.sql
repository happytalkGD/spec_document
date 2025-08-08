CREATE TABLE `counselor_auto_message` (
  `idx` int NOT NULL AUTO_INCREMENT COMMENT 'idx',
  `site_id` bigint unsigned NOT NULL COMMENT 'site_id',
  `counselor_id` int DEFAULT NULL COMMENT '상담원id',
  `auto_message_use` char(1) COLLATE utf8mb4_general_ci DEFAULT 'N' COMMENT '자동응답메세지 사용여부',
  `date_range_use` char(1) COLLATE utf8mb4_general_ci DEFAULT 'N' COMMENT '상시형 : N',
  `start_date` datetime DEFAULT NULL COMMENT '기간설정 시작일',
  `end_date` datetime DEFAULT NULL COMMENT '기간설정 마지막일',
  `message_contents` text COLLATE utf8mb4_general_ci NOT NULL COMMENT '자동응답메세지',
  `counselor_image` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '첨부이지미',
  `counselor_image_name` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '이미지 명',
  `reg_date` datetime DEFAULT NULL COMMENT '기간설정 시작일',
  `up_date` datetime DEFAULT NULL COMMENT '기간설정 마지막일',
  PRIMARY KEY (`idx`),
  KEY `idx_counselor_id` (`counselor_id`),
  KEY `idx_site_id` (`site_id`),
  KEY `idx_users` (`site_id`,`counselor_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4260 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='상담원별 자동응답메세지';