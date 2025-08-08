CREATE TABLE `archive_log` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `site_id` bigint unsigned NOT NULL,
  `period_start` date NOT NULL COMMENT 'archive 시작일',
  `period_end` date NOT NULL COMMENT 'archive 종료일',
  `file_name` varchar(100) NOT NULL,
  `key` text NOT NULL COMMENT '작업내용',
  `start_date` datetime NOT NULL COMMENT 'A 작업시작일시',
  `end_date` datetime NOT NULL COMMENT 'A 작업완료일시',
  `send_date` datetime NOT NULL COMMENT 'email 발송일시',
  `eliminate_date` date NOT NULL COMMENT 'A 제거일',
  PRIMARY KEY (`id`),
  KEY `site_id` (`site_id`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb3;