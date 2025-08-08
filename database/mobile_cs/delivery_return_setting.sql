CREATE TABLE `delivery_return_setting` (
  `site_id` bigint unsigned NOT NULL COMMENT 'site id',
  `batch_yn` char(1) NOT NULL DEFAULT 'N' COMMENT '일괄 반품 처리 유무 Y:사용 N:미사용',
  `batch_day` char(1) NOT NULL DEFAULT '0' COMMENT '일괄 반품 처리 요일 0:매일 1:월 2:화 3:수 4:목 5:금 6:토 7:일',
  `batch_time` char(2) NOT NULL DEFAULT '0' COMMENT '일괄 반품 처리 시간 00~23',
  `return_days` tinyint(1) NOT NULL DEFAULT '30' COMMENT '자동 반품 접수 기간',
  `delivery_code` char(2) NOT NULL COMMENT '택배사코드 01:우체국 04:CJ대한통운 08:롯데',
  `credit_code` varchar(30) NOT NULL COMMENT '반품 신용 코드',
  `return_name` varchar(30) NOT NULL COMMENT '반품지명',
  `return_tel` varchar(1000) NOT NULL COMMENT '반품지 연락처',
  `return_zip` varchar(100) NOT NULL COMMENT '반품지 우편번호',
  `return_addr1` varchar(1000) NOT NULL COMMENT '반품지 주소1',
  `return_addr2` varchar(1000) NOT NULL COMMENT '반품지 주소2',
  PRIMARY KEY (`site_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='택배 자동 반품 설정';