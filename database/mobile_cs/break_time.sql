CREATE TABLE `break_time` (
  `id` int NOT NULL AUTO_INCREMENT,
  `site_id` bigint unsigned NOT NULL COMMENT '사이트 id',
  `manager_id` int NOT NULL COMMENT '매니저 id',
  `counselor_id` int NOT NULL COMMENT '상담원 id',
  `start_break_time` datetime NOT NULL COMMENT '휴식시작시간',
  `end_break_time` datetime NOT NULL COMMENT '휴식종료시간',
  `state` char(1) NOT NULL DEFAULT 'Y' COMMENT 'Y 휴식중, N 휴식종료',
  `type` char(1) NOT NULL DEFAULT 'R' COMMENT 'R 휴식시간, L 점심시간',
  PRIMARY KEY (`id`),
  KEY `site` (`site_id`),
  KEY `counselor` (`counselor_id`),
  KEY `start_break_time` (`start_break_time`),
  KEY `end_break_time` (`end_break_time`),
  KEY `break_time_state` (`state`)
) ENGINE=InnoDB AUTO_INCREMENT=2067684 DEFAULT CHARSET=utf8mb3 COMMENT='상담원 휴식시간';