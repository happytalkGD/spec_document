CREATE TABLE `board_tags` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '고유번호(자동)',
  `board_id` int NOT NULL COMMENT '게시물 번호',
  `type` varchar(20) DEFAULT NULL COMMENT '예 리플일 경우',
  `tag_name` varchar(50) DEFAULT NULL COMMENT '태그',
  `reg_date` datetime DEFAULT NULL COMMENT '등록일',
  PRIMARY KEY (`id`),
  KEY `fk_board_tags_board1` (`board_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='태그';