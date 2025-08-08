CREATE TABLE `chat_list_task_opinion` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `site_id` bigint unsigned NOT NULL COMMENT 'site_id',
  `chat_list_id` char(30) COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'chat_list.id',
  `task_id` bigint NOT NULL COMMENT 'chat_list_task.id',
  `assist_id` bigint NOT NULL COMMENT 'chat_list_task_assist.id',
  `answer_type` varchar(50) COLLATE utf8mb4_general_ci NOT NULL COMMENT '답변 유형 (sentence:자연어 답변 | template: 템플릿 연결)',
  `answer` text COLLATE utf8mb4_general_ci COMMENT '답변',
  `knowledge_list` json DEFAULT NULL COMMENT '답변 생성에 이용된 지식 목록',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '생성 시간',
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '갱신 시간',
  PRIMARY KEY (`id`),
  KEY `ix_site_id` (`site_id`),
  KEY `ix_chat_list_id` (`chat_list_id`),
  KEY `ix_task_id` (`task_id`),
  KEY `ix_assist_id` (`assist_id`),
  KEY `ix_answer_type` (`answer_type`),
  KEY `ix_created_at` (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='상담사 AI Assistant 의견 접수';