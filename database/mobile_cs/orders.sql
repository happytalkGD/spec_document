CREATE TABLE `orders` (
  `id` int NOT NULL AUTO_INCREMENT,
  `site_id` bigint unsigned NOT NULL COMMENT '사이트 번호',
  `type` char(2) NOT NULL DEFAULT '' COMMENT '0 최초입력, 1 갱신, 2 상담원수 업그레이드, 3 상담원수 다운그레이드',
  `price` int NOT NULL COMMENT '가격',
  `limit` int NOT NULL COMMENT '최대 상담원 수',
  `reg_date` datetime NOT NULL COMMENT '등록일',
  `start_date` date NOT NULL COMMENT '시작일',
  `end_date` date NOT NULL COMMENT '만료일',
  PRIMARY KEY (`id`),
  KEY `site_id` (`site_id`)
) ENGINE=InnoDB AUTO_INCREMENT=36880 DEFAULT CHARSET=utf8mb3 COMMENT='주문유형';