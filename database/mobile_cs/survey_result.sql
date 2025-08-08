CREATE TABLE `survey_result` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
  `sid` int NOT NULL COMMENT 'survey.surveys.sid',
  `aid` int NOT NULL COMMENT 'survey.survey_{sid}.id',
  `site_id` bigint NOT NULL COMMENT 'site_users_id.site_id',
  `user_id` int NOT NULL COMMENT 'site_users_id.t_users_id',
  `room_id` varchar(32) NOT NULL DEFAULT '' COMMENT 'chat_list.id',
  `uuid` varchar(80) NOT NULL DEFAULT '' COMMENT 'site_users_id.uuid',
  `site_uuid` varchar(255) NOT NULL DEFAULT '' COMMENT 'site_users_id.site_uid',
  `startdate` datetime NOT NULL COMMENT 'survey.survey_{sid}.startdate',
  `datestamp` datetime NOT NULL COMMENT 'survey.survey_{sid}.datestamp',
  `ipaddr` text COMMENT 'survey.survey_{sid}.ipaddr',
  `refurl` text COMMENT 'survey.survey_{sid}.refurl',
  `created` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '생성일자',
  PRIMARY KEY (`id`),
  KEY `survey_result_IDX` (`sid`,`aid`,`startdate`,`datestamp`),
  KEY `survey_result_IDX2` (`site_id`,`user_id`,`room_id`)
) ENGINE=InnoDB AUTO_INCREMENT=211469 DEFAULT CHARSET=utf8mb3 COMMENT='시나리오 결과';