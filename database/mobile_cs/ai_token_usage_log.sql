CREATE TABLE `ai_token_usage_log` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `site_id` bigint NOT NULL COMMENT '사이트 ID',
  `counselor_id` int NOT NULL COMMENT '상담사 ID',
  `feature` varchar(50) NOT NULL COMMENT '기능명 (예: chat_summary)',
  `prompt_tokens` int NOT NULL COMMENT 'LLM 입력 토큰 수',
  `completion_tokens` int NOT NULL COMMENT 'LLM 응답 토큰 수',
  `total_tokens` int NOT NULL COMMENT '총 사용된 토큰 수',
  `reference_id` varchar(100) DEFAULT NULL COMMENT '기능별 참조 ID (예: 대화 ID)',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '사용 시각',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2884 DEFAULT CHARSET=utf8mb3;