CREATE TABLE `tag_regist` (
  `tag_target` varchar(80) NOT NULL,
  `tag_type` char(1) NOT NULL DEFAULT '0' COMMENT 'C: 고객 , R: 채팅방',
  `tag_ids` text,
  `tag_nms` text CHARACTER SET utf8mb4 COLLATE utf8mb4_bin COMMENT '태그명칭',
  `reg_person` bigint NOT NULL,
  `reg_date` datetime NOT NULL,
  `upd_person` bigint NOT NULL,
  `upd_date` datetime NOT NULL,
  PRIMARY KEY (`tag_target`,`tag_type`),
  KEY `site_id` (`reg_person`,`tag_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='고객,상담방 태그 등록';