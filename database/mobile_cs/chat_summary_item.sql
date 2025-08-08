CREATE TABLE `chat_summary_item` (
  `item_id` bigint NOT NULL AUTO_INCREMENT COMMENT '요약 항목 고유 ID',
  `summary_id` bigint NOT NULL COMMENT 'chat_summary 테이블의 summary_id 참조 (FK)',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '생성 일시',
  `user_request` text COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '사용자의 요청 또는 불만',
  `counselor_response` text COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '상담사의 응답 요약',
  `user_sentiment` varchar(1) COLLATE utf8mb4_unicode_ci DEFAULT 'U' COMMENT '사용자의 감정 분석 결과 (P:긍정/N:부정/U:중립)',
  `chat_id` bigint DEFAULT NULL COMMENT '관련된 채팅 ID ',
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '수정 일시',
  `created_by` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '생성자 ID',
  PRIMARY KEY (`item_id`),
  KEY `idx_sentiment` (`user_sentiment`),
  KEY `idx_summary_created` (`summary_id`,`created_at`),
  CONSTRAINT `chat_summary_item_ibfk_1` FOREIGN KEY (`summary_id`) REFERENCES `chat_summary` (`summary_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=853 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='상담 요약 항목 테이블 (in_session 전용)';