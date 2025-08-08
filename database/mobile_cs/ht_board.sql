CREATE TABLE `ht_board` (
  `bo_id` int unsigned NOT NULL AUTO_INCREMENT,
  `bo_notice` char(1) NOT NULL DEFAULT 'N' COMMENT '전체 공지사항',
  `bo_category` char(20) DEFAULT NULL COMMENT '카테고리',
  `bo_subject` varchar(255) DEFAULT NULL COMMENT '제목',
  `bo_contents` text COMMENT '내용',
  `bo_status` char(1) NOT NULL DEFAULT 'Y' COMMENT 'Y : 활성  , N : 비활성',
  `bo_datetime` datetime DEFAULT NULL COMMENT '등록일',
  `bo_hit_cnt` tinyint NOT NULL DEFAULT '0' COMMENT '조회 수',
  `bo_comment_cnt` tinyint NOT NULL DEFAULT '0' COMMENT '코멘트 수',
  `ad_id` int DEFAULT NULL,
  PRIMARY KEY (`bo_id`),
  KEY `bo_category` (`bo_category`,`bo_status`)
) ENGINE=InnoDB AUTO_INCREMENT=38 DEFAULT CHARSET=utf8mb3;