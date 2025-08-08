CREATE TABLE `counselor_request` (
  `id` int NOT NULL AUTO_INCREMENT,
  `chat_list_id` char(30) DEFAULT NULL COMMENT '''상담방 번호''',
  `send_id` int DEFAULT NULL COMMENT '''요청한 상담원번호''',
  `receive_id` int DEFAULT NULL COMMENT '''요청받은 상담원번호''',
  `reg_date` datetime DEFAULT NULL COMMENT '''등록일''',
  PRIMARY KEY (`id`),
  KEY `chat_list_id` (`chat_list_id`),
  KEY `send_id` (`send_id`),
  KEY `receive_id` (`receive_id`)
) ENGINE=InnoDB AUTO_INCREMENT=244 DEFAULT CHARSET=utf8mb3 COMMENT='상담원이 상담원을 요청한 경우';