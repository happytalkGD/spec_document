CREATE TABLE `counselor_direct_division` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `site_id` bigint NOT NULL COMMENT 'site id',
  `assign_id` int NOT NULL COMMENT '상담분류 대 카테고리 counselor_assign id',
  `manager_id` int NOT NULL DEFAULT '0' COMMENT '사용안함 - 매니저 users id 0 전체 임의 분배',
  `counselor_id` int NOT NULL DEFAULT '0' COMMENT '사용안함 - 상담원 users id 전체 임의 분배',
  `reg_date` datetime DEFAULT NULL COMMENT '등록일',
  PRIMARY KEY (`id`),
  UNIQUE KEY `site_id` (`site_id`,`assign_id`)
) ENGINE=InnoDB AUTO_INCREMENT=182 DEFAULT CHARSET=utf8mb3;