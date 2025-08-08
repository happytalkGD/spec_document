CREATE TABLE `cronjob_chatbot_webhook` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `status` char(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'WAIT' COMMENT 'FAIL: 실패 재수집 대상, DONE: 완료',
  `site_id` bigint unsigned NOT NULL DEFAULT '0' COMMENT 'site.id',
  `fail_log` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT '실패 로그',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '생성 시간',
  `updated_at` datetime DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP COMMENT '수정 시간',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `site_id` (`site_id`) USING BTREE,
  KEY `site_id_status` (`site_id`,`status`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='챗봇 관련 site 설정 webhook 전송 실패 시 재전송 cronjob 을 위한 테이블';