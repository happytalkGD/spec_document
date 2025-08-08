CREATE TABLE `cafe24_pkg_join_check_api` (
  `id` int NOT NULL AUTO_INCREMENT,
  `service_code` varchar(50) NOT NULL DEFAULT '' COMMENT '카페24 패키지 서비스코드',
  `result_message` varchar(50) NOT NULL COMMENT '결과 메세지',
  `data_count` int DEFAULT '0' COMMENT '가입결과',
  `start_date` varchar(10) DEFAULT NULL COMMENT '조회조건 시작일자',
  `end_date` varchar(10) DEFAULT NULL COMMENT '조회조건 종료일자',
  `reg_date` datetime NOT NULL COMMENT '요청일시',
  PRIMARY KEY (`id`),
  KEY `idx_reg_date` (`reg_date`)
) ENGINE=InnoDB AUTO_INCREMENT=1699 DEFAULT CHARSET=utf8mb3 COMMENT='카페24 패키지 가입정보조회API 호출결과';