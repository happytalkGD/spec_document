CREATE TABLE `daily_stat` (
  `id` int NOT NULL AUTO_INCREMENT,
  `site_id` bigint unsigned NOT NULL COMMENT '사이트 순번',
  `chat_wait_count` int DEFAULT NULL COMMENT '미접수 건 (status : 0)',
  `chat_noreply_count` int DEFAULT NULL,
  `gather_date` date NOT NULL COMMENT '수집일',
  `reg_date` datetime NOT NULL COMMENT '입력일',
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_id_date` (`gather_date`,`site_id`),
  KEY `index_site_id` (`site_id`),
  KEY `index_gather_date` (`gather_date`)
) ENGINE=InnoDB AUTO_INCREMENT=126194 DEFAULT CHARSET=utf8mb3 COMMENT='일별 통계';