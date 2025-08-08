CREATE TABLE `site_dormant` (
  `site_id` bigint unsigned NOT NULL,
  `partner_id` int NOT NULL DEFAULT '1' COMMENT '파트너사 아이디',
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '회사명',
  `dormant_date` datetime DEFAULT NULL COMMENT '전환일',
  `ad_uid` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '파기 담당자 아이디',
  `ad_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '파기 담당자명',
  `auto_delete` char(1) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Y' COMMENT '데이터 자동 삭제 여부 기본:Y, 결제 방식 후불:N',
  `delete_data` char(1) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'N' COMMENT '데이터 삭제 여부',
  `delete_chat` char(1) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'N' COMMENT '채팅 데이터 삭제 여부',
  `delete_biztalk` char(1) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'N' COMMENT '비즈톡 데이터 삭제 여부',
  PRIMARY KEY (`site_id`),
  KEY `index_name` (`name`),
  KEY `index_dormant_date` (`dormant_date`),
  KEY `index_auto_delete` (`auto_delete`),
  KEY `index_delete_data` (`delete_data`),
  KEY `index_delete_chat` (`delete_chat`),
  KEY `index_delete_biztalk` (`delete_biztalk`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='휴면 고객사 삭제 기록';