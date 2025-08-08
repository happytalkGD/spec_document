CREATE TABLE `template_keyword` (
  `id` int NOT NULL AUTO_INCREMENT,
  `template_id` int NOT NULL COMMENT '템플릿번호',
  `keyword` varchar(100) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '키워드',
  `reg_date` datetime DEFAULT NULL COMMENT '등록일',
  PRIMARY KEY (`id`),
  KEY `template_id` (`template_id`)
) ENGINE=InnoDB AUTO_INCREMENT=676271 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin COMMENT='템플릿';