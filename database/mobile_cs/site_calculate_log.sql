CREATE TABLE `site_calculate_log` (
  `id` int NOT NULL AUTO_INCREMENT,
  `site_id` bigint DEFAULT NULL,
  `type` varchar(20) DEFAULT NULL COMMENT '타입',
  `old_value` text COMMENT '-',
  `now_value` text COMMENT '-',
  `change_datetime` datetime NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1165 DEFAULT CHARSET=utf8mb3 COMMENT='정산 전용 테이블';