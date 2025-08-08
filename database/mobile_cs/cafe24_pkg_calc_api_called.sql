CREATE TABLE `cafe24_pkg_calc_api_called` (
  `id` int NOT NULL AUTO_INCREMENT,
  `service_code` varchar(50) NOT NULL DEFAULT '' COMMENT '카페24 패키지 서비스코드',
  `user_ids` varchar(2000) NOT NULL COMMENT '콤마로 분리된 user_id 리스트',
  `start_date` varchar(10) DEFAULT NULL COMMENT '서비스 사용 종료 일자 (yyyy-mm-dd 형식)',
  `end_date` varchar(10) DEFAULT NULL COMMENT '서비스 사용 종료 일자 (yyyy-mm-dd 형식)',
  `pay_type` char(1) DEFAULT 'R',
  `reg_date` datetime NOT NULL COMMENT '호출된 일시',
  PRIMARY KEY (`id`),
  KEY `idx_reg_date` (`reg_date`),
  KEY `idx_start_date` (`start_date`),
  KEY `idx_end_date` (`end_date`)
) ENGINE=InnoDB AUTO_INCREMENT=161 DEFAULT CHARSET=utf8mb3 COMMENT='카페24 패키지사용량 API호출된 이력';