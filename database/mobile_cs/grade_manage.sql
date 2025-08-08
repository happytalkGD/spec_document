CREATE TABLE `grade_manage` (
  `site_id` bigint NOT NULL,
  `grade_num` int NOT NULL,
  `grade_name` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `grade_desc` varchar(200) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  `grade_img` varchar(200) DEFAULT NULL,
  `upd_date` datetime NOT NULL,
  `use_yn` char(1) NOT NULL DEFAULT 'Y',
  `grade_display` char(1) NOT NULL DEFAULT '0' COMMENT '노출 유형 설정 (0: 설정 안함, 1: 강조)',
  PRIMARY KEY (`site_id`,`grade_num`),
  KEY `idx_site_id_use_yn_grade_num` (`site_id`,`use_yn`,`grade_num`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='등급관리 테이블';