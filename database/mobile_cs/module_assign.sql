CREATE TABLE `module_assign` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `code` varchar(20) NOT NULL DEFAULT '0' COMMENT '분류코드',
  `p_code` varchar(20) DEFAULT NULL COMMENT '상위분류 코드. 대분류일경우 null',
  `name` varchar(100) NOT NULL DEFAULT '' COMMENT '분류명',
  `site_id` bigint unsigned NOT NULL COMMENT '사이트번호',
  `use` char(1) DEFAULT 'Y' COMMENT 'Y사용, N미사용',
  `reg_date` datetime NOT NULL COMMENT '등록일',
  `upd_date` datetime DEFAULT NULL COMMENT '수정일',
  PRIMARY KEY (`id`),
  KEY `p_code` (`p_code`,`site_id`,`use`),
  KEY `name` (`name`,`site_id`,`use`)
) ENGINE=InnoDB AUTO_INCREMENT=251 DEFAULT CHARSET=utf8mb3 COMMENT='모듈화 상담분류';