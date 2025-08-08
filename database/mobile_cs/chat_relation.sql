CREATE TABLE `chat_relation` (
  `id` int NOT NULL AUTO_INCREMENT,
  `chat_list_id` char(30) NOT NULL DEFAULT '',
  `counselor_id` int NOT NULL COMMENT '상대 상담원아이디',
  `type` char(4) NOT NULL DEFAULT '' COMMENT 'site type',
  `status` int NOT NULL DEFAULT '1' COMMENT '1진행, 2종료',
  `ing_status` char(1) NOT NULL DEFAULT '0' COMMENT '0답변확인-상담원, 1응답확인-협력업체 (상담원 기준)',
  `socket_room_id` char(30) NOT NULL COMMENT '소켓방번호',
  `end_status` char(1) NOT NULL DEFAULT '0' COMMENT '0 상담원(나), 1 요청상담원',
  `end_date` datetime NOT NULL COMMENT '상담종료일시',
  `push_userid` int NOT NULL COMMENT '푸시유저번호',
  PRIMARY KEY (`id`),
  KEY `chat_list_id` (`chat_list_id`),
  KEY `cid` (`counselor_id`)
) ENGINE=InnoDB AUTO_INCREMENT=251 DEFAULT CHARSET=utf8mb3 COMMENT='상담방 상대 상담원 번호';