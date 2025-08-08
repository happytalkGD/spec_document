CREATE TABLE `site_mbi_partner_relation` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `mbi_partner_id` int unsigned NOT NULL COMMENT 'mbi_partner.id',
  `site_id` bigint unsigned NOT NULL COMMENT 'site.id',
  `is_active` enum('Y','N') DEFAULT 'Y' COMMENT '연동 활성화 상태',
  `started_at` datetime NOT NULL COMMENT '연동 시작일시',
  `ended_at` datetime DEFAULT NULL COMMENT '연동 종료일시',
  PRIMARY KEY (`id`),
  KEY `idx_mbi_partner_id` (`mbi_partner_id`),
  KEY `idx_site_id` (`site_id`),
  KEY `idx_is_active` (`is_active`),
  KEY `idx_started_at` (`started_at`),
  KEY `idx_ended_at` (`ended_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='사이트와 제휴사 연동 정보';