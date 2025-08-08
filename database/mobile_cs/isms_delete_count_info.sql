CREATE TABLE `isms_delete_count_info` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `site_id` bigint DEFAULT NULL COMMENT 'site_id',
  `target_table` varchar(30) DEFAULT '' COMMENT '삭제대상 테이블 명',
  `delete_count` int DEFAULT '0' COMMENT '삭제 count',
  `delete_start_date` datetime NOT NULL COMMENT '삭제 시작 일',
  `delete_end_date` datetime NOT NULL COMMENT '삭제 종료 일',
  `reg_date` datetime NOT NULL COMMENT '데이터 생성 일시',
  PRIMARY KEY (`id`),
  KEY `index_delete_date` (`delete_start_date`,`delete_end_date`),
  KEY `index_job_type` (`target_table`),
  KEY `index_reg_date` (`reg_date`),
  KEY `index_site_delete_date` (`site_id`,`delete_start_date`,`delete_end_date`),
  KEY `index_site_id` (`site_id`),
  KEY `index_site_reg_date` (`site_id`,`reg_date`),
  KEY `index_site_target` (`site_id`,`target_table`)
) ENGINE=InnoDB AUTO_INCREMENT=51858 DEFAULT CHARSET=utf8mb3 COMMENT='ISMS관련 테이블삭제 건수';