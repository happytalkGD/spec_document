CREATE TABLE `help_desk_tags` (
  `id` int unsigned NOT NULL AUTO_INCREMENT COMMENT '고유번호(자동)',
  `site_id` bigint unsigned NOT NULL COMMENT 'site_id',
  `help_desk_id` int unsigned NOT NULL COMMENT '헬프데스크 문서() 번호',
  `tag_name` varchar(50) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '태그',
  `reg_date` datetime DEFAULT NULL COMMENT '등록일',
  PRIMARY KEY (`id`),
  KEY `help_desk_id` (`help_desk_id`),
  KEY `hdt_sid_tname` (`site_id`,`tag_name`),
  CONSTRAINT `help_desk_tags_ibfk_1` FOREIGN KEY (`help_desk_id`) REFERENCES `help_desk` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=205959 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin COMMENT='헬프데스크 문서(글)의 태그 정들';