CREATE TABLE `woowahan_room_limit_history` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `site_id` bigint unsigned NOT NULL COMMENT 'site id',
  `user_key` varchar(80) NOT NULL DEFAULT '' COMMENT '사용자 id',
  `limit_type` char(20) NOT NULL DEFAULT '' COMMENT 'time_over : 시간 만료 , direct : 바로 상담 시작 요청 , counselor : 상담원 배정 요청 실패',
  `limit_date` date NOT NULL COMMENT '기준 04:00분 기준으로 하루에 한번',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_limit` (`site_id`,`user_key`,`limit_type`,`limit_date`),
  KEY `site_id` (`site_id`)
) ENGINE=InnoDB AUTO_INCREMENT=311812 DEFAULT CHARSET=utf8mb3;