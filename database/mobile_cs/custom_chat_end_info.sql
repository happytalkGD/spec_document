CREATE TABLE `custom_chat_end_info` (
  `chat_list_id` char(30) NOT NULL COMMENT '해피톡 상담이력 PK(방번호)',
  `cate1` varchar(20) DEFAULT NULL COMMENT '상담유형코드(대)',
  `cate2` varchar(20) DEFAULT NULL COMMENT '상담유형코드(중)',
  `cate3` varchar(20) DEFAULT NULL COMMENT '상담유형코드(소)',
  `cate4` varchar(20) DEFAULT NULL COMMENT '상담유형코드(세)',
  `cate_nm1` varchar(50) DEFAULT NULL COMMENT '상담유형명칭(대)',
  `cate_nm2` varchar(50) DEFAULT NULL COMMENT '상담유형명칭(중)',
  `cate_nm3` varchar(50) DEFAULT NULL COMMENT '상담유형명칭(소)',
  `cate_nm4` varchar(50) DEFAULT NULL COMMENT '상담유형명칭(세)',
  `description` text COMMENT '상담내역',
  `upd_user_id` int NOT NULL COMMENT '수정자',
  `upd_datetime` datetime NOT NULL,
  PRIMARY KEY (`chat_list_id`),
  KEY `index_chat_list_id` (`chat_list_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='custom 상담종료 정보';