CREATE TABLE `template_log` (
  `id` int NOT NULL AUTO_INCREMENT,
  `site_id` bigint unsigned NOT NULL COMMENT '사이트번호',
  `customer_id` int NOT NULL COMMENT '고객번호',
  `counselor_id` int NOT NULL COMMENT '상담원번호',
  `template_id` int NOT NULL COMMENT '템플릿번호',
  `question` text NOT NULL COMMENT '질문',
  `answer` text NOT NULL COMMENT '답변',
  `reg_date` datetime DEFAULT NULL COMMENT '등록일',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=30465963 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8 COMMENT='템플릿 로그';