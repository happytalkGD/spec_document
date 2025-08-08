CREATE TABLE `policies` (
  `privacy` mediumtext COMMENT '개인정보 수집',
  `terms` mediumtext COMMENT '이용약관',
  `operation` mediumtext COMMENT '운영정책',
  `reg_date` datetime DEFAULT NULL,
  `content_type` varchar(40) NOT NULL COMMENT '약관 구분자 happytalk cafe24',
  `edit_date` datetime DEFAULT NULL COMMENT '수정시간',
  PRIMARY KEY (`content_type`),
  UNIQUE KEY `content_type_UNIQUE` (`content_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;