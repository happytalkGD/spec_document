CREATE TABLE `chat_check` (
  `id` int NOT NULL AUTO_INCREMENT,
  `chat_list_id` char(30) NOT NULL DEFAULT '' COMMENT '연결된 채팅방 아이디',
  `counselor_id` int NOT NULL COMMENT '상담원 아이디',
  `check_type` char(1) NOT NULL COMMENT '요청종류 E: 상담원 변경, C: 내용 변경',
  `check_status` char(1) NOT NULL DEFAULT '0' COMMENT '진행상태 0: 요청, 1: 완료',
  `reg_date` datetime NOT NULL COMMENT '요청일시',
  `check_date` datetime NOT NULL COMMENT '처리일시',
  PRIMARY KEY (`id`),
  KEY `idx_cc.chat_list_id` (`chat_list_id`),
  KEY `idx_cc.counselor_id` (`counselor_id`),
  KEY `idx_cc.check_type` (`check_type`),
  KEY `idx_cc.check_status` (`check_status`)
) ENGINE=InnoDB AUTO_INCREMENT=2209637 DEFAULT CHARSET=utf8mb3 COMMENT='상담원이 매니저에게 \r\n상담원 변경요청, 상담내용 검토요청';