CREATE TABLE `help_desk_like` (
  `id` int unsigned NOT NULL AUTO_INCREMENT COMMENT '고유번호(자동)',
  `help_desk_id` int unsigned NOT NULL COMMENT '헬프데스크 문서(글) 번호',
  `client_id` char(32) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '고객 고유 ID',
  `status` tinyint(1) NOT NULL COMMENT '0 : view, 1 : like, 2: unlike',
  `reg_date` datetime NOT NULL COMMENT '등록일',
  `modify_date` datetime NOT NULL COMMENT '수정일',
  PRIMARY KEY (`id`),
  UNIQUE KEY `help_desk_id` (`help_desk_id`,`client_id`)
) ENGINE=InnoDB AUTO_INCREMENT=626423 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin COMMENT='헬프데스크 좋아요 싫어요';