CREATE TABLE `site_webhook_subscription` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `site_id` bigint unsigned NOT NULL COMMENT 'site.id',
  `site_app_credential_id` int unsigned NOT NULL COMMENT 'site_app_credential.id',
  `event_group` char(20) NOT NULL COMMENT '이벤트 그룹',
  `receive_url` varchar(500) NOT NULL COMMENT '웹훅 수신 URL',
  `is_deleted` enum('Y','N') DEFAULT 'N' COMMENT '삭제여부',
  `updated_at` datetime DEFAULT NULL COMMENT '갱신일시',
  `created_at` datetime NOT NULL COMMENT '생성일시',
  PRIMARY KEY (`id`),
  KEY `idx_site_id` (`site_id`),
  KEY `idx_site_app_credential_id` (`site_app_credential_id`),
  KEY `idx_event_group` (`event_group`),
  KEY `idx_is_deleted` (`is_deleted`),
  KEY `idx_active_event` (`event_group`,`site_id`,`is_deleted`,`site_app_credential_id`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb3 COMMENT='이벤트 구독 요청';