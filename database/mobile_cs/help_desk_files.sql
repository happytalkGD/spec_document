CREATE TABLE `help_desk_files` (
  `id` int unsigned NOT NULL AUTO_INCREMENT COMMENT '고유번호(자동)',
  `help_desk_id` int unsigned NOT NULL COMMENT '헬프데스크 문서(글) 번호',
  `original_name` varchar(128) COLLATE utf8mb4_bin NOT NULL COMMENT '원본 파일명',
  `file_name` varchar(128) COLLATE utf8mb4_bin NOT NULL COMMENT '파일명',
  `file_type` varchar(20) COLLATE utf8mb4_bin NOT NULL COMMENT '파일타입',
  `order_by` int NOT NULL DEFAULT '1' COMMENT '파일순서',
  `reg_date` datetime NOT NULL COMMENT '등록일',
  PRIMARY KEY (`id`),
  KEY `help_desk_id` (`help_desk_id`),
  CONSTRAINT `help_desk_files_ibfk_1` FOREIGN KEY (`help_desk_id`) REFERENCES `help_desk` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=1164 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin COMMENT='글헬프데스크 문서(글)의 파일 정보들';