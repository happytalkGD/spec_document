CREATE TABLE `chat_end_site_module` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `site_id` bigint NOT NULL COMMENT '사이트ID',
  `chat_list_id` char(30) DEFAULT NULL COMMENT '해피톡 PK(방번호)',
  `chat_end_data` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '방종료 데이터',
  `chat_end_api_data` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin COMMENT 'api전송 데이터',
  `userid` varchar(20) DEFAULT NULL COMMENT '상담사ID',
  `usernm` varchar(20) DEFAULT NULL COMMENT '상담사명',
  `reg_date` datetime DEFAULT NULL COMMENT '생성일자',
  `reg_update` datetime DEFAULT NULL COMMENT '수정 일자',
  PRIMARY KEY (`id`),
  KEY `index_chat_list_id` (`chat_list_id`)
) ENGINE=InnoDB AUTO_INCREMENT=1576530 DEFAULT CHARSET=utf8mb3 COMMENT='종료 모듈 상담 방 정보';