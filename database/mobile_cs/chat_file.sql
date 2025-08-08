CREATE TABLE `chat_file` (
  `id` int NOT NULL AUTO_INCREMENT,
  `users_id` int DEFAULT NULL,
  `chat_id` int NOT NULL COMMENT 'chat id',
  `file_name` varchar(150) NOT NULL COMMENT '파일경로, 이름',
  `media_type` varchar(10) DEFAULT '' COMMENT '파일타입',
  `reg_date` datetime DEFAULT NULL COMMENT '등록일',
  PRIMARY KEY (`id`),
  KEY `user_id` (`users_id`),
  KEY `chat_id` (`chat_id`)
) ENGINE=InnoDB AUTO_INCREMENT=26724096 DEFAULT CHARSET=utf8mb3 COMMENT='채팅중 전송한 파일';