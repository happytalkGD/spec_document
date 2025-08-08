CREATE TABLE `site_profile_bot` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT 'pk',
  `site_id` bigint NOT NULL DEFAULT '0' COMMENT 'site id',
  `on_off` char(1) COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'N' COMMENT '프로필봇 실행 여부 Y : ON , N : OFF',
  `profile_bot_guide_message` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '프로필봇 안내메세지',
  `image_url` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '프로필봇 이미지 주소',
  `image_name` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '이미지 명',
  `send_type` tinyint NOT NULL DEFAULT '0' COMMENT '발송 시점\n0 : 상담원 연결전\n1 : 상담원 연결후',
  `privacy_use` char(1) COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'Y' COMMENT '개인정보 사용유무\\nY : 사용\\nN : 사용 안함',
  `privacy_url` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '개인정보 url',
  `passivity_use` char(1) COLLATE utf8mb4_general_ci DEFAULT 'N' COMMENT '개인정보 수동 발송 (상담원 발소)\\nY : 사용\\nN : 미사용',
  `reg_timestamp` int NOT NULL DEFAULT '0' COMMENT '등록일',
  `udp_timestamp` int DEFAULT '0' COMMENT '수정일',
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNI_SITE` (`site_id`),
  KEY `IDX_SITE_DATETIME` (`site_id`,`reg_timestamp`)
) ENGINE=InnoDB AUTO_INCREMENT=5883 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;