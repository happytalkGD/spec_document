CREATE TABLE `chat_list_message_log` (
  `id` int NOT NULL AUTO_INCREMENT,
  `kind` varchar(15) NOT NULL COMMENT '종류 (replyNotiAuto:고객이탈 자동알림, replyNoti: 고객이탈 수동알림, indiTalk: 개별톡, indiMsg: 개별문자)',
  `talk_send_message_id` bigint NOT NULL COMMENT '메시지 id (biz_talk.talk_send_message.id)',
  `chat_list_id` char(30) NOT NULL COMMENT '채팅방 id (chat_list.id)',
  `chat_id` bigint DEFAULT NULL COMMENT '채팅 id (chat.id)',
  `send_status` int DEFAULT NULL COMMENT '전송 상태 (-2: 접수대기, -1: 에러, 0: 접수, 1: 전송준비, 2: 전송대기, 3: 전송중, 4: 전송취소, 9: 완료)',
  `reg_date` datetime NOT NULL COMMENT '등록일시',
  `upd_date` datetime DEFAULT NULL COMMENT '수정일시',
  PRIMARY KEY (`id`),
  KEY `chat_list_id` (`chat_list_id`),
  KEY `chat_id` (`chat_id`),
  KEY `send_status` (`send_status`),
  KEY `chat_list_id_send_status` (`chat_list_id`,`send_status`),
  KEY `talk_send_message` (`talk_send_message_id`) USING BTREE,
  KEY `send_type` (`kind`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=174085 DEFAULT CHARSET=utf8mb3 COMMENT='채팅방의 알림톡, 문자 전송내역';