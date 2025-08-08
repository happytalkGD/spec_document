CREATE TABLE `response_alarm` (
  `id` int NOT NULL AUTO_INCREMENT,
  `chat_list_id` char(30) NOT NULL COMMENT '채팅방 번호',
  `counselor_id` int NOT NULL COMMENT '상담원 번호',
  `alarm_time` datetime DEFAULT NULL COMMENT '알람시간',
  PRIMARY KEY (`id`),
  KEY `chat_list_id` (`chat_list_id`),
  KEY `index_counselor_id_alarm_time` (`counselor_id`,`alarm_time`)
) ENGINE=InnoDB AUTO_INCREMENT=19640 DEFAULT CHARSET=utf8mb3 COMMENT='응답 알림';