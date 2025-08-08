CREATE TABLE `orders_reservation` (
  `id` int NOT NULL AUTO_INCREMENT,
  `site_id` bigint unsigned NOT NULL COMMENT '사이트 번호',
  `users_id` int NOT NULL COMMENT '결제한 유저번호',
  `from` char(5) NOT NULL DEFAULT '' COMMENT '기존 인원수',
  `to` char(5) NOT NULL COMMENT '변동 인원수',
  `price` int NOT NULL COMMENT '결제금액',
  `order_month` date NOT NULL COMMENT '적용 일',
  `reg_date` datetime NOT NULL COMMENT '등록일(결제일)',
  `is_delete` char(1) NOT NULL DEFAULT 'N' COMMENT '처리여부 N미처리 Y처리완료',
  PRIMARY KEY (`id`),
  KEY `site_id` (`site_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='상담원수 다운그레이드시 예약테이블\n\n16->14 다운시 다음달 결제일에 14명으로 수정. (현재는 16명)';