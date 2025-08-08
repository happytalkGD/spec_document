CREATE TABLE `system_notice` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT 'id',
  `user_id` int NOT NULL COMMENT '유저번호',
  `subject` varchar(100) NOT NULL COMMENT '제목',
  `contents` text NOT NULL COMMENT '내용',
  `ip` varchar(15) NOT NULL COMMENT '작성자 ip 주소',
  `is_send` enum('Y','N') NOT NULL DEFAULT 'N' COMMENT '메일전송 여부',
  `is_delete` enum('Y','N') NOT NULL DEFAULT 'N' COMMENT '삭제 여부',
  `reg_date` datetime NOT NULL COMMENT '등록일',
  `modify_date` datetime NOT NULL COMMENT '수정일',
  `send_date` datetime NOT NULL COMMENT '메일전송일',
  `delete_date` datetime NOT NULL COMMENT '삭제일',
  `display_type` tinyint(1) DEFAULT '0' COMMENT '(0 : 모든 파트너사, 1 : 선택된 파트너사 board_display 참조)',
  `hit` int DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=452 DEFAULT CHARSET=utf8mb3 COMMENT='시스템 공지사항';