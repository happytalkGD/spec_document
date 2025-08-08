CREATE TABLE `board_files` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT 'id',
  `board_id` int NOT NULL COMMENT '게시물번호',
  `type` varchar(20) DEFAULT NULL COMMENT '리플에서 첨부할때 reply라고 선언',
  `original_name` varchar(128) NOT NULL COMMENT '원본 파일명',
  `file_name` varchar(128) NOT NULL COMMENT '파일명',
  `file_type` varchar(20) NOT NULL COMMENT '파일타입',
  `order_by` int NOT NULL DEFAULT '1' COMMENT '파일순서',
  `reg_date` datetime NOT NULL COMMENT '등록일',
  PRIMARY KEY (`id`),
  KEY `fk_board_files_board1` (`board_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='첨부파일';