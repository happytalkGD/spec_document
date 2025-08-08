CREATE TABLE `mbi_partner` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` char(20) NOT NULL COMMENT '제휴사 이름',
  `created_at` datetime NOT NULL COMMENT '생성일',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3 COMMENT='제휴사';