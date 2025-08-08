CREATE TABLE `surveys` (
  `sid` int NOT NULL COMMENT 'survey.surveys.sid',
  `owner_id` int NOT NULL COMMENT 'users_id',
  `title` varchar(200) NOT NULL DEFAULT '' COMMENT 'survey.surveys_languagesettings.surveyls_title',
  `description` text COMMENT 'survey.surveys_languagesettings.surveyls_description',
  `url` text COMMENT 'survey.surveys_languagesettings.surveyls_url',
  `datecreated` date NOT NULL COMMENT 'survey.surveys.datecreated',
  `created` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '생성일자',
  PRIMARY KEY (`sid`),
  KEY `surveys_IDX` (`owner_id`,`datecreated`,`created`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='시나리오 목록';