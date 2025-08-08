CREATE TABLE `modified_memo` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `chat_list_id` char(30) COLLATE utf8mb4_general_ci NOT NULL COMMENT '상담방 ID (chat_list_id)',
  `memo_id` bigint NOT NULL COMMENT '메모 ID (chat.id)',
  `modified_at` datetime NOT NULL COMMENT '메모 수정 일시',
  `users_id` int NOT NULL COMMENT '메모 수정한 유저 ID (users.id)',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_memo_id` (`memo_id`),
  KEY `idx_chat_list` (`chat_list_id`,`memo_id`)
) ENGINE=InnoDB AUTO_INCREMENT=36977 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;