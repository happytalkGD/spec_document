CREATE TABLE `status_m` (
  `site_id` bigint unsigned NOT NULL DEFAULT '0',
  `manager_id` int unsigned NOT NULL DEFAULT '0',
  `ing_chat` int unsigned NOT NULL DEFAULT '0' COMMENT '진행중',
  `not_read` int unsigned NOT NULL DEFAULT '0' COMMENT '읽지않은 대화방',
  `timer` int unsigned NOT NULL DEFAULT '0' COMMENT '응대알람(사용하지 않음. 현재처럼 쿼리로 처리)',
  `date` date DEFAULT NULL,
  KEY `site_id` (`site_id`,`date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='매니저(탑매니저)용 상태 테이블';