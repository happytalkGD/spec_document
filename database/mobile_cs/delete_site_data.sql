CREATE TABLE `delete_site_data` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `site_id` bigint unsigned NOT NULL,
  `complete` char(1) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'N' COMMENT 'N(미완료), Y(완료)',
  `type` char(20) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '삭제 기준',
  `job_type` char(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'auto' COMMENT 'auto(자동), manual(수동)',
  `job_start_date` datetime DEFAULT NULL COMMENT '크론 시작 날짜',
  `job_end_date` datetime DEFAULT NULL COMMENT '크론 종료 날짜',
  `logs` text COLLATE utf8mb4_unicode_ci COMMENT 'json',
  PRIMARY KEY (`id`),
  KEY `index_site_id` (`site_id`),
  KEY `index_type` (`type`),
  KEY `index_job_type` (`job_type`),
  KEY `index_job_start_date` (`job_start_date`),
  KEY `index_job_end_date` (`job_end_date`),
  KEY `index_type_end_date` (`type`,`job_end_date`),
  KEY `index_search` (`site_id`,`type`,`job_start_date`,`job_end_date`)
) ENGINE=InnoDB AUTO_INCREMENT=516356 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='데이터 파기 기록';