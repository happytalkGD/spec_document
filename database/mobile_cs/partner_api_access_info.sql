CREATE TABLE `partner_api_access_info` (
  `seq_no` int unsigned NOT NULL AUTO_INCREMENT,
  `api_no` varchar(10) NOT NULL DEFAULT '' COMMENT 'API 등록 번호',
  `token` varchar(255) NOT NULL DEFAULT '' COMMENT '로그인 인증용 토큰',
  `api_url` varchar(255) NOT NULL DEFAULT '' COMMENT 'API URL',
  `api_method` varchar(8) NOT NULL DEFAULT '' COMMENT 'API METHOD : post , get',
  `request_data` text COMMENT 'API 호출시 전송 데이타',
  `map_checked` text COMMENT 'API 결과 트리중 사용할 정보 체크',
  `map_rename` text COMMENT '사용 체크 트리중 이름 변경 정보',
  `map_move_list` text COMMENT '트리 구조 이동 정보 리스트',
  `map_root` varchar(255) NOT NULL DEFAULT '' COMMENT '트리 root 설정 경로',
  `usr_map_root` char(3) NOT NULL DEFAULT 'NON' COMMENT 'root 경로 사용 옵션 : NON , DEF 기본 , USR 유저 설정',
  `required_path` varchar(255) NOT NULL DEFAULT '' COMMENT '필수 결과값',
  PRIMARY KEY (`seq_no`) USING BTREE,
  UNIQUE KEY `api_no` (`api_no`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3;