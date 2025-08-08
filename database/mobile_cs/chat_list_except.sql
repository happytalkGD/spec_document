CREATE TABLE `chat_list_except` (
  `id` int unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
  `chat_list_id` char(30) NOT NULL DEFAULT '' COMMENT '상담방 id',
  `auto_end_except` char(1) NOT NULL DEFAULT '' COMMENT '자동방종료 예외 여부(Y/N)',
  `counselor_id` int NOT NULL COMMENT '등록 상담원',
  `reg_date` datetime NOT NULL COMMENT '등록일(수정일)',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_chat_list_id` (`chat_list_id`),
  KEY `idx_auto_end_except` (`auto_end_except`),
  KEY `idx_chat_list_id_auto_end` (`chat_list_id`,`auto_end_except`)
) ENGINE=InnoDB AUTO_INCREMENT=4727626 DEFAULT CHARSET=utf8mb3;