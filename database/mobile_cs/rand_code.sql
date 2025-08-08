CREATE TABLE `rand_code` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `type` char(1) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='랜덤 코드 생성 테이블';