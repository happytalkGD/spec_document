CREATE TABLE `site_logs_category_eng` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `src_name` varchar(100) DEFAULT NULL COMMENT '원 이름(한글)',
  `target_name` varchar(100) DEFAULT NULL COMMENT '변경할 이름(영문)',
  `use_yn` char(1) DEFAULT NULL COMMENT '사용여부',
  `desc` varchar(200) DEFAULT NULL COMMENT '설명',
  `reg_date` datetime DEFAULT NULL COMMENT '등록일자',
  PRIMARY KEY (`id`),
  KEY `idx_src_name` (`src_name`),
  KEY `idx_target_name` (`target_name`),
  KEY `idx_use_yn` (`use_yn`)
) ENGINE=InnoDB AUTO_INCREMENT=143 DEFAULT CHARSET=utf8mb3 COMMENT='통계지표 테이블';