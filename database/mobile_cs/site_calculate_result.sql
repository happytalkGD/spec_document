CREATE TABLE `site_calculate_result` (
  `site_id` bigint NOT NULL,
  `calculate_day` date NOT NULL COMMENT '정산날짜',
  `use_account_start_date` date NOT NULL DEFAULT '0000-00-00' COMMENT '계정사용 비용 책정시간',
  `use_account_end_date` date NOT NULL COMMENT '계정사용 비용 책정시간',
  `use_channel_start_date` date NOT NULL COMMENT '채널사용 비용 책정날짜',
  `use_channel_end_date` date NOT NULL COMMENT '채널사용 비용 책정날짜',
  `bill_file` varchar(200) DEFAULT NULL COMMENT '파일명',
  `bill_detail_file` varchar(200) DEFAULT NULL,
  `bill_detail_create_datetime` datetime DEFAULT NULL,
  `bill_detail_is_mail_send` tinyint(1) DEFAULT '0',
  `send_mail_datetime` datetime DEFAULT NULL,
  `use_account` int DEFAULT '0' COMMENT '정산당시 사용 계정수',
  `free_account` int DEFAULT '0',
  `admin_id` int DEFAULT NULL COMMENT '처리자 / 메일 발송시 입력됨',
  `mail_users` text COMMENT '메일발송 사용자 내역',
  PRIMARY KEY (`site_id`,`calculate_day`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='정산 전용 테이블';