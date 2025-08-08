CREATE TABLE `chat_quota` (
  `id` int NOT NULL AUTO_INCREMENT,
  `chat_request_id` int NOT NULL COMMENT '상담요청 번호',
  `chat_list_id` char(30) NOT NULL DEFAULT '' COMMENT '연결된 채팅방 아이디',
  `counselor_id` int NOT NULL COMMENT '상담원 아이디',
  `quota_date` datetime NOT NULL COMMENT '할당일시',
  `quota_updated` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '마지막 수정일자',
  PRIMARY KEY (`id`),
  KEY `chat_request_id` (`chat_request_id`),
  KEY `chat_list_id` (`chat_list_id`),
  KEY `counselor_id` (`counselor_id`),
  KEY `quota_updated` (`quota_updated`),
  KEY `idx_counselor_updated` (`counselor_id`,`quota_updated`)
) ENGINE=InnoDB AUTO_INCREMENT=124996518 DEFAULT CHARSET=utf8mb3 COMMENT='상담 할당';