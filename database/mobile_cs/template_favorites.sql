CREATE TABLE `template_favorites` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `site_id` bigint NOT NULL COMMENT 'site id',
  `counselor_id` int NOT NULL COMMENT '상담원 id',
  `template_id` int NOT NULL COMMENT '템플릿 id',
  `order_num` int NOT NULL COMMENT '순서',
  `reg_date` datetime NOT NULL COMMENT '등록일',
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNI_TEP_COUNSELOR_ID` (`counselor_id`,`template_id`),
  KEY `IDX_COUNSELOR_ID` (`counselor_id`),
  KEY `idx_counselor_id_order` (`counselor_id`,`order_num`)
) ENGINE=InnoDB AUTO_INCREMENT=133016 DEFAULT CHARSET=utf8mb3;