CREATE TABLE `vote` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `site_id` bigint unsigned NOT NULL DEFAULT '0' COMMENT '사이트 번호',
  `chat_list_id` char(30) NOT NULL DEFAULT '0' COMMENT '상담방 번호',
  `customer_id` int unsigned NOT NULL DEFAULT '0' COMMENT '고객번호',
  `counselor_id` int unsigned NOT NULL DEFAULT '0' COMMENT '상담원번호',
  `score` int unsigned NOT NULL DEFAULT '5' COMMENT '별점1-5',
  `comment` varchar(255) NOT NULL,
  `reg_date` datetime NOT NULL COMMENT '등록일',
  `ym` int NOT NULL DEFAULT '0' COMMENT '1507',
  `ymd` int NOT NULL DEFAULT '0' COMMENT '150716',
  `action_type` varchar(10) DEFAULT NULL COMMENT '접속 사이트 구분(happytalk,kakao,naver)',
  PRIMARY KEY (`id`),
  KEY `site_id` (`site_id`),
  KEY `chat_list_id` (`chat_list_id`),
  KEY `ym` (`ym`),
  KEY `ymd` (`ymd`),
  KEY `reg_date` (`reg_date`)
) ENGINE=InnoDB AUTO_INCREMENT=3292212 DEFAULT CHARSET=utf8mb3 COMMENT='상담평가';