CREATE TABLE `ht_partner_admin` (
  `ad_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `ad_uid` varchar(30) NOT NULL DEFAULT '' COMMENT '아이디',
  `ad_password` varchar(255) NOT NULL DEFAULT '' COMMENT '비밀번호',
  `ad_name` varchar(100) NOT NULL DEFAULT '' COMMENT '이름',
  `ad_email` varchar(1000) NOT NULL DEFAULT '' COMMENT '이메일',
  `ad_tel` varchar(1000) DEFAULT NULL COMMENT '전화번호',
  `ad_reg_date` datetime DEFAULT NULL COMMENT '등록일',
  `ad_last_reg_date` datetime DEFAULT NULL COMMENT '수정일',
  `ad_last_login` datetime DEFAULT NULL COMMENT '마지막 로그인',
  `ad_status` char(1) NOT NULL DEFAULT 'Y' COMMENT '관리자 상태  Y : 접속 , N : 접속 금지',
  `partner_id` int DEFAULT '1' COMMENT '파트너업체 아이디(1 : happytalk , 2 : cafe24)',
  PRIMARY KEY (`ad_id`),
  UNIQUE KEY `ad_uid` (`ad_uid`),
  KEY `ad_uid_2` (`ad_uid`,`ad_status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;