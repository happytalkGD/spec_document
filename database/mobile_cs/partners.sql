CREATE TABLE `partners` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `partner_name` varchar(127) NOT NULL DEFAULT '' COMMENT '파트너사명',
  `partner_trial_day` int unsigned NOT NULL DEFAULT '0' COMMENT 'trial 무료 기간',
  `partner_kakao_fee` int unsigned NOT NULL DEFAULT '0' COMMENT '카카오 무료 건수',
  `partner_R_price` int unsigned NOT NULL DEFAULT '0' COMMENT '파트너별 레귤러 가격',
  `partner_S_price` int unsigned NOT NULL DEFAULT '0' COMMENT '파트너별 스탠다드 가격',
  `partner_code` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb3 COMMENT='파트너사 정보';