CREATE TABLE `survey_data` (
  `srid` bigint unsigned NOT NULL COMMENT 'mobile_cs.survey_result.id',
  `sid` int NOT NULL COMMENT 'survey_result.sid',
  `aid` int NOT NULL COMMENT 'survey_result.aid',
  `qid` int NOT NULL COMMENT 'survey.questions.id',
  `qcode` varchar(20) DEFAULT NULL COMMENT 'survey.questions.title',
  `type` varchar(3) NOT NULL DEFAULT 'L' COMMENT 'survey.questions.type',
  `zidx` tinyint unsigned NOT NULL DEFAULT '1' COMMENT 'survey.questions.question_order',
  `code` text COMMENT 'survey.survey_{sid}.{sid}X{gid}X{qid} value',
  `answer` text COMMENT 'survey.answers.{qid}, {code} value',
  `created` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '생성일자',
  PRIMARY KEY (`srid`,`sid`,`aid`,`zidx`),
  KEY `survay_data_IDX` (`created`,`qid`,`type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='시나리오 결과 데이터\nanswer이 있으면 고객 답변데이터';