CREATE TABLE `chat_quota_updated_microtime` (
  `chat_list_id` char(30) NOT NULL COMMENT '연결된 채팅방 아이디',
  `quota_updated_microtime` datetime(6) DEFAULT NULL COMMENT '마지막 수정일자',
  PRIMARY KEY (`chat_list_id`),
  KEY `index_datetime` (`chat_list_id`,`quota_updated_microtime`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='최종할당';