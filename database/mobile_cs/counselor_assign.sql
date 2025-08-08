CREATE TABLE `counselor_assign` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `pid` int DEFAULT '0' COMMENT '대분류번호(id). 대분류일경우 0',
  `site_id` bigint unsigned DEFAULT NULL COMMENT '사이트번호',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL COMMENT '분류명',
  `sort` tinyint DEFAULT '0' COMMENT '순서',
  `use` char(1) DEFAULT 'Y' COMMENT 'Y사용, N미사용',
  PRIMARY KEY (`id`),
  KEY `pid` (`pid`),
  KEY `ix_site_using` (`site_id`,`use`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=201372 DEFAULT CHARSET=utf8mb3 COMMENT='상담분류';