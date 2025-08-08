CREATE TABLE `chat_end_history` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '자동생성id',
  `chat_list_id` char(30) NOT NULL COMMENT '채팅방 id',
  `reg_user_id` int NOT NULL COMMENT '등록자',
  `reg_datetime` datetime NOT NULL COMMENT '등록시간',
  PRIMARY KEY (`id`),
  KEY `idx_chat_list_id` (`chat_list_id`),
  KEY `idx_user_id` (`reg_user_id`),
  KEY `idx_reg_datetime_chat_list_id` (`reg_datetime`,`chat_list_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11574261 DEFAULT CHARSET=latin1 COMMENT='채팅방 종료 히스토리';