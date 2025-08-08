CREATE TABLE `site_channel_relation_sub_extra` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT COMMENT '단순 Primary Key. DB 레코드 식별 용이하게 하기 위한 필드. 실제로는 key, value 두개 필드로 데이터 저장, 조회',
  `shr_id` int unsigned NOT NULL COMMENT 'site_channel_relation.id 참조키',
  `extra_key` varchar(200) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '데이터 Key.',
  `extra_value` text COLLATE utf8mb4_bin COMMENT '데이터 Value',
  `upd_time` datetime(6) DEFAULT NULL COMMENT '최종 갱신 시간',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uni_scre_shrid_key_value` (`shr_id`,`extra_key`),
  CONSTRAINT `site_channel_relation_sub_extra_ibfk_1` FOREIGN KEY (`shr_id`) REFERENCES `site_channel_relation_sub` (`shr_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin COMMENT='채널 sub 추가 데이터';