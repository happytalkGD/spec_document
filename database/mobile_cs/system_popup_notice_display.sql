CREATE TABLE `system_popup_notice_display` (
  `system_popup_notice_id` int unsigned NOT NULL DEFAULT '0' COMMENT '게시글 아이디',
  `partner_id` int unsigned NOT NULL DEFAULT '0' COMMENT '파트너 아이디',
  `is_display` char(1) DEFAULT 'T' COMMENT '노출 유무 (T, F)',
  `reg_datetime` datetime DEFAULT '0000-00-00 00:00:00',
  PRIMARY KEY (`system_popup_notice_id`,`partner_id`),
  UNIQUE KEY `system_popup_notice_display_UNIQUE` (`system_popup_notice_id`,`partner_id`),
  KEY `idx_is_display` (`is_display`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='팝업 게시판 파트너사 별 노출 유무';