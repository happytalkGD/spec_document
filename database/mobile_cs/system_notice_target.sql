CREATE TABLE `system_notice_target` (
  `notice_id` int NOT NULL COMMENT '공지사항 혹은 팝업 아이디',
  `target` text NOT NULL COMMENT '노출 대상(json array)',
  `notice_type` tinyint(1) DEFAULT '2' COMMENT '1: 공지사항, 2: 안내팝업',
  UNIQUE KEY `system_notice_target_system_notice_id_unique` (`notice_id`,`notice_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='시스템 공지사항,팝업 노출 대상';