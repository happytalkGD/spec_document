CREATE TABLE `cafe24_pkg_calc_history` (
  `id` int NOT NULL AUTO_INCREMENT,
  `api_id` int NOT NULL COMMENT '관련API 호출이력',
  `user_id` varchar(50) NOT NULL COMMENT '콤마로 분리된 user_id 리스트',
  `start_date` varchar(10) DEFAULT NULL COMMENT '서비스 사용 종료 일자 (yyyy-mm-dd 형식)',
  `end_date` varchar(10) DEFAULT NULL COMMENT '서비스 사용 종료 일자 (yyyy-mm-dd 형식)',
  `usage_status` char(1) DEFAULT 'Y' COMMENT '생성시점 사용여부',
  `basic_price` int DEFAULT '0' COMMENT '생성시점 기본가격',
  `brief_desc` varchar(100) DEFAULT '' COMMENT '생성시점 계산 설명',
  `extra_price` int DEFAULT '0' COMMENT '생성시점 추가가격',
  `etc_desc` varchar(100) DEFAULT NULL,
  `reg_date` datetime NOT NULL COMMENT '호출된 일시',
  PRIMARY KEY (`id`),
  KEY `idx_reg_date` (`reg_date`),
  KEY `idx_start_date` (`start_date`),
  KEY `idx_end_date` (`end_date`)
) ENGINE=InnoDB AUTO_INCREMENT=182 DEFAULT CHARSET=utf8mb3 COMMENT='카페24 패키지사용량 API 정산계산응답 이력';