CREATE TABLE `global_config` (
  `key` char(30) NOT NULL COMMENT 'config key',
  `value` text COMMENT 'config value',
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='공통 설정';