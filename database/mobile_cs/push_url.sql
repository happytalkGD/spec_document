CREATE TABLE `push_url` (
  `site_id` bigint unsigned NOT NULL COMMENT '관리용 site_id',
  `url` varchar(200) NOT NULL DEFAULT '' COMMENT '카테고리명',
  `id` varchar(45) DEFAULT NULL COMMENT '영문카테고리명',
  `password` varchar(50) NOT NULL DEFAULT '' COMMENT '유형',
  PRIMARY KEY (`site_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='템플릿 카테고리';