CREATE TABLE `site_plan_temp` (
  `site_id` bigint NOT NULL COMMENT '사이트 ID',
  `price_code` char(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '요금 코드',
  `max_traffic` int DEFAULT '0' COMMENT '트래픽',
  `type` int DEFAULT '0' COMMENT '요금제 타입 (1: 공용, 2: 개별)',
  `finish_at` datetime NOT NULL COMMENT '종료일자',
  PRIMARY KEY (`site_id`),
  KEY `site_plan_temp_site_id_finish_at_index` (`site_id`,`finish_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='사이트 임시 플랜';