CREATE TABLE `users_awesomebot` (
  `site_id` bigint NOT NULL,
  `member_id` varchar(255) NOT NULL COMMENT '어썸봇 member id',
  `default_bot` varchar(255) DEFAULT NULL COMMENT '대표 챗봇 id',
  `ibot_uuid` varchar(255) DEFAULT NULL,
  `multi_bot_config` text COMMENT '멀티봇(어썸봇) 설정 정보',
  PRIMARY KEY (`site_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;