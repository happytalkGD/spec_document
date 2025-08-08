CREATE TABLE `counselor_chat_limit` (
  `counselor_id` int NOT NULL DEFAULT '0' COMMENT '상담원 일련번호',
  `site_id` bigint NOT NULL DEFAULT '0' COMMENT '사이트번호',
  `limit` int DEFAULT NULL COMMENT '최대 상담건수',
  PRIMARY KEY (`counselor_id`,`site_id`),
  KEY `Index_site_id` (`site_id`),
  KEY `Index_counselor_id` (`counselor_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='상담원 최대 상담 건수';