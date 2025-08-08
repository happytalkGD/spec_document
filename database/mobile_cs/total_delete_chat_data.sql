CREATE TABLE `total_delete_chat_data` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `job_type` varchar(20) DEFAULT '' COMMENT '작업 type (auto : 일별 cronjob 자동, manual: 기간별 작업 수동, dormant_auto : 휴면계정 데이터 삭제 자동, dormant_manual : 휴면계정 데이터 삭제 수동)',
  `total_logs` text COMMENT 'total delete site data json',
  `total_work_time` int DEFAULT '0' COMMENT 'total  작업 수행 시간(단위:초)',
  `delete_start_date` datetime DEFAULT NULL COMMENT '삭제 시작 일',
  `delete_end_date` datetime DEFAULT NULL COMMENT '삭제 종료 일',
  `reg_date` datetime DEFAULT NULL COMMENT '데이터 생성 일시',
  PRIMARY KEY (`id`),
  KEY `index_job_type` (`job_type`),
  KEY `index_reg_date` (`reg_date`),
  KEY `index_job_reg_date` (`job_type`,`reg_date`),
  KEY `index_job_delete_date` (`job_type`,`delete_start_date`,`delete_end_date`),
  KEY `index_delete_date` (`delete_start_date`,`delete_end_date`)
) ENGINE=InnoDB AUTO_INCREMENT=1318 DEFAULT CHARSET=utf8mb3 COMMENT='total chat 데이터 삭제 카운트';