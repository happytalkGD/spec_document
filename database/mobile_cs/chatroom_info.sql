CREATE TABLE `chatroom_info` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT 'id',
  `site_id` bigint NOT NULL COMMENT '사이트 ID',
  `info_key` varchar(45) NOT NULL COMMENT '고객정보 노출항목',
  `info_yn` char(1) NOT NULL DEFAULT 'N' COMMENT '설정유무',
  `reg_date` datetime NOT NULL COMMENT '적용일시',
  `reg_update` datetime NOT NULL COMMENT '수정일시',
  PRIMARY KEY (`id`),
  UNIQUE KEY `site_id_info_key` (`site_id`,`info_key`),
  KEY `idx_site_id_info_key` (`site_id`,`info_key`)
) ENGINE=InnoDB AUTO_INCREMENT=925 DEFAULT CHARSET=utf8mb3 COMMENT='상담방 노출 정보';