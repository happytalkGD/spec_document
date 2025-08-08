CREATE TABLE `chat_list_assist_cursor` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `chat_list_id` char(30) COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'chat_list.id',
  `chat_id` bigint NOT NULL COMMENT 'chat.id',
  `status` enum('wait','progress','error') COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'wait' COMMENT '처리 상태 (wait: 대기 / progress:처리중 / error: 오류)',
  `updated_at` datetime NOT NULL COMMENT '분석 시작 시간',
  PRIMARY KEY (`id`),
  UNIQUE KEY `ix_chat_list_id` (`chat_list_id`),
  KEY `ix_chat_id` (`chat_id`),
  KEY `ix_status` (`status`),
  KEY `ix_updated_at` (`updated_at`),
  KEY `ix_search` (`chat_list_id`,`status`,`updated_at`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=221973 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='AI가 분석한 상담방 메세지 커서';