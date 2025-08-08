CREATE TABLE `auto_complete` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `site_id` bigint unsigned NOT NULL COMMENT 'site id',
  `type` tinyint(1) NOT NULL COMMENT '1:개인, 2:공용',
  `counselor_id` int NOT NULL COMMENT '상담원 id',
  `text` varchar(100) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '자동완성 문구',
  `reg_date` datetime DEFAULT NULL COMMENT '등록일',
  `udt_date` datetime DEFAULT NULL COMMENT '수정일',
  PRIMARY KEY (`id`),
  KEY `idx_site_id` (`site_id`),
  KEY `idx_type_counselor` (`site_id`,`type`,`counselor_id`),
  KEY `idx_counselor` (`site_id`,`counselor_id`)
) ENGINE=InnoDB AUTO_INCREMENT=72007 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;