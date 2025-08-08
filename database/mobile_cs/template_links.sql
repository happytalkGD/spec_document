CREATE TABLE `template_links` (
  `tpl_link_id` int unsigned NOT NULL AUTO_INCREMENT,
  `tpl_id` int DEFAULT '0' COMMENT 'template id',
  `tpl_btn_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '버튼 명',
  `tpl_btn_url` varchar(500) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '버튼 url',
  `tpl_btn_code` char(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '버튼 hidden',
  `tpl_url_blank` enum('Y','N') COLLATE utf8mb4_unicode_ci DEFAULT 'Y' COMMENT '새창 유무',
  PRIMARY KEY (`tpl_link_id`),
  KEY `tpl_id` (`tpl_id`)
) ENGINE=InnoDB AUTO_INCREMENT=39664 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;