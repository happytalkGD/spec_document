CREATE TABLE `user_autologin` (
  `key_id` char(32) COLLATE utf8mb3_bin NOT NULL DEFAULT '' COMMENT '고유키',
  `user_id` int NOT NULL DEFAULT '0' COMMENT 'users 테이블 id',
  `user_agent` varchar(150) COLLATE utf8mb3_bin NOT NULL DEFAULT '' COMMENT '접속브라우저정보',
  `last_ip` varchar(40) COLLATE utf8mb3_bin NOT NULL DEFAULT '' COMMENT '마지막 접속 ip',
  `last_login` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '마지막 로그인',
  PRIMARY KEY (`key_id`,`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='자동로그인';