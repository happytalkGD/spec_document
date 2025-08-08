CREATE TABLE `site_calculate_collection` (
  `scp_date` date NOT NULL COMMENT '수집일 : 하루에 한번 해당 데이터를 수집한다.',
  `site_id` bigint NOT NULL COMMENT '사이트 아이디',
  `account_count` int NOT NULL COMMENT '과금 계정수 : 실제 설정된 허용 계정수를 기분으로 입력한다. 계산을 위해서는 해당 계정수에서 free_account_count 를 제외한다.',
  `free_account_count` int NOT NULL COMMENT '무료 계정수 : 무료 계정수를 기입한다. 실제 계산을 위해서 허용 계정수 에서 해당 무료 계정수를 뺀다.',
  `service_type` char(1) NOT NULL COMMENT '이용 상품 : 해당일의 이용상품.',
  `account_price` int NOT NULL DEFAULT '0' COMMENT '계정 단가 : 설정일 당시의 가격을 참조 (서비스 타입에 따른 가격정책을 따르며 site_calculate 에 명시 되어 있으면 해당 금액을 참조 한다.)',
  `kakao_price` int NOT NULL DEFAULT '100' COMMENT '카카오톡 단가 : 기본 금액은 100원 이며 site_calculate 에 명시 되어 있으면 해당 금액을 참조 한다.',
  `kakao_count` int NOT NULL DEFAULT '0' COMMENT '카카오톡 과금 갯수 : 해당일에 과금된 갯수를 별도로 명시한다. 해당 카운트를 기준으로 계산을 진행.',
  `calculate_day` date NOT NULL COMMENT '정산일 : 금일 지정된 과금일을 입력',
  `reg_datetime` varchar(45) DEFAULT NULL COMMENT '등록날짜',
  `upd_datetime` varchar(45) DEFAULT NULL COMMENT '업데이트날짜',
  PRIMARY KEY (`scp_date`,`site_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;