CREATE TABLE `site_cb_plan` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '사이트별 이용 플랜 정보 고유값',
  `site_id` bigint NOT NULL COMMENT '사이트 ID',
  `type` tinyint NOT NULL DEFAULT '1' COMMENT '공용 혹은 개별 (1: 공용, 2: 개별)',
  `price_code` char(100) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '요금코드',
  `per_price_use` tinyint NOT NULL DEFAULT '1' COMMENT '건당 과금 사용 여부 (1: 사용, 0: 미사용)',
  `start_at` datetime NOT NULL COMMENT '요금제 적용(시작) 일자',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '생성 일자',
  PRIMARY KEY (`id`),
  KEY `site_cb_plan_price_code_start_at_index` (`price_code`,`start_at`),
  KEY `site_cb_plan_site_id_start_at_index` (`site_id`,`start_at`)
) ENGINE=InnoDB AUTO_INCREMENT=2127 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='챗봇 과금 사이트별 이용 플랜 정보';