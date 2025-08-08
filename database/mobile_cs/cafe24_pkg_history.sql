CREATE TABLE `cafe24_pkg_history` (
  `id` int NOT NULL AUTO_INCREMENT,
  `act_type` varchar(20) DEFAULT '히스토리형태',
  `user_id` varchar(50) NOT NULL DEFAULT '' COMMENT '카페24 패키지가입 userid',
  `package_name` varchar(50) NOT NULL COMMENT '상담원 아이디',
  `start_date` varchar(10) NOT NULL COMMENT '패키지 시작일자',
  `charge_date` varchar(10) DEFAULT NULL COMMENT '유료시작일자',
  `end_date` varchar(10) DEFAULT NULL COMMENT '패키지 종료일자',
  `user_status` varchar(10) DEFAULT 'Y' COMMENT '사용여부',
  `reg_date` datetime NOT NULL COMMENT '요청일시',
  PRIMARY KEY (`id`),
  KEY `idx_user_id` (`user_id`),
  KEY `idx_start_date` (`start_date`,`user_status`),
  KEY `idx_end_date` (`end_date`,`user_status`)
) ENGINE=InnoDB AUTO_INCREMENT=232 DEFAULT CHARSET=utf8mb3 COMMENT='카페24 패키지 가입정보 이력.  변경 혹은 신규시 데이터 추가됨';