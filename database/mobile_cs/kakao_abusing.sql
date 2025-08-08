CREATE TABLE `kakao_abusing` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `block_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '제재 웹훅 타입(SENDER: 발신프로필 차단, SENDER_GROUP: 그룹템플릿 발신프로필 제외, TEMPLATE: 알림톡 템플릿 차단, CHANNAL: 채널 제재, CHANNEL_MESSAGE: 채널 메시지 제재)',
  `restricted_at` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '제재 발생 일시(Y-m-d H:i:s)',
  `sender_key` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '제재 웹훅 타입(block_type)에 따라 다음의 의미를 가짐(SENDER: 차단된 발신프로필 키, SENDER_GROUP: 그룹템플릿에서 제외된 발신프로필 키, TEMPLATE(- sender_key_type S: 차단된 템플릿의 발신 프로필 키, sender_key_type: G: 차단된 템플릿의 발신프로필 그룹 키, CHANNEL/CHANNEL_MESSAGE: 해당 채널로 등록된 발신프로필 키))',
  `group_key` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '그룹 템플릿을 소유하고 있는 발신프로필 그룹 키',
  `sender_key_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'block_type 이 TEMPLATE 인 경우 사용(G: 그룹, S: 발신프로필)',
  `template_code` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'block_type 이 SENDER_GROUP, TEMPLATE 인 경우 사용(SENDER_GROUP: 그룹 템플릿 발신프로필 제외가 발생한 템플릿 코드, sender_key_type: S - 차단된 템플릿 코드 G - 차단된 그룹 템플릿 코드)',
  `channel_id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '카카오톡 채널 프로필 ID',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'DB 입력 시간',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='카카오 제재 웹훅 수신 데이터';