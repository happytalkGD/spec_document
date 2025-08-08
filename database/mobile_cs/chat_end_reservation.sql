CREATE TABLE `chat_end_reservation` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '고유ID',
  `site_id` bigint NOT NULL COMMENT '사이트 아이디',
  `chat_list_id` char(30) NOT NULL COMMENT '채팅방아이디',
  `reservation_datetime` datetime NOT NULL COMMENT '종료 예약 일시',
  `status` char(1) NOT NULL DEFAULT 'W' COMMENT '예약상태 W:대기,C:처리완료,F:처리실패',
  `reason` varchar(45) DEFAULT NULL COMMENT '이력사유',
  `reg_datetime` varchar(45) NOT NULL COMMENT '등록일시',
  `category_id` int NOT NULL COMMENT '대분류번호',
  `division_id` int NOT NULL COMMENT '중분류번호',
  `etc_assign` varchar(8) DEFAULT '' COMMENT '소분류내용',
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNIQUE` (`chat_list_id`,`status`,`reservation_datetime`,`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1973072 DEFAULT CHARSET=utf8mb3 COMMENT='상담종료예약';