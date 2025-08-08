CREATE TABLE `certify_naver_profile` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `site_id` bigint unsigned NOT NULL COMMENT '업체 id',
  `chat_list_id` char(30) COLLATE utf8mb4_general_ci NOT NULL COMMENT '대화방 id',
  `counselor_id` int unsigned NOT NULL COMMENT '상담원 users_id',
  `customer_id` int unsigned NOT NULL COMMENT '고객 users_id',
  `uuid` varchar(80) COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '고객 uuid',
  `shr_uuid` varchar(255) COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '채널uuid',
  `auth_phone` varchar(1000) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '고객 인증수신번호',
  `auth_date` datetime DEFAULT NULL COMMENT '인증결과 일시',
  PRIMARY KEY (`id`),
  KEY `site_id` (`site_id`),
  KEY `uuid` (`uuid`),
  KEY `auth_phone` (`auth_phone`(768)),
  KEY `chat_list_id` (`chat_list_id`)
) ENGINE=InnoDB AUTO_INCREMENT=29127 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='네이버 Profile API 고객정보 기록';