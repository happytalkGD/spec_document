CREATE TABLE `fine_tuning` (
  `id` int NOT NULL AUTO_INCREMENT,
  `site_id` bigint unsigned NOT NULL COMMENT 'site_id',
  `counselor_id` int DEFAULT '0' COMMENT '상담원ID',
  `chat_list_id` char(30) DEFAULT NULL COMMENT '방번호',
  `question` text CHARACTER SET utf8mb4 COLLATE utf8mb4_bin COMMENT '질문',
  `answer` text CHARACTER SET utf8mb4 COLLATE utf8mb4_bin COMMENT '답변',
  `prompt` text CHARACTER SET utf8mb4 COLLATE utf8mb4_bin COMMENT 'AI질문',
  `completion` text CHARACTER SET utf8mb4 COLLATE utf8mb4_bin COMMENT 'AI답변',
  `keyword` text CHARACTER SET utf8mb4 COLLATE utf8mb4_bin COMMENT '키워드',
  `status` char(1) NOT NULL DEFAULT 'N' COMMENT '상태 (N:신규, R:대기, Y:완료, E:오류)',
  `reg_date` datetime NOT NULL COMMENT '등록일',
  `update_date` datetime DEFAULT NULL COMMENT '수정일',
  PRIMARY KEY (`id`),
  KEY `idx_site_id_status_reg_date` (`site_id`,`status`,`reg_date`),
  KEY `idx_site_id_reg_date` (`site_id`,`reg_date`),
  KEY `idx_chat_list_id` (`chat_list_id`),
  KEY `idx_chat_list_id_reg_date` (`chat_list_id`,`reg_date`)
) ENGINE=InnoDB AUTO_INCREMENT=9988 DEFAULT CHARSET=utf8mb3 COMMENT='AI 학습을 위한 데이터';