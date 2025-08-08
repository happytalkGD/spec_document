CREATE TABLE `tracking_js_log` (
  `site_id` bigint NOT NULL COMMENT 'site.id',
  `count` int NOT NULL COMMENT 'tracking.js 요청 횟수',
  `created` datetime NOT NULL,
  `updated` datetime NOT NULL COMMENT '마지막 수정 일시',
  UNIQUE KEY `site_id` (`site_id`) USING BTREE,
  KEY `updated` (`updated`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='사이트별 tracking.js 호출수 기록 (사용유무 판별)';