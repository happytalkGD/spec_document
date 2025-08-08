CREATE TABLE `fine_tuning_qna_reg` (
  `chat_list_id` char(30) NOT NULL DEFAULT '' COMMENT '방번호',
  PRIMARY KEY (`chat_list_id`),
  KEY `idx_chat_list_id` (`chat_list_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='AI 학습을 위한 데이터 실행 테이블';