CREATE TABLE `chat_list_task` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `chat_list_id` char(30) COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'chat_list.id',
  `task` text COLLATE utf8mb4_general_ci NOT NULL COMMENT '상담사가 수행해야 할 일',
  `request` text COLLATE utf8mb4_general_ci COMMENT '상세한 요청사항',
  `is_solve` tinyint(1) DEFAULT '0' COMMENT 'task의 해결 완료여부 (0: 미해결 / 1: 해결)',
  `status` tinyint NOT NULL DEFAULT '0' COMMENT '상태 (0: 답변 생성 준비 / 1: 답변 생성중 / 2: 답변 생성 완료 / 3: 답변 생성 실패)',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '생성 시간',
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '갱신 시간',
  PRIMARY KEY (`id`),
  KEY `ix_chat_list_id` (`chat_list_id`),
  KEY `ix_is_solve` (`is_solve`),
  KEY `ix_status` (`status`),
  KEY `ix_created_at` (`created_at`),
  KEY `ix_updated_at` (`updated_at`)
) ENGINE=InnoDB AUTO_INCREMENT=1202956 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='상담방에서 AI가 분석한 상담사 task';