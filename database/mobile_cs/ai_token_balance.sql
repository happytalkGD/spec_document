CREATE TABLE `ai_token_balance` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT 'AI 토큰 잔액 고유 ID',
  `site_id` bigint NOT NULL COMMENT '사이트 ID',
  `month` char(7) NOT NULL COMMENT 'YYYY-MM (월 기준)',
  `total_charged` int NOT NULL DEFAULT '0' COMMENT '이번 달 충전 토큰',
  `total_used` int NOT NULL DEFAULT '0' COMMENT '이번 달 사용 토큰',
  `current_balance` int NOT NULL DEFAULT '0' COMMENT '이번 달 남은 토큰',
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '수정 시각',
  `expires_at` date GENERATED ALWAYS AS (last_day((str_to_date(concat(`month`,_utf8mb3'-01'),_utf8mb4'%Y-%m-%d') + interval 1 month))) STORED COMMENT '토큰 사용 만료일 (다음달 말일)',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_site_month` (`site_id`,`month`),
  KEY `idx_expires_at` (`expires_at`),
  KEY `idx_site_expires_month` (`site_id`,`expires_at`,`month`)
) ENGINE=InnoDB AUTO_INCREMENT=512 DEFAULT CHARSET=utf8mb3;