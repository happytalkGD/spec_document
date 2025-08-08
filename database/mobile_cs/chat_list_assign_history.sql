CREATE TABLE `chat_list_assign_history` (
  `id` int NOT NULL AUTO_INCREMENT,
  `chat_list_id` char(32) NOT NULL DEFAULT '' COMMENT 'chat_list_id',
  `consult_type` tinyint(1) NOT NULL DEFAULT '0' COMMENT '0 :  수동 , 1 : 자동',
  `counselor_id` int NOT NULL DEFAULT '0' COMMENT '상담원 id',
  `counselor_id_change_id` int NOT NULL DEFAULT '0' COMMENT '변경된 상담원 id',
  `contsult_contents` varchar(255) DEFAULT NULL COMMENT '변경된 내용',
  `reg_date` datetime NOT NULL COMMENT '변경일',
  PRIMARY KEY (`id`),
  KEY `IDX_CHAT_LIST_ID` (`chat_list_id`),
  KEY `IDX_REG_DATE` (`reg_date`)
) ENGINE=InnoDB AUTO_INCREMENT=7073057 DEFAULT CHARSET=utf8mb3;