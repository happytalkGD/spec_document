CREATE TABLE `issue` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(50) NOT NULL COMMENT '이슈 상황 요약',
  `site_id` bigint unsigned NOT NULL DEFAULT '0',
  `manager_id` int NOT NULL DEFAULT '0',
  `use_yn` char(1) NOT NULL DEFAULT 'N' COMMENT '이슈해제 N',
  `reg_date` datetime NOT NULL COMMENT '이슈등록일',
  `modify_date` datetime NOT NULL COMMENT '이슈해제일',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=62 DEFAULT CHARSET=utf8mb3 COMMENT='이슈관리 테이블';