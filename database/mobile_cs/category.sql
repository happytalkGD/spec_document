CREATE TABLE `category` (
  `id` int NOT NULL AUTO_INCREMENT,
  `site_id` bigint unsigned NOT NULL COMMENT '관리용 site_id',
  `name` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '카테고리명',
  `en` varchar(45) DEFAULT NULL COMMENT '영문카테고리명',
  `type` varchar(1) NOT NULL COMMENT '유형 1일반, 2이슈',
  `order_num` int NOT NULL COMMENT '유형별 노출순서 1-99',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=26823 DEFAULT CHARSET=utf8mb3 COMMENT='템플릿 카테고리';