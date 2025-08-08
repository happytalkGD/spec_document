CREATE TABLE `woowahan_room_limit_cnt` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `site_id` bigint NOT NULL COMMENT 'site id',
  `limit_date` date NOT NULL COMMENT '등록일',
  `time_over_cnt` int unsigned NOT NULL DEFAULT '0' COMMENT '3시간 만료후 생긴 방 갯수',
  `direct_cnt` int unsigned NOT NULL DEFAULT '0' COMMENT '주문번호 , 주문일 없이 들어온 방갯수',
  `counselor_cnt` int unsigned NOT NULL DEFAULT '0' COMMENT '상담원 연결 안됨',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_limit_date` (`site_id`,`limit_date`)
) ENGINE=InnoDB AUTO_INCREMENT=309080 DEFAULT CHARSET=utf8mb3;