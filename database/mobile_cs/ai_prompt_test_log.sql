CREATE TABLE `ai_prompt_test_log` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '요약 고유 ID',
  `site_id` bigint NOT NULL COMMENT '사이트/테넌트 ID',
  `counselor_id` int NOT NULL COMMENT '상담사 ID',
  `llm_model` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '사용된 LLM 모델명 (예: gemini-2.0-flash)',
  `span_id` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'LLM 응답 추적용 Trace ID(UUID)',
  `prompt_tokens` int DEFAULT NULL COMMENT 'LLM 입력 토큰 수',
  `completion_tokens` int DEFAULT NULL COMMENT 'LLM 응답 토큰 수',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '생성 일시',
  `created_by` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '생성자 ID',
  PRIMARY KEY (`id`),
  KEY `idx_counselor` (`counselor_id`),
  KEY `idx_counselor_id_type_date` (`counselor_id`,`created_at`),
  KEY `idx_site_id` (`site_id`),
  KEY `idx_site_id_type_date` (`site_id`,`created_at`)
) ENGINE=InnoDB AUTO_INCREMENT=122 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='상담요약 샘플테스트 시도 저장';