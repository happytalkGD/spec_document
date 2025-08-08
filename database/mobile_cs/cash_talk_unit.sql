CREATE TABLE `cash_talk_unit` (
  `site_id` bigint unsigned NOT NULL COMMENT '사이트 번호',
  `alim_talk` bigint unsigned NOT NULL DEFAULT '0' COMMENT '알림톡',
  `friend_talk_text` bigint unsigned NOT NULL DEFAULT '0' COMMENT '친구톡 텍스트',
  `friend_talk_image` bigint unsigned NOT NULL DEFAULT '0' COMMENT '친구톡 이미지',
  `friend_talk_wide` bigint unsigned NOT NULL DEFAULT '0' COMMENT '친구톡 와이드',
  `text_message_sms` bigint unsigned NOT NULL DEFAULT '0' COMMENT '문자 SMS',
  `text_message_lms` bigint unsigned NOT NULL DEFAULT '0' COMMENT '문자 LMS',
  `text_message_mms` bigint unsigned NOT NULL DEFAULT '0' COMMENT '문자 MMS',
  `comment` text COMMENT 'COMMENT',
  `reg_date` datetime DEFAULT NULL COMMENT '최초 등록 시간',
  `up_date` datetime DEFAULT NULL COMMENT '업데이트 시간',
  PRIMARY KEY (`site_id`),
  KEY `site_id` (`site_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='비즈톡 캐쉬 단가';