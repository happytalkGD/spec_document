CREATE TABLE `login_page_manager` (
  `no` int NOT NULL AUTO_INCREMENT COMMENT '순번',
  `partner_id` int DEFAULT '1',
  `title` varchar(100) NOT NULL COMMENT '제목',
  `start_date` datetime NOT NULL COMMENT '시작일',
  `end_date` datetime NOT NULL COMMENT '종료일',
  `img_path` varchar(200) DEFAULT NULL COMMENT '이미지경로',
  `connect_url` varchar(255) DEFAULT '/' COMMENT '연결 url',
  `reg_date` datetime NOT NULL COMMENT '등록일자',
  `reg_person` varchar(45) NOT NULL COMMENT '등록자',
  `reg_person_id` varchar(45) NOT NULL COMMENT '등록자 아이디',
  `del_yn` char(1) NOT NULL DEFAULT 'N' COMMENT '삭제유무',
  PRIMARY KEY (`no`)
) ENGINE=InnoDB AUTO_INCREMENT=255 DEFAULT CHARSET=utf8mb3 COMMENT='로그인화면관리';