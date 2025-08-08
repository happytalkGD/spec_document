CREATE TABLE `site_extra_btns` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `site_id` bigint NOT NULL,
  `extra_key` varchar(255) NOT NULL DEFAULT '' COMMENT '사용할 key',
  `btn_sort` tinyint DEFAULT '1' COMMENT '버튼 순서',
  `btn_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT '' COMMENT '버튼 명',
  `btn_url` varchar(255) DEFAULT '' COMMENT '버튼 액션 URL',
  `btn_url_mobile` varchar(255) DEFAULT '' COMMENT '버튼 액션 URL(mobile)',
  PRIMARY KEY (`id`),
  KEY `idx_site_id_extra_key` (`site_id`,`extra_key`)
) ENGINE=InnoDB AUTO_INCREMENT=2664 DEFAULT CHARSET=utf8mb3 COMMENT='자동메시지 버튼 정보';