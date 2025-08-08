-- MySQL dump 10.13  Distrib 8.0.41, for Linux (x86_64)
--
-- Host: localhost    Database: mobile_cs
-- ------------------------------------------------------
-- Server version	8.0.41

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `_cash_sms_new`
--

DROP TABLE IF EXISTS `_cash_sms_new`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `_cash_sms_new` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT COMMENT 'sms 과금 내역 번호',
  `site_id` bigint unsigned NOT NULL COMMENT '사이트 번호',
  `phone` varchar(1000) DEFAULT NULL COMMENT '수신번호',
  `uuid` varchar(80) DEFAULT NULL COMMENT '고객 uuid',
  `content` varchar(50) DEFAULT NULL COMMENT '사용 내역',
  `pay_type` char(1) DEFAULT NULL COMMENT '차감형태 1: 톡캐시(선불) 2: 톡캐시(후불)',
  `cash` bigint NOT NULL DEFAULT '0' COMMENT '톡캐시 차감금액',
  `status` char(1) DEFAULT 'W' COMMENT '상태(S: 완료, F: 실패)',
  `reg_date` datetime DEFAULT NULL COMMENT '기록일시',
  PRIMARY KEY (`id`),
  KEY `site_id` (`site_id`),
  KEY `reg_date` (`reg_date`),
  KEY `status` (`status`),
  KEY `phone` (`phone`),
  KEY `uuid` (`uuid`),
  KEY `cash_sms_site_id_reg_date` (`site_id`,`reg_date`)
) ENGINE=InnoDB AUTO_INCREMENT=732178 DEFAULT CHARSET=utf8mb3 COMMENT='sms 과금 내역';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `access_keys`
--

DROP TABLE IF EXISTS `access_keys`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `access_keys` (
  `id` int NOT NULL AUTO_INCREMENT,
  `users_id` int NOT NULL COMMENT '유저번호',
  `access_key` varchar(40) NOT NULL,
  `level` int NOT NULL,
  `ignore_limits` tinyint(1) NOT NULL DEFAULT '0',
  `is_private_key` tinyint(1) NOT NULL DEFAULT '0',
  `ip_addresses` text,
  `date_created` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `users_id` (`users_id`)
) ENGINE=InnoDB AUTO_INCREMENT=34234 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ai_prompt_test_example`
--

DROP TABLE IF EXISTS `ai_prompt_test_example`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ai_prompt_test_example` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `industry` varchar(100) NOT NULL COMMENT '업종 선택 (예: 커머스)',
  `title` varchar(255) NOT NULL COMMENT '프롬프트 제목 또는 구분용 이름',
  `messages` json NOT NULL COMMENT '상담 대화 메시지 배열',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ai_prompt_test_log`
--

DROP TABLE IF EXISTS `ai_prompt_test_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ai_prompt_test_log` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '요약 고유 ID',
  `site_id` bigint NOT NULL COMMENT '사이트/테넌트 ID',
  `counselor_id` int NOT NULL COMMENT '상담사 ID',
  `llm_model` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '사용된 LLM 모델명 (예: gemini-2.0-flash)',
  `span_id` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'LLM 응답 추적용 Trace ID(UUID)',
  `prompt_tokens` int DEFAULT NULL COMMENT 'LLM 입력 토큰 수',
  `completion_tokens` int DEFAULT NULL COMMENT 'LLM 응답 토큰 수',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '생성 일시',
  `created_by` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '생성자 ID',
  PRIMARY KEY (`id`),
  KEY `idx_counselor` (`counselor_id`),
  KEY `idx_counselor_id_type_date` (`counselor_id`,`created_at`),
  KEY `idx_site_id` (`site_id`),
  KEY `idx_site_id_type_date` (`site_id`,`created_at`)
) ENGINE=InnoDB AUTO_INCREMENT=122 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='상담요약 샘플테스트 시도 저장';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ai_token_balance`
--

DROP TABLE IF EXISTS `ai_token_balance`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ai_token_balance` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT 'AI 토큰 잔액 고유 ID',
  `site_id` bigint NOT NULL COMMENT '사이트 ID',
  `month` char(7) NOT NULL COMMENT 'YYYY-MM (월 기준)',
  `total_charged` int NOT NULL DEFAULT '0' COMMENT '이번 달 충전 토큰',
  `total_used` int NOT NULL DEFAULT '0' COMMENT '이번 달 사용 토큰',
  `current_balance` int NOT NULL DEFAULT '0' COMMENT '이번 달 남은 토큰',
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '수정 시각',
  `expires_at` date GENERATED ALWAYS AS (last_day((str_to_date(concat(`month`,_utf8mb3'-01'),_utf8mb4'%Y-%m-%d') + interval 1 month))) STORED COMMENT '토큰 사용 만료일 (다음달 말일)',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_site_month` (`site_id`,`month`),
  KEY `idx_expires_at` (`expires_at`),
  KEY `idx_site_expires_month` (`site_id`,`expires_at`,`month`)
) ENGINE=InnoDB AUTO_INCREMENT=512 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ai_token_plan`
--

DROP TABLE IF EXISTS `ai_token_plan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ai_token_plan` (
  `plan_id` bigint NOT NULL AUTO_INCREMENT COMMENT '요금제 ID',
  `name` varchar(50) NOT NULL COMMENT '요금제명',
  `monthly_charge_tokens` int NOT NULL COMMENT '월 충전 토큰 수',
  `description` varchar(255) DEFAULT NULL COMMENT '비고',
  `use_yn` char(1) NOT NULL DEFAULT 'Y' COMMENT '사용 여부(Y/N)',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '생성일',
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '수정일',
  PRIMARY KEY (`plan_id`),
  UNIQUE KEY `uq_ai_token_plan_name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3 COMMENT='AI 토큰 충전 플랜';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ai_token_transaction_log`
--

DROP TABLE IF EXISTS `ai_token_transaction_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ai_token_transaction_log` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `site_id` bigint NOT NULL COMMENT '사이트 ID',
  `counselor_id` int NOT NULL COMMENT '상담사 ID',
  `transaction_type` varchar(1) NOT NULL COMMENT 'I=최초충전, M=정기충전, C=충전, U=차감, A=조정',
  `tokens` int NOT NULL COMMENT '토큰 수 (USE는 음수 가능)',
  `balance_after` int NOT NULL COMMENT '거래 후 잔액',
  `reference_table` varchar(100) DEFAULT NULL COMMENT '연결된 원본 테이블명 (예: chat_summary)',
  `reference_id` bigint DEFAULT NULL COMMENT '연결된 원본 테이블의 PK',
  `description` varchar(255) DEFAULT NULL COMMENT '설명 또는 사유',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '생성 시각',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3395 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ai_token_usage_log`
--

DROP TABLE IF EXISTS `ai_token_usage_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ai_token_usage_log` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `site_id` bigint NOT NULL COMMENT '사이트 ID',
  `counselor_id` int NOT NULL COMMENT '상담사 ID',
  `feature` varchar(50) NOT NULL COMMENT '기능명 (예: chat_summary)',
  `prompt_tokens` int NOT NULL COMMENT 'LLM 입력 토큰 수',
  `completion_tokens` int NOT NULL COMMENT 'LLM 응답 토큰 수',
  `total_tokens` int NOT NULL COMMENT '총 사용된 토큰 수',
  `reference_id` varchar(100) DEFAULT NULL COMMENT '기능별 참조 ID (예: 대화 ID)',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '사용 시각',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2884 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `archive_log`
--

DROP TABLE IF EXISTS `archive_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `archive_log` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `site_id` bigint unsigned NOT NULL,
  `period_start` date NOT NULL COMMENT 'archive 시작일',
  `period_end` date NOT NULL COMMENT 'archive 종료일',
  `file_name` varchar(100) NOT NULL,
  `key` text NOT NULL COMMENT '작업내용',
  `start_date` datetime NOT NULL COMMENT 'A 작업시작일시',
  `end_date` datetime NOT NULL COMMENT 'A 작업완료일시',
  `send_date` datetime NOT NULL COMMENT 'email 발송일시',
  `eliminate_date` date NOT NULL COMMENT 'A 제거일',
  PRIMARY KEY (`id`),
  KEY `site_id` (`site_id`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `archive_site`
--

DROP TABLE IF EXISTS `archive_site`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `archive_site` (
  `idx` int unsigned NOT NULL AUTO_INCREMENT,
  `site_id` bigint NOT NULL COMMENT 'site id',
  `log_dir` varchar(20) COLLATE utf8mb3_unicode_ci NOT NULL COMMENT '계정(폴더명)',
  `site_ip` text COLLATE utf8mb3_unicode_ci NOT NULL COMMENT '고객사 허용ip',
  `archive_use` char(1) COLLATE utf8mb3_unicode_ci NOT NULL DEFAULT 'N' COMMENT '아카이브 사용여부',
  `privacy_use` char(1) COLLATE utf8mb3_unicode_ci NOT NULL DEFAULT 'N' COMMENT '개인정보 포함 유무 Y, N',
  `chat_encrypt_use` char(1) COLLATE utf8mb3_unicode_ci NOT NULL DEFAULT 'Y' COMMENT '채팅 개인정보 암호화 유무 Y, N',
  `manual_use` char(1) COLLATE utf8mb3_unicode_ci NOT NULL DEFAULT 'N' COMMENT '삭제여부',
  `start_date` varchar(10) COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT '수동생성 시작 일',
  `end_date` varchar(10) COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT '수동생성 종료 일',
  `manual_reg_date` datetime DEFAULT NULL COMMENT '수동적용생성일',
  `archive_contents` text COLLATE utf8mb3_unicode_ci COMMENT '기타 comment',
  `site_delete` char(1) COLLATE utf8mb3_unicode_ci NOT NULL DEFAULT 'N' COMMENT '삭제여부',
  `archive_ver` char(2) COLLATE utf8mb3_unicode_ci NOT NULL DEFAULT 'V2' COMMENT '아카이브 버전',
  `user_id` varchar(20) COLLATE utf8mb3_unicode_ci NOT NULL COMMENT '생성자',
  `reg_date` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '생성일',
  `modify_date` datetime DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP COMMENT '수정일',
  PRIMARY KEY (`idx`),
  UNIQUE KEY `idx_archive_log_dir` (`log_dir`),
  UNIQUE KEY `site_id_UNIQUE` (`site_id`),
  KEY `idx_archive_use` (`archive_use`),
  KEY `idx_archive_privacy_use` (`privacy_use`),
  KEY `idx_archive_search_site_id` (`site_id`,`archive_use`),
  KEY `idx_archive_search_site_id_privacy` (`site_id`,`archive_use`,`privacy_use`),
  KEY `idx_archive_reg_date` (`reg_date`)
) ENGINE=InnoDB AUTO_INCREMENT=59 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `assign_logs`
--

DROP TABLE IF EXISTS `assign_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `assign_logs` (
  `id` int NOT NULL AUTO_INCREMENT,
  `site_id` bigint unsigned NOT NULL,
  `old_category_id` int DEFAULT NULL,
  `old_division_id` int DEFAULT NULL,
  `new_category_id` int DEFAULT NULL,
  `new_division_id` int DEFAULT NULL,
  `server` text,
  `agent` text,
  `log_date` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `site_id` (`site_id`),
  KEY `old_category_id` (`old_category_id`),
  KEY `old_division_id` (`old_division_id`),
  KEY `new_category_id` (`new_category_id`),
  KEY `new_division_id` (`new_division_id`)
) ENGINE=InnoDB AUTO_INCREMENT=10560131 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `auto_complete`
--

DROP TABLE IF EXISTS `auto_complete`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `auto_complete` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `site_id` bigint unsigned NOT NULL COMMENT 'site id',
  `type` tinyint(1) NOT NULL COMMENT '1:개인, 2:공용',
  `counselor_id` int NOT NULL COMMENT '상담원 id',
  `text` varchar(100) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '자동완성 문구',
  `reg_date` datetime DEFAULT NULL COMMENT '등록일',
  `udt_date` datetime DEFAULT NULL COMMENT '수정일',
  PRIMARY KEY (`id`),
  KEY `idx_site_id` (`site_id`),
  KEY `idx_type_counselor` (`site_id`,`type`,`counselor_id`),
  KEY `idx_counselor` (`site_id`,`counselor_id`)
) ENGINE=InnoDB AUTO_INCREMENT=72007 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `awesomebot_time_setting`
--

DROP TABLE IF EXISTS `awesomebot_time_setting`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `awesomebot_time_setting` (
  `site_id` bigint NOT NULL,
  `ats_default` tinyint(1) DEFAULT '0' COMMENT '0 : 항시 챗봇 응대 , 1 : 일별 응대 설정',
  `ats_week_time` tinyint(1) DEFAULT '3' COMMENT '평일, 3: 항상 사용, 4: 미사용, 5: 근무시간 내, 6: 근무시간 외',
  `ats_week_btn_counselor` tinyint(1) DEFAULT '3' COMMENT '평일, 3: 항상 사용, 4: 미사용, 5: 근무시간 내, 6: 근무시간 외',
  `ats_saturday_time` tinyint(1) DEFAULT '3' COMMENT '토, 3: 항상 사용, 4: 미사용, 5: 근무시간 내, 6: 근무시간 외',
  `ats_saturday_btn_counselor` tinyint(1) DEFAULT '3' COMMENT '토, 3: 항상 사용, 4: 미사용, 5: 근무시간 내, 6: 근무시간 외',
  `ats_sunday_time` tinyint(1) DEFAULT '3' COMMENT '일, 3: 항상 사용, 4: 미사용, 5: 근무시간 내, 6: 근무시간 외',
  `ats_sunday_btn_counselor` tinyint(1) DEFAULT '3' COMMENT '일, 3: 항상 사용, 4: 미사용, 5: 근무시간 내, 6: 근무시간 외',
  `ats_reg_date` datetime DEFAULT NULL COMMENT '등록일',
  `ats_up_reg_date` datetime DEFAULT NULL COMMENT '수정일',
  PRIMARY KEY (`site_id`),
  KEY `ats_reg_date` (`ats_reg_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `block_user_list`
--

DROP TABLE IF EXISTS `block_user_list`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `block_user_list` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT 'id',
  `status` char(5) COLLATE utf8mb3_bin NOT NULL DEFAULT 'Y' COMMENT '''Y : 차단, N : 차단해제''',
  `out_api` tinyint NOT NULL DEFAULT '0' COMMENT '1: 네이버, 2: 카카오',
  `block_uuid` varchar(80) COLLATE utf8mb3_bin NOT NULL COMMENT '차단 uuid',
  `block_room_id` char(30) COLLATE utf8mb3_bin NOT NULL COMMENT '차단 roomid',
  `block_site_id` bigint unsigned NOT NULL COMMENT '사이트 id',
  `counselor_name` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '차단한 상담원 명',
  `counselor_id` int NOT NULL COMMENT '차단한 상담원 id',
  `customer_id` int NOT NULL COMMENT '차단된 고객id',
  `chat_history_count` int NOT NULL COMMENT '총 상담이력 건수',
  `content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_bin,
  `block_user_name` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `block_user_phone` varchar(1000) COLLATE utf8mb3_bin NOT NULL,
  `block_user_email` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `block_user_content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `reg_date` datetime DEFAULT NULL COMMENT '차단일자',
  `reg_update` datetime DEFAULT NULL COMMENT '상태값 수정 행위일자',
  `update_counselor_id` int DEFAULT NULL COMMENT '상태값 수정한 행위자 id',
  `update_counselor_name` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL COMMENT '상태값 수정한 행위자 명',
  `block_try_count` bigint NOT NULL DEFAULT '0' COMMENT '차단사용자 접속 시도 횟수',
  PRIMARY KEY (`id`),
  KEY `idx_block_uuid` (`block_uuid`),
  KEY `idx_block_roomid` (`block_room_id`),
  KEY `idx_reg_date` (`reg_date`),
  KEY `idx_update` (`reg_update`),
  KEY `idx_block_site_id` (`block_site_id`)
) ENGINE=InnoDB AUTO_INCREMENT=8927 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='차단 고객 리스트';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `board`
--

DROP TABLE IF EXISTS `board`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `board` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT 'id',
  `user_id` int NOT NULL COMMENT '유저번호',
  `table_id` tinyint NOT NULL COMMENT '게시판 번호',
  `board_pid` int NOT NULL COMMENT '게시물 실제번호',
  `site_id` bigint unsigned NOT NULL COMMENT 'site_id',
  `user_name` varchar(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '작성자 이름',
  `reg_date` datetime NOT NULL COMMENT '등록일',
  `modify_date` datetime NOT NULL COMMENT '수정일',
  `is_notice` enum('Y','N') NOT NULL DEFAULT 'N' COMMENT '공지글 여부',
  `is_secret` enum('Y','N') NOT NULL DEFAULT 'N' COMMENT '비밀글 여부',
  `subject` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '제목',
  `general_setting` text NOT NULL COMMENT '각종 설정',
  `contents` text CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '내용',
  `files_count` int NOT NULL DEFAULT '0' COMMENT '첨부파일 개수',
  `download_count` int NOT NULL COMMENT '다운로드 수',
  `scrap_count` int NOT NULL COMMENT '스크랩수',
  `hit` int NOT NULL DEFAULT '0' COMMENT '조회수',
  `comment_count` int NOT NULL DEFAULT '0' COMMENT '댓글 수',
  `reply_count` int NOT NULL DEFAULT '0' COMMENT '리플수',
  `voted_count` int NOT NULL DEFAULT '0' COMMENT '추천수',
  `blamed_count` int NOT NULL DEFAULT '0' COMMENT '신고수',
  `ip` varchar(15) NOT NULL COMMENT '작성자 ip 주소',
  `is_list` enum('Y','N') NOT NULL DEFAULT 'Y' COMMENT '리스트 표시',
  `is_delete` enum('Y','N') NOT NULL DEFAULT 'N' COMMENT '삭제 여부',
  `password` varchar(20) DEFAULT NULL COMMENT '로그인시 비밀글의 비밀번호, 비회원은 작성시 비밀번호',
  `reply_order` tinyint NOT NULL COMMENT '답글 순서',
  PRIMARY KEY (`id`),
  KEY `fk_board_users1` (`user_id`),
  KEY `is_delete` (`is_delete`),
  KEY `user_name` (`user_name`),
  KEY `b_site_id` (`site_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2310 DEFAULT CHARSET=utf8mb3 COMMENT='게시판 원글, 답글';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `board_comments`
--

DROP TABLE IF EXISTS `board_comments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `board_comments` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT 'id',
  `board_id` int NOT NULL COMMENT '원 게시물 번호',
  `comment_id` int NOT NULL COMMENT '댓글 번호',
  `user_no` int NOT NULL COMMENT '사용자 번호-users테이블',
  `user_id` varchar(50) NOT NULL COMMENT '사용자 아이디',
  `user_name` varchar(10) NOT NULL COMMENT '작성자 이름',
  `reg_date` datetime NOT NULL COMMENT '등록일',
  `modify_date` datetime NOT NULL COMMENT '수정일',
  `is_secret` enum('Y','N') NOT NULL DEFAULT 'N' COMMENT '비밀글 여부',
  `contents` text NOT NULL COMMENT '내용',
  `files_count` int NOT NULL DEFAULT '0' COMMENT '첨부파일 개수',
  `download_count` int NOT NULL DEFAULT '0' COMMENT '다운로드 수',
  `scrap_count` int NOT NULL DEFAULT '0' COMMENT '스크랩수',
  `comment_count` int NOT NULL DEFAULT '0' COMMENT '추천수',
  `ip` varchar(15) NOT NULL COMMENT '작성자 ip 주소',
  `is_list` enum('Y','N') NOT NULL DEFAULT 'Y' COMMENT '리스트 표시여부',
  `is_delete` enum('Y','N') NOT NULL DEFAULT 'N' COMMENT '삭제 여부',
  `password` varchar(20) DEFAULT NULL COMMENT '로그인시 비밀글의 비밀번호, 비회원은 작성시 비밀번호',
  `comment_order` text NOT NULL COMMENT '댓글 정렬',
  PRIMARY KEY (`id`),
  KEY `is_delete` (`is_delete`),
  KEY `user_id` (`user_id`),
  KEY `user_name` (`user_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='게시판 댓글';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `board_files`
--

DROP TABLE IF EXISTS `board_files`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `board_files` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT 'id',
  `board_id` int NOT NULL COMMENT '게시물번호',
  `type` varchar(20) DEFAULT NULL COMMENT '리플에서 첨부할때 reply라고 선언',
  `original_name` varchar(128) NOT NULL COMMENT '원본 파일명',
  `file_name` varchar(128) NOT NULL COMMENT '파일명',
  `file_type` varchar(20) NOT NULL COMMENT '파일타입',
  `order_by` int NOT NULL DEFAULT '1' COMMENT '파일순서',
  `reg_date` datetime NOT NULL COMMENT '등록일',
  PRIMARY KEY (`id`),
  KEY `fk_board_files_board1` (`board_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='첨부파일';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `board_tags`
--

DROP TABLE IF EXISTS `board_tags`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `board_tags` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '고유번호(자동)',
  `board_id` int NOT NULL COMMENT '게시물 번호',
  `type` varchar(20) DEFAULT NULL COMMENT '예 리플일 경우',
  `tag_name` varchar(50) DEFAULT NULL COMMENT '태그',
  `reg_date` datetime DEFAULT NULL COMMENT '등록일',
  PRIMARY KEY (`id`),
  KEY `fk_board_tags_board1` (`board_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='태그';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `brand`
--

DROP TABLE IF EXISTS `brand`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `brand` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT 'id',
  `name` varchar(100) COLLATE utf8mb4_bin NOT NULL COMMENT '브랜드명',
  `reg_date` datetime NOT NULL COMMENT '생성일자',
  `modify_date` datetime DEFAULT NULL COMMENT '수정일자',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin COMMENT='브랜드';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `brand_counselor_relation`
--

DROP TABLE IF EXISTS `brand_counselor_relation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `brand_counselor_relation` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT 'id',
  `brand_id` int NOT NULL COMMENT 'brand.id',
  `source_site_id` bigint NOT NULL COMMENT '현재 site.id',
  `target_site_id` bigint NOT NULL COMMENT '전환 site.id',
  `source_user_id` int NOT NULL COMMENT '현재 users.id',
  `target_user_id` int NOT NULL COMMENT '전환 users.id',
  `is_switched` char(1) COLLATE utf8mb4_bin NOT NULL DEFAULT 'N' COMMENT '브랜드 전환 이력',
  `sort_order` int NOT NULL COMMENT '순서',
  `reg_date` datetime NOT NULL COMMENT '생성일자',
  `modify_date` datetime DEFAULT NULL COMMENT '수정일자',
  PRIMARY KEY (`id`),
  KEY `idx_brand_source_users_id` (`brand_id`,`source_site_id`,`source_user_id`),
  KEY `idx_brand_target_users_id` (`brand_id`,`target_site_id`,`target_user_id`),
  KEY `idx_source_target` (`source_site_id`,`target_site_id`,`source_user_id`,`target_user_id`) COMMENT '프론트에서 브랜드 전환 이벤트 발생 시 프론트에서 보낸 정보, DB 저장된 정보를 비교 할 때 사용'
) ENGINE=InnoDB AUTO_INCREMENT=658 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin COMMENT='브랜드-상담원-상담원 연결';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `brand_site_relation`
--

DROP TABLE IF EXISTS `brand_site_relation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `brand_site_relation` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT 'id',
  `brand_id` int NOT NULL COMMENT 'brand.id',
  `site_id` bigint unsigned NOT NULL COMMENT 'site.id',
  `brand_site_name` varchar(50) COLLATE utf8mb4_bin NOT NULL COMMENT '브랜드명',
  `admin_name` varchar(100) COLLATE utf8mb4_bin NOT NULL COMMENT '관리자 아이디',
  `reg_date` datetime NOT NULL COMMENT '생성일자',
  `modify_date` datetime DEFAULT NULL COMMENT '수정일자',
  PRIMARY KEY (`id`),
  UNIQUE KEY `brand_id` (`brand_id`,`site_id`),
  KEY `idx_brand_id` (`brand_id`),
  KEY `idx_site_id` (`site_id`)
) ENGINE=InnoDB AUTO_INCREMENT=74 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin COMMENT='브랜드-사이트 연결';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `break_time`
--

DROP TABLE IF EXISTS `break_time`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `break_time` (
  `id` int NOT NULL AUTO_INCREMENT,
  `site_id` bigint unsigned NOT NULL COMMENT '사이트 id',
  `manager_id` int NOT NULL COMMENT '매니저 id',
  `counselor_id` int NOT NULL COMMENT '상담원 id',
  `start_break_time` datetime NOT NULL COMMENT '휴식시작시간',
  `end_break_time` datetime NOT NULL COMMENT '휴식종료시간',
  `state` char(1) NOT NULL DEFAULT 'Y' COMMENT 'Y 휴식중, N 휴식종료',
  `type` char(1) NOT NULL DEFAULT 'R' COMMENT 'R 휴식시간, L 점심시간',
  PRIMARY KEY (`id`),
  KEY `site` (`site_id`),
  KEY `counselor` (`counselor_id`),
  KEY `start_break_time` (`start_break_time`),
  KEY `end_break_time` (`end_break_time`),
  KEY `break_time_state` (`state`)
) ENGINE=InnoDB AUTO_INCREMENT=2067684 DEFAULT CHARSET=utf8mb3 COMMENT='상담원 휴식시간';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `cafe24_pkg_calc_api_called`
--

DROP TABLE IF EXISTS `cafe24_pkg_calc_api_called`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cafe24_pkg_calc_api_called` (
  `id` int NOT NULL AUTO_INCREMENT,
  `service_code` varchar(50) NOT NULL DEFAULT '' COMMENT '카페24 패키지 서비스코드',
  `user_ids` varchar(2000) NOT NULL COMMENT '콤마로 분리된 user_id 리스트',
  `start_date` varchar(10) DEFAULT NULL COMMENT '서비스 사용 종료 일자 (yyyy-mm-dd 형식)',
  `end_date` varchar(10) DEFAULT NULL COMMENT '서비스 사용 종료 일자 (yyyy-mm-dd 형식)',
  `pay_type` char(1) DEFAULT 'R',
  `reg_date` datetime NOT NULL COMMENT '호출된 일시',
  PRIMARY KEY (`id`),
  KEY `idx_reg_date` (`reg_date`),
  KEY `idx_start_date` (`start_date`),
  KEY `idx_end_date` (`end_date`)
) ENGINE=InnoDB AUTO_INCREMENT=161 DEFAULT CHARSET=utf8mb3 COMMENT='카페24 패키지사용량 API호출된 이력';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `cafe24_pkg_calc_history`
--

DROP TABLE IF EXISTS `cafe24_pkg_calc_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cafe24_pkg_calc_history` (
  `id` int NOT NULL AUTO_INCREMENT,
  `api_id` int NOT NULL COMMENT '관련API 호출이력',
  `user_id` varchar(50) NOT NULL COMMENT '콤마로 분리된 user_id 리스트',
  `start_date` varchar(10) DEFAULT NULL COMMENT '서비스 사용 종료 일자 (yyyy-mm-dd 형식)',
  `end_date` varchar(10) DEFAULT NULL COMMENT '서비스 사용 종료 일자 (yyyy-mm-dd 형식)',
  `usage_status` char(1) DEFAULT 'Y' COMMENT '생성시점 사용여부',
  `basic_price` int DEFAULT '0' COMMENT '생성시점 기본가격',
  `brief_desc` varchar(100) DEFAULT '' COMMENT '생성시점 계산 설명',
  `extra_price` int DEFAULT '0' COMMENT '생성시점 추가가격',
  `etc_desc` varchar(100) DEFAULT NULL,
  `reg_date` datetime NOT NULL COMMENT '호출된 일시',
  PRIMARY KEY (`id`),
  KEY `idx_reg_date` (`reg_date`),
  KEY `idx_start_date` (`start_date`),
  KEY `idx_end_date` (`end_date`)
) ENGINE=InnoDB AUTO_INCREMENT=182 DEFAULT CHARSET=utf8mb3 COMMENT='카페24 패키지사용량 API 정산계산응답 이력';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `cafe24_pkg_dismiss_called`
--

DROP TABLE IF EXISTS `cafe24_pkg_dismiss_called`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cafe24_pkg_dismiss_called` (
  `id` int NOT NULL AUTO_INCREMENT,
  `clientip` varchar(20) NOT NULL DEFAULT '' COMMENT '호출한 CLIENT IP',
  `data` varchar(500) NOT NULL COMMENT '수신데이터',
  `reg_date` datetime NOT NULL COMMENT '호출된 일시',
  PRIMARY KEY (`id`),
  KEY `idx_reg_date` (`reg_date`)
) ENGINE=InnoDB AUTO_INCREMENT=89 DEFAULT CHARSET=utf8mb3 COMMENT='카페24 패키지 해지 WEBHOOK 호출';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `cafe24_pkg_history`
--

DROP TABLE IF EXISTS `cafe24_pkg_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cafe24_pkg_history` (
  `id` int NOT NULL AUTO_INCREMENT,
  `act_type` varchar(20) DEFAULT '히스토리형태',
  `user_id` varchar(50) NOT NULL DEFAULT '' COMMENT '카페24 패키지가입 userid',
  `package_name` varchar(50) NOT NULL COMMENT '상담원 아이디',
  `start_date` varchar(10) NOT NULL COMMENT '패키지 시작일자',
  `charge_date` varchar(10) DEFAULT NULL COMMENT '유료시작일자',
  `end_date` varchar(10) DEFAULT NULL COMMENT '패키지 종료일자',
  `user_status` varchar(10) DEFAULT 'Y' COMMENT '사용여부',
  `reg_date` datetime NOT NULL COMMENT '요청일시',
  PRIMARY KEY (`id`),
  KEY `idx_user_id` (`user_id`),
  KEY `idx_start_date` (`start_date`,`user_status`),
  KEY `idx_end_date` (`end_date`,`user_status`)
) ENGINE=InnoDB AUTO_INCREMENT=232 DEFAULT CHARSET=utf8mb3 COMMENT='카페24 패키지 가입정보 이력.  변경 혹은 신규시 데이터 추가됨';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `cafe24_pkg_join_check_api`
--

DROP TABLE IF EXISTS `cafe24_pkg_join_check_api`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cafe24_pkg_join_check_api` (
  `id` int NOT NULL AUTO_INCREMENT,
  `service_code` varchar(50) NOT NULL DEFAULT '' COMMENT '카페24 패키지 서비스코드',
  `result_message` varchar(50) NOT NULL COMMENT '결과 메세지',
  `data_count` int DEFAULT '0' COMMENT '가입결과',
  `start_date` varchar(10) DEFAULT NULL COMMENT '조회조건 시작일자',
  `end_date` varchar(10) DEFAULT NULL COMMENT '조회조건 종료일자',
  `reg_date` datetime NOT NULL COMMENT '요청일시',
  PRIMARY KEY (`id`),
  KEY `idx_reg_date` (`reg_date`)
) ENGINE=InnoDB AUTO_INCREMENT=1699 DEFAULT CHARSET=utf8mb3 COMMENT='카페24 패키지 가입정보조회API 호출결과';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `cafe24_pkg_list`
--

DROP TABLE IF EXISTS `cafe24_pkg_list`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cafe24_pkg_list` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` varchar(50) NOT NULL DEFAULT '' COMMENT '카페24 패키지가입 userid',
  `package_name` varchar(50) NOT NULL COMMENT '상담원 아이디',
  `start_date` varchar(10) NOT NULL COMMENT '패키지 시작일자',
  `charge_date` varchar(10) DEFAULT NULL COMMENT '유료시작일자',
  `end_date` varchar(10) DEFAULT NULL COMMENT '패키지 종료일자',
  `user_status` varchar(10) DEFAULT 'Y' COMMENT '사용여부',
  `reg_date` datetime NOT NULL COMMENT '요청일시',
  `mod_date` datetime DEFAULT NULL COMMENT '최종수정일자',
  PRIMARY KEY (`id`),
  KEY `idx_user_id` (`user_id`),
  KEY `idx_start_date` (`start_date`,`user_status`),
  KEY `idx_charge_date` (`charge_date`,`user_status`),
  KEY `idx_end_date` (`end_date`,`user_status`)
) ENGINE=InnoDB AUTO_INCREMENT=144 DEFAULT CHARSET=utf8mb3 COMMENT='카페24 패키지 가입정보 몰리스트. 실제 해피톡에는 가입이 안되어 있을 수 있음.';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `cafe24_site_calculate_collection`
--

DROP TABLE IF EXISTS `cafe24_site_calculate_collection`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cafe24_site_calculate_collection` (
  `id` int NOT NULL AUTO_INCREMENT,
  `scp_date` date NOT NULL COMMENT '수집일 : 하루에 한번 해당 데이터를 수집한다.',
  `user_id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `site_id` bigint DEFAULT NULL COMMENT '사이트 아이디',
  `service_type` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '이용 상품 : 해당일의 이용상품.',
  `account_count` int DEFAULT '0' COMMENT '과금 계정수 : 실제 설정된 허용 계정수를 기분으로 입력한다. 계산을 위해서는 해당 계정수에서 free_account_count 를 제외한다.',
  `reg_date` datetime DEFAULT NULL COMMENT '등록날짜',
  `upd_date` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_site_id` (`site_id`,`scp_date`),
  UNIQUE KEY `idx_scp_date` (`scp_date`,`site_id`),
  KEY `idx_user_id` (`user_id`,`scp_date`)
) ENGINE=InnoDB AUTO_INCREMENT=4169 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci COMMENT='카페24 패키지 1일 사용금액계산용';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `cash_channel`
--

DROP TABLE IF EXISTS `cash_channel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cash_channel` (
  `id` int NOT NULL AUTO_INCREMENT,
  `site_id` bigint unsigned NOT NULL COMMENT '사이트 번호',
  `chat_list_id` char(30) DEFAULT NULL COMMENT '채팅방 id',
  `customer_id` int NOT NULL COMMENT '고객 아이디',
  `channel` char(1) NOT NULL DEFAULT '0' COMMENT '채널 1: 네이버, 2: 카카오',
  `shr_uuid` varchar(255) DEFAULT NULL COMMENT 'REF channel.ch_id',
  `content` varchar(50) DEFAULT NULL COMMENT '사용 내역',
  `pay_type` char(1) DEFAULT NULL COMMENT '차감형태 0: 무료 1: 톡캐시(선불) 2: 톡캐시(후불)',
  `cash` bigint NOT NULL DEFAULT '0' COMMENT '톡캐시 차감금액',
  `status` char(1) DEFAULT 'W' COMMENT '주문상태(W:대기, C: 취소, S: 완료, F: 실패)',
  `status_date` datetime DEFAULT NULL COMMENT '주문상태 변경 일시',
  `reg_date` datetime DEFAULT NULL COMMENT '주문서 대기(W) 일시',
  `cancel_date` datetime DEFAULT NULL COMMENT '결제 취소(C) 일시',
  `success_date` datetime DEFAULT NULL COMMENT '결제 성공(S) 일시',
  `fail_date` datetime DEFAULT NULL COMMENT '결제 실패(F) 일시',
  PRIMARY KEY (`id`),
  KEY `site_id` (`site_id`),
  KEY `chat_list_id` (`chat_list_id`),
  KEY `reg_date` (`reg_date`)
) ENGINE=InnoDB AUTO_INCREMENT=59600862 DEFAULT CHARSET=utf8mb3 COMMENT='채널 과금 내역';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `cash_channel_daily`
--

DROP TABLE IF EXISTS `cash_channel_daily`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cash_channel_daily` (
  `site_id` bigint unsigned NOT NULL COMMENT '사이트 번호',
  `customer_id` int NOT NULL COMMENT '고객 아이디',
  `pay_date` date NOT NULL COMMENT '차감일',
  `channel` char(1) NOT NULL DEFAULT '0' COMMENT '채널 1: 네이버, 2: 카카오',
  `chat_list_id` char(30) DEFAULT NULL COMMENT '채팅방 id',
  `shr_uuid` varchar(255) DEFAULT NULL COMMENT 'REF channel.ch_id',
  `reg_datetime` datetime DEFAULT NULL COMMENT '등록일시',
  `upd_datetime` datetime DEFAULT NULL COMMENT '최종 업데이트',
  PRIMARY KEY (`site_id`,`customer_id`,`pay_date`,`channel`),
  KEY `idx_site_id` (`site_id`),
  KEY `idx_chat_list_id` (`chat_list_id`),
  KEY `idx_reg_date` (`reg_datetime`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='채널 과금 - 데일리 내역';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `cash_history`
--

DROP TABLE IF EXISTS `cash_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cash_history` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `site_id` bigint unsigned NOT NULL COMMENT '사이트 번호',
  `type` char(2) NOT NULL DEFAULT '' COMMENT '캐시 형태 CA: 결제(카드)충전, BA: 결제(무통장)충전, FA: 무료충전, MU: 월비용차감, SU: 상품비용차감, AU: 계정비용차감, CU: 대화방비용차감, FU: 임의 차감, RU: 환불비용차감',
  `sign` char(1) NOT NULL DEFAULT '' COMMENT '캐시 부호(P: 충전, M: 차감)',
  `cash` int NOT NULL DEFAULT '0' COMMENT '충전 또는 차감 캐시',
  `content` varchar(100) DEFAULT '' COMMENT '내역 정보',
  `ad_id` int DEFAULT NULL COMMENT '처리자(null은 시스템)',
  `reason` varchar(200) DEFAULT '' COMMENT '임의 충전 사유(admin에서만 사용하는 값)',
  `cash_orders_id` int DEFAULT NULL COMMENT '충전 요청 내역(cash_orders) id',
  `reg_date` datetime NOT NULL COMMENT '충전 또는 차감일',
  PRIMARY KEY (`id`),
  KEY `sign` (`sign`),
  KEY `site_id` (`site_id`),
  KEY `reg_date` (`reg_date`),
  KEY `idx_site_id_cash_orders_id` (`site_id`,`cash_orders_id`),
  KEY `idx_sign_type_reg_date` (`sign`,`type`,`reg_date`),
  KEY `idx_sign_type_site_id_reg_date` (`sign`,`type`,`site_id`,`reg_date`)
) ENGINE=InnoDB AUTO_INCREMENT=13310297 DEFAULT CHARSET=utf8mb3 COMMENT='톡캐시 사용내역(충전,차감)';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `cash_orders`
--

DROP TABLE IF EXISTS `cash_orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cash_orders` (
  `id` int NOT NULL AUTO_INCREMENT,
  `site_id` bigint unsigned NOT NULL COMMENT '사이트 번호',
  `cash` bigint NOT NULL DEFAULT '0' COMMENT '톡캐시 충전금액',
  `pay_price` int NOT NULL DEFAULT '0' COMMENT '실제 결제 금액(vat포함)',
  `pay_method` varchar(20) NOT NULL DEFAULT '' COMMENT '결제 방법 (default: [C: 카드, B: 무통장, I: 인앱카페, AC: 등록카드, DB: 실시간이체], nicepay: [card: 신용카드, kakaopay: 카카오페이, naverpayCard: 네이버페이, samsungpayCard: 삼성페이 vbank: 가상계좌])',
  `pg_name` varchar(10) DEFAULT NULL COMMENT 'PG사명(inicis, payletter, nicepay)',
  `pay_extra` text COMMENT '결제 방법에 따른 추가 데이터',
  `pg_id` varchar(50) DEFAULT NULL COMMENT 'PG측 결제 id(결제 성공 또는 실패시 값이 있음)',
  `pg_result_code` char(8) DEFAULT NULL COMMENT 'PG측 결과 코드',
  `pg_result_data` text COMMENT 'PG측 결과 정보',
  `status` char(1) DEFAULT 'W' COMMENT '주문상태(W:대기(카드), P:확인중(무통장), C: 취소, S: 완료, F: 실패)',
  `status_date` datetime DEFAULT NULL COMMENT '주문상태 변경 일시',
  `reg_date` datetime DEFAULT NULL COMMENT '주문서 생성(W) 일시',
  `cancel_date` datetime DEFAULT NULL COMMENT '결제 취소(C) 일시',
  `success_date` datetime DEFAULT NULL COMMENT '결제 성공(S) 일시',
  `fail_date` datetime DEFAULT NULL COMMENT '결제 실패(F) 일시',
  `inapp_order_id` varchar(50) DEFAULT NULL COMMENT '인앱결제 주문번호',
  PRIMARY KEY (`id`),
  KEY `site_id` (`site_id`),
  KEY `site_id_reg_date` (`site_id`,`reg_date`)
) ENGINE=InnoDB AUTO_INCREMENT=40467 DEFAULT CHARSET=utf8mb3 COMMENT='톡캐시 주문서';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `cash_orders_pg_log`
--

DROP TABLE IF EXISTS `cash_orders_pg_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cash_orders_pg_log` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `cash_orders_id` int NOT NULL COMMENT 'cash_orders id',
  `pg_name` varchar(10) COLLATE utf8mb3_unicode_ci NOT NULL COMMENT 'PG사명(inicis, payletter, nicepay)',
  `pg_id` varchar(50) COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT 'PG측 결제 id(결제 성공 또는 실패시 값이 있음)',
  `pg_result_code` char(8) COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT 'PG측 결과 코드',
  `pg_result_data` text COLLATE utf8mb3_unicode_ci COMMENT 'PG측 결과 정보',
  `status` char(1) COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT '상태 (P:확인중, C: 취소, S: 완료, F: 실패)',
  `reg_date` datetime NOT NULL COMMENT '등록일시',
  PRIMARY KEY (`id`),
  KEY `cash_orders_id` (`cash_orders_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3508 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci COMMENT='톡캐시 주문서 PG 요청/응답 로그';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `cash_refund`
--

DROP TABLE IF EXISTS `cash_refund`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cash_refund` (
  `id` int NOT NULL AUTO_INCREMENT,
  `site_id` bigint unsigned NOT NULL COMMENT '사이트 번호',
  `cash` bigint NOT NULL DEFAULT '0' COMMENT '환불 톡캐시',
  `bank_name` varchar(20) NOT NULL DEFAULT '' COMMENT '은행명',
  `account_number` varchar(1000) NOT NULL DEFAULT '' COMMENT '계좌번호',
  `account_holder` varchar(10) NOT NULL DEFAULT '' COMMENT '예금주',
  `ad_id` int DEFAULT NULL COMMENT '처리자(null은 시스템)',
  `status` char(1) DEFAULT 'W' COMMENT '상태(W: 대기, C: 취소, S: 완료, F: 실패)',
  `status_date` datetime DEFAULT NULL COMMENT '상태 변경 일시',
  `reg_date` datetime DEFAULT NULL COMMENT '생성(W) 일시',
  `cancel_date` datetime DEFAULT NULL COMMENT '취소(C) 일시',
  `success_date` datetime DEFAULT NULL COMMENT '성공(S) 일시',
  `fail_date` datetime DEFAULT NULL COMMENT '실패(F) 일시',
  PRIMARY KEY (`id`),
  KEY `site_id` (`site_id`)
) ENGINE=InnoDB AUTO_INCREMENT=741 DEFAULT CHARSET=utf8mb3 COMMENT='톡캐시 환불';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `cash_sms`
--

DROP TABLE IF EXISTS `cash_sms`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cash_sms` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT COMMENT 'sms 과금 내역 번호',
  `site_id` bigint unsigned NOT NULL COMMENT '사이트 번호',
  `phone` varchar(1000) DEFAULT NULL COMMENT '수신번호',
  `uuid` varchar(80) DEFAULT NULL COMMENT '고객 uuid',
  `content` varchar(50) DEFAULT NULL COMMENT '사용 내역',
  `pay_type` char(1) DEFAULT NULL COMMENT '차감형태 1: 톡캐시(선불) 2: 톡캐시(후불)',
  `cash` bigint NOT NULL DEFAULT '0' COMMENT '톡캐시 차감금액',
  `status` char(1) DEFAULT 'W' COMMENT '상태(S: 완료, F: 실패)',
  `reg_date` datetime DEFAULT NULL COMMENT '기록일시',
  PRIMARY KEY (`id`),
  KEY `site_id` (`site_id`),
  KEY `reg_date` (`reg_date`),
  KEY `status` (`status`),
  KEY `phone` (`phone`),
  KEY `uuid` (`uuid`),
  KEY `cash_sms_site_id_reg_date` (`site_id`,`reg_date`)
) ENGINE=InnoDB AUTO_INCREMENT=732711 DEFAULT CHARSET=utf8mb3 COMMENT='sms 과금 내역';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `cash_talk`
--

DROP TABLE IF EXISTS `cash_talk`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cash_talk` (
  `id` int NOT NULL AUTO_INCREMENT,
  `site_id` bigint unsigned NOT NULL COMMENT '사이트 ID',
  `talk_send_message_id` int NOT NULL COMMENT 'BIZTALK 발송 ID',
  `profile_id` varchar(45) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '발신프로필 아이디 (예시) 카카오:  @abcd, 네이버톡톡: qWeR',
  `type` char(1) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '차감형태 1: 톡캐시(선불) 2: 톡캐시(후불)',
  `talk_unit` int DEFAULT NULL COMMENT '메시지 단가',
  `sms_unit` int DEFAULT NULL COMMENT '문자 단가',
  `deducted` int DEFAULT NULL COMMENT '차감 금액',
  `refund` int DEFAULT NULL COMMENT '재충전',
  `cash` int DEFAULT NULL COMMENT '차감 - 재충전 = 실 차감 금액',
  `content` varchar(100) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin DEFAULT NULL COMMENT '내역',
  `send_complate_date` datetime DEFAULT NULL COMMENT '메시지 발송 완료 일시',
  `status` char(1) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL DEFAULT 'W' COMMENT '주문상태(W:대기, S: 완료, F: 실패)',
  `status_date` datetime NOT NULL COMMENT '주문상태 변경 일시',
  `reg_date` datetime NOT NULL COMMENT '주문서 최초 발생 일시 (차감 일시)',
  `refund_date` datetime DEFAULT NULL COMMENT '재충전 일시 (정산 일시)',
  `fail_date` datetime DEFAULT NULL COMMENT '실패 일시',
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNI_SEND_MESSAGE_ID` (`talk_send_message_id`),
  KEY `IDX_SEND_MESSAGE_ID` (`talk_send_message_id`),
  KEY `cash_talk_site_id_status_status_date` (`site_id`,`status`,`status_date`)
) ENGINE=InnoDB AUTO_INCREMENT=2506693 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='비즈톡 톡캐시 주문서';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `cash_talk_unit`
--

DROP TABLE IF EXISTS `cash_talk_unit`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cash_talk_unit` (
  `site_id` bigint unsigned NOT NULL COMMENT '사이트 번호',
  `alim_talk` bigint unsigned NOT NULL DEFAULT '0' COMMENT '알림톡',
  `friend_talk_text` bigint unsigned NOT NULL DEFAULT '0' COMMENT '친구톡 텍스트',
  `friend_talk_image` bigint unsigned NOT NULL DEFAULT '0' COMMENT '친구톡 이미지',
  `friend_talk_wide` bigint unsigned NOT NULL DEFAULT '0' COMMENT '친구톡 와이드',
  `text_message_sms` bigint unsigned NOT NULL DEFAULT '0' COMMENT '문자 SMS',
  `text_message_lms` bigint unsigned NOT NULL DEFAULT '0' COMMENT '문자 LMS',
  `text_message_mms` bigint unsigned NOT NULL DEFAULT '0' COMMENT '문자 MMS',
  `comment` text COMMENT 'COMMENT',
  `reg_date` datetime DEFAULT NULL COMMENT '최초 등록 시간',
  `up_date` datetime DEFAULT NULL COMMENT '업데이트 시간',
  PRIMARY KEY (`site_id`),
  KEY `site_id` (`site_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='비즈톡 캐쉬 단가';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `cash_tax`
--

DROP TABLE IF EXISTS `cash_tax`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cash_tax` (
  `id` int NOT NULL AUTO_INCREMENT,
  `site_id` bigint unsigned NOT NULL COMMENT '사이트 번호',
  `cash` bigint NOT NULL DEFAULT '0' COMMENT '톡캐시 사용금액',
  `ad_id` int DEFAULT NULL COMMENT '처리자(null은 시스템)',
  `status` char(1) DEFAULT 'W' COMMENT '상태(W: 대기, C: 취소, S: 완료, F: 실패)',
  `status_date` datetime DEFAULT NULL COMMENT '상태 변경 일시',
  `reg_date` datetime DEFAULT NULL COMMENT '생성(W) 일시',
  `cancel_date` datetime DEFAULT NULL COMMENT '취소(C) 일시',
  `success_date` datetime DEFAULT NULL COMMENT '성공(S) 일시',
  `fail_date` datetime DEFAULT NULL COMMENT '실패(F) 일시',
  `org_cash` bigint DEFAULT '0' COMMENT '수정전 톡캐시(org)',
  `edit_uid` varchar(30) DEFAULT NULL COMMENT '수정 ID',
  `edit_date` datetime DEFAULT NULL COMMENT '수정일시',
  PRIMARY KEY (`id`),
  KEY `site_id` (`site_id`),
  KEY `idx_edit_uid` (`edit_uid`),
  KEY `idx_edit_date` (`edit_date`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=36486 DEFAULT CHARSET=utf8mb3 COMMENT='톡캐시 세금계산서';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `cash_tax_bill`
--

DROP TABLE IF EXISTS `cash_tax_bill`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cash_tax_bill` (
  `id` int NOT NULL AUTO_INCREMENT,
  `tax_month` date DEFAULT NULL,
  `site_id` bigint DEFAULT NULL,
  `type` char(2) CHARACTER SET latin1 DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  `price` bigint DEFAULT NULL,
  `amount` bigint DEFAULT NULL,
  `datetime` datetime DEFAULT NULL,
  `contents` varchar(500) DEFAULT NULL,
  `ad_id` int DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_tax_month` (`tax_month`),
  KEY `idx_site_id` (`site_id`),
  KEY `idx_type` (`type`)
) ENGINE=InnoDB AUTO_INCREMENT=56993 DEFAULT CHARSET=utf8mb3 COMMENT='세금계산서 v2';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `category`
--

DROP TABLE IF EXISTS `category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `category` (
  `id` int NOT NULL AUTO_INCREMENT,
  `site_id` bigint unsigned NOT NULL COMMENT '관리용 site_id',
  `name` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '카테고리명',
  `en` varchar(45) DEFAULT NULL COMMENT '영문카테고리명',
  `type` varchar(1) NOT NULL COMMENT '유형 1일반, 2이슈',
  `order_num` int NOT NULL COMMENT '유형별 노출순서 1-99',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=26823 DEFAULT CHARSET=utf8mb3 COMMENT='템플릿 카테고리';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `certify_external_login`
--

DROP TABLE IF EXISTS `certify_external_login`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `certify_external_login` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT COMMENT '외부로그인 요청 번호',
  `site_id` bigint unsigned NOT NULL COMMENT '업체 id',
  `chat_list_id` char(30) NOT NULL COMMENT '대화방 id',
  `counselor_id` int unsigned NOT NULL COMMENT '상담원 users_id',
  `customer_id` int unsigned NOT NULL COMMENT '고객 users_id',
  `uuid` varchar(80) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL DEFAULT '' COMMENT '고객 uuid',
  `shr_type` int NOT NULL COMMENT '채널타입',
  `shr_uuid` varchar(255) NOT NULL DEFAULT '' COMMENT '채널uuid',
  `users_id` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL DEFAULT '' COMMENT '고객ID',
  `username` text COMMENT '이름',
  `phone` text COMMENT '전화번호',
  `auth_date` datetime NOT NULL COMMENT '인증요청 일시',
  PRIMARY KEY (`id`),
  KEY `site_id` (`site_id`),
  KEY `uuid` (`uuid`),
  KEY `chat_list_id` (`chat_list_id`),
  KEY `auth_date` (`auth_date`)
) ENGINE=InnoDB AUTO_INCREMENT=168673 DEFAULT CHARSET=utf8mb3 COMMENT='외부로그인 기록';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `certify_kakao_sync`
--

DROP TABLE IF EXISTS `certify_kakao_sync`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `certify_kakao_sync` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT COMMENT '인증요청 번호',
  `site_id` bigint unsigned NOT NULL COMMENT '업체 id',
  `chat_list_id` char(30) NOT NULL COMMENT '대화방 id',
  `counselor_id` int unsigned NOT NULL COMMENT '상담원 users_id',
  `customer_id` int unsigned NOT NULL COMMENT '고객 users_id',
  `uuid` varchar(80) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL DEFAULT '' COMMENT '고객 uuid',
  `shr_type` int NOT NULL COMMENT '채널타입',
  `shr_uuid` varchar(255) NOT NULL DEFAULT '' COMMENT '채널uuid',
  `users_id` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL DEFAULT '' COMMENT '고객ID',
  `auth_date` datetime NOT NULL COMMENT '인증요청 일시',
  PRIMARY KEY (`id`),
  KEY `site_id` (`site_id`),
  KEY `uuid` (`uuid`),
  KEY `chat_list_id` (`chat_list_id`),
  KEY `auth_date` (`auth_date`)
) ENGINE=InnoDB AUTO_INCREMENT=91194 DEFAULT CHARSET=utf8mb3 COMMENT='카카오싱크 인증 요청 기록';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `certify_naver_profile`
--

DROP TABLE IF EXISTS `certify_naver_profile`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `certify_naver_profile` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `site_id` bigint unsigned NOT NULL COMMENT '업체 id',
  `chat_list_id` char(30) COLLATE utf8mb4_general_ci NOT NULL COMMENT '대화방 id',
  `counselor_id` int unsigned NOT NULL COMMENT '상담원 users_id',
  `customer_id` int unsigned NOT NULL COMMENT '고객 users_id',
  `uuid` varchar(80) COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '고객 uuid',
  `shr_uuid` varchar(255) COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '채널uuid',
  `auth_phone` varchar(1000) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '고객 인증수신번호',
  `auth_date` datetime DEFAULT NULL COMMENT '인증결과 일시',
  PRIMARY KEY (`id`),
  KEY `site_id` (`site_id`),
  KEY `uuid` (`uuid`),
  KEY `auth_phone` (`auth_phone`(768)),
  KEY `chat_list_id` (`chat_list_id`)
) ENGINE=InnoDB AUTO_INCREMENT=29127 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='네이버 Profile API 고객정보 기록';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `certify_sms`
--

DROP TABLE IF EXISTS `certify_sms`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `certify_sms` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT COMMENT '인증요청 번호',
  `site_id` bigint unsigned NOT NULL COMMENT '업체 id',
  `chat_list_id` char(30) NOT NULL COMMENT '대화방 id',
  `counselor_id` int unsigned NOT NULL COMMENT '상담원 users_id',
  `customer_id` int unsigned NOT NULL COMMENT '고객 users_id',
  `uuid` varchar(80) NOT NULL DEFAULT '' COMMENT '고객 uuid',
  `shr_type` int NOT NULL COMMENT '채널타입',
  `shr_uuid` varchar(255) NOT NULL DEFAULT '' COMMENT '채널uuid',
  `auth_phone` varchar(1000) DEFAULT NULL COMMENT '고객 인증수신번호',
  `auth_key` char(6) DEFAULT NULL COMMENT '인증번호',
  `auth_key_reg_date` datetime DEFAULT NULL COMMENT '인증번호 생성 일시',
  `auth_result` tinyint NOT NULL DEFAULT '0' COMMENT '인증결과 0:대기 1:성공 2:실패',
  `auth_callback` tinyint NOT NULL DEFAULT '1' COMMENT '인증결과 처리 구분 1: 노드, 2: 챗봇',
  `auth_date` datetime DEFAULT NULL COMMENT '인증결과 일시',
  `req_date` datetime NOT NULL COMMENT '인증요청 일시',
  PRIMARY KEY (`id`),
  KEY `req_date` (`req_date`),
  KEY `site_id` (`site_id`),
  KEY `uuid` (`uuid`),
  KEY `auth_result` (`auth_result`),
  KEY `auth_phone` (`auth_phone`),
  KEY `chat_list_id` (`chat_list_id`)
) ENGINE=InnoDB AUTO_INCREMENT=789720 DEFAULT CHARSET=utf8mb3 COMMENT='SMS 인증 요청 기록';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `channel`
--

DROP TABLE IF EXISTS `channel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `channel` (
  `ch_id` int unsigned NOT NULL AUTO_INCREMENT,
  `ch_type` char(3) DEFAULT '1' COMMENT '1 카카오 2 네이버 3 페이스북 4 이메일 5 sms',
  `ch_status` char(1) DEFAULT 'Y',
  `ch_billing_type` char(1) DEFAULT 'N' COMMENT 'N : 과금안함 , Y : 과금',
  `ch_billing_cash` int DEFAULT '100' COMMENT '과금 캐시',
  `ch_blilling_cash_least` int DEFAULT '1000' COMMENT '최소 금액',
  `ch_blilling_cash_warning` int DEFAULT '5000' COMMENT '경고 금액',
  `ch_free_cnt` int DEFAULT '10000' COMMENT '무료건수',
  `ch_datetime` datetime DEFAULT NULL,
  PRIMARY KEY (`ch_id`),
  KEY `ch_type` (`ch_type`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `channel_direct`
--

DROP TABLE IF EXISTS `channel_direct`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `channel_direct` (
  `cd_id` int unsigned NOT NULL AUTO_INCREMENT,
  `site_id` bigint NOT NULL COMMENT 'site id',
  `shr_type` int DEFAULT NULL,
  `shr_uuid` varchar(255) DEFAULT '',
  `manager_id` int NOT NULL DEFAULT '0' COMMENT '매니저 users id 0 전체 임의 분배',
  `counselor_id` int NOT NULL DEFAULT '0' COMMENT '상담원 users id 전체 임의 분배',
  `cd_reg_date` datetime DEFAULT NULL COMMENT '등록일',
  PRIMARY KEY (`cd_id`),
  UNIQUE KEY `site_id_2` (`site_id`,`shr_type`,`shr_uuid`),
  KEY `site_id` (`site_id`),
  KEY `counselor_id` (`counselor_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2690 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `chat`
--

DROP TABLE IF EXISTS `chat`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chat` (
  `id` int NOT NULL AUTO_INCREMENT,
  `chat_list_id` char(30) NOT NULL DEFAULT '',
  `socket_room_id` char(30) NOT NULL COMMENT '소켓방번호',
  `from_id` int NOT NULL,
  `to_id` int NOT NULL,
  `type` char(1) NOT NULL DEFAULT 'C' COMMENT 'C채팅, M메모',
  `user_type` char(1) NOT NULL DEFAULT 'H' COMMENT 'H상담원, B상담원봇, Q템플릿질문, A템플릿답변, 1택배타상담원. 2상품타상담원',
  `contents` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci COMMENT '채팅내용',
  `contents_type` varchar(15) DEFAULT 'text' COMMENT '컨텐츠타입 image, text',
  `status` char(2) NOT NULL DEFAULT '1' COMMENT 'STATE_USER_SENT = 1,    STATE_COUNTERPART_RECEIVED = 2,STATE_COUNTERPART_RECEIVED_NOTIFIED = 3, STATE_COUNTERPART_READ = 4, STATE_COUNTERPART_READ_NOTIFIED = 5, STATE_DELETED = 21',
  `counterpart_status` char(2) NOT NULL DEFAULT '11' COMMENT 'STATE_COUNTERPART_SENT = 11, STATE_USER_RECEIVED = 12, STATE_USER_READ = 13, STATE_DELETED = 21',
  `send_date` datetime DEFAULT NULL COMMENT '보낸 일시',
  `receive_date` datetime DEFAULT NULL COMMENT '받은 일시',
  `read_date` datetime DEFAULT NULL COMMENT '읽은 일시',
  `fail_date` datetime DEFAULT NULL COMMENT 'out_api 전송실패 일시',
  `msg_id` varchar(50) NOT NULL COMMENT 'msg_id',
  `seq` int DEFAULT NULL,
  `is_today_first_counsel` tinyint NOT NULL DEFAULT '0' COMMENT '당일 상담원 최초 상담여부',
  PRIMARY KEY (`id`,`chat_list_id`),
  KEY `from` (`from_id`),
  KEY `to` (`to_id`),
  KEY `socket_room_id` (`socket_room_id`),
  KEY `chat_list_id` (`chat_list_id`,`user_type`,`status`),
  KEY `send_date` (`send_date`)
) ENGINE=InnoDB AUTO_INCREMENT=1644205945 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8 COMMENT='채팅 row 저장';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `chat_auto_message`
--

DROP TABLE IF EXISTS `chat_auto_message`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chat_auto_message` (
  `out_api` tinyint NOT NULL DEFAULT '2',
  `chat_auto_key` varchar(30) NOT NULL DEFAULT '',
  `chat_auto_message` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`out_api`,`chat_auto_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `chat_check`
--

DROP TABLE IF EXISTS `chat_check`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chat_check` (
  `id` int NOT NULL AUTO_INCREMENT,
  `chat_list_id` char(30) NOT NULL DEFAULT '' COMMENT '연결된 채팅방 아이디',
  `counselor_id` int NOT NULL COMMENT '상담원 아이디',
  `check_type` char(1) NOT NULL COMMENT '요청종류 E: 상담원 변경, C: 내용 변경',
  `check_status` char(1) NOT NULL DEFAULT '0' COMMENT '진행상태 0: 요청, 1: 완료',
  `reg_date` datetime NOT NULL COMMENT '요청일시',
  `check_date` datetime NOT NULL COMMENT '처리일시',
  PRIMARY KEY (`id`),
  KEY `idx_cc.chat_list_id` (`chat_list_id`),
  KEY `idx_cc.counselor_id` (`counselor_id`),
  KEY `idx_cc.check_type` (`check_type`),
  KEY `idx_cc.check_status` (`check_status`)
) ENGINE=InnoDB AUTO_INCREMENT=2209637 DEFAULT CHARSET=utf8mb3 COMMENT='상담원이 매니저에게 \r\n상담원 변경요청, 상담내용 검토요청';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `chat_config`
--

DROP TABLE IF EXISTS `chat_config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chat_config` (
  `site_id` bigint unsigned NOT NULL,
  `general` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci,
  `partner_id` int NOT NULL COMMENT 'site_partner.id relation',
  `partner_match_mall_id` varchar(20) NOT NULL DEFAULT '0' COMMENT '파트너사 매칭된 몰 정보',
  PRIMARY KEY (`site_id`,`partner_id`,`partner_match_mall_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='채팅창 설정 정보';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `chat_decrypt_permission`
--

DROP TABLE IF EXISTS `chat_decrypt_permission`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chat_decrypt_permission` (
  `site_id` bigint NOT NULL,
  `users_id` int NOT NULL,
  `reg_datetime` datetime DEFAULT NULL,
  PRIMARY KEY (`site_id`,`users_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='개인정보 복호화 - site_extra.extra_key = chat_encrypt, site_extra.extra_value = 3';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `chat_end_history`
--

DROP TABLE IF EXISTS `chat_end_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chat_end_history` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '자동생성id',
  `chat_list_id` char(30) NOT NULL COMMENT '채팅방 id',
  `reg_user_id` int NOT NULL COMMENT '등록자',
  `reg_datetime` datetime NOT NULL COMMENT '등록시간',
  PRIMARY KEY (`id`),
  KEY `idx_chat_list_id` (`chat_list_id`),
  KEY `idx_user_id` (`reg_user_id`),
  KEY `idx_reg_datetime_chat_list_id` (`reg_datetime`,`chat_list_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11574261 DEFAULT CHARSET=latin1 COMMENT='채팅방 종료 히스토리';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `chat_end_info`
--

DROP TABLE IF EXISTS `chat_end_info`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chat_end_info` (
  `chat_list_id` char(30) NOT NULL DEFAULT '',
  `category_id` int NOT NULL DEFAULT '0',
  `division_id` int NOT NULL DEFAULT '0',
  `cei_type` tinyint(1) NOT NULL DEFAULT '0' COMMENT '중요도',
  `cei_order` varchar(14) NOT NULL DEFAULT '0' COMMENT '주문번호',
  `cei_order_number` tinyint NOT NULL DEFAULT '0' COMMENT '순번',
  `cei_item_number` varchar(100) NOT NULL DEFAULT '0' COMMENT '상품번호',
  `cei_customer_type` tinyint(1) NOT NULL DEFAULT '0' COMMENT '고객성향 타입',
  `cei_customer_comment` varchar(100) DEFAULT NULL COMMENT '고객성향 코멘트',
  `cei_counselor_content` text COMMENT '상담내용',
  `cei_reg_date` datetime NOT NULL COMMENT '등록일',
  `cei_update` datetime NOT NULL COMMENT '업데이트 일',
  PRIMARY KEY (`chat_list_id`),
  KEY `category_id` (`category_id`),
  KEY `division_id` (`division_id`),
  KEY `cei_reg_date` (`cei_reg_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `chat_end_reservation`
--

DROP TABLE IF EXISTS `chat_end_reservation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chat_end_reservation` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '고유ID',
  `site_id` bigint NOT NULL COMMENT '사이트 아이디',
  `chat_list_id` char(30) NOT NULL COMMENT '채팅방아이디',
  `reservation_datetime` datetime NOT NULL COMMENT '종료 예약 일시',
  `status` char(1) NOT NULL DEFAULT 'W' COMMENT '예약상태 W:대기,C:처리완료,F:처리실패',
  `reason` varchar(45) DEFAULT NULL COMMENT '이력사유',
  `reg_datetime` varchar(45) NOT NULL COMMENT '등록일시',
  `category_id` int NOT NULL COMMENT '대분류번호',
  `division_id` int NOT NULL COMMENT '중분류번호',
  `etc_assign` varchar(8) DEFAULT '' COMMENT '소분류내용',
  PRIMARY KEY (`id`),
  UNIQUE KEY `id_UNIQUE` (`chat_list_id`,`status`,`reservation_datetime`,`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1973072 DEFAULT CHARSET=utf8mb3 COMMENT='상담종료예약';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `chat_end_site_module`
--

DROP TABLE IF EXISTS `chat_end_site_module`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chat_end_site_module` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `site_id` bigint NOT NULL COMMENT '사이트ID',
  `chat_list_id` char(30) DEFAULT NULL COMMENT '해피톡 PK(방번호)',
  `chat_end_data` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '방종료 데이터',
  `chat_end_api_data` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin COMMENT 'api전송 데이터',
  `userid` varchar(20) DEFAULT NULL COMMENT '상담사ID',
  `usernm` varchar(20) DEFAULT NULL COMMENT '상담사명',
  `reg_date` datetime DEFAULT NULL COMMENT '생성일자',
  `reg_update` datetime DEFAULT NULL COMMENT '수정 일자',
  PRIMARY KEY (`id`),
  KEY `index_chat_list_id` (`chat_list_id`)
) ENGINE=InnoDB AUTO_INCREMENT=1576530 DEFAULT CHARSET=utf8mb3 COMMENT='종료 모듈 상담 방 정보';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `chat_file`
--

DROP TABLE IF EXISTS `chat_file`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chat_file` (
  `id` int NOT NULL AUTO_INCREMENT,
  `users_id` int DEFAULT NULL,
  `chat_id` int NOT NULL COMMENT 'chat id',
  `file_name` varchar(150) NOT NULL COMMENT '파일경로, 이름',
  `media_type` varchar(10) DEFAULT '' COMMENT '파일타입',
  `reg_date` datetime DEFAULT NULL COMMENT '등록일',
  PRIMARY KEY (`id`),
  KEY `user_id` (`users_id`),
  KEY `chat_id` (`chat_id`)
) ENGINE=InnoDB AUTO_INCREMENT=26724096 DEFAULT CHARSET=utf8mb3 COMMENT='채팅중 전송한 파일';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `chat_file_s3`
--

DROP TABLE IF EXISTS `chat_file_s3`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chat_file_s3` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT 'pk',
  `site_id` bigint NOT NULL COMMENT 'site pk',
  `chat_list_id` char(30) CHARACTER SET utf8mb3 NOT NULL COMMENT 'chat_list pk',
  `from_id` int NOT NULL COMMENT 'counselor pk',
  `to_id` int NOT NULL COMMENT 'customer pk',
  `file_bucket` varchar(50) COLLATE utf8mb4_bin NOT NULL COMMENT 'S3 bucket',
  `file_lifecycle` smallint DEFAULT NULL COMMENT '파일 수명주기 (일)',
  `file_name_org` varchar(150) COLLATE utf8mb4_bin NOT NULL COMMENT '원본 파일이름',
  `file_name` varchar(150) COLLATE utf8mb4_bin NOT NULL COMMENT '파일 이름',
  `file_size` int NOT NULL COMMENT '파일 크기 (byte)',
  `file_status` char(1) COLLATE utf8mb4_bin NOT NULL DEFAULT '0' COMMENT '파일 상태 (0:삭제, 1:정상)',
  `file_link` text COLLATE utf8mb4_bin COMMENT '파일 경로',
  `file_ext` varchar(8) COLLATE utf8mb4_bin NOT NULL COMMENT '파일 확장자',
  `media_type` varchar(85) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '파일 mimetype',
  `download_cnt` int NOT NULL DEFAULT '0' COMMENT '파일 다운로드 횟수',
  `reg_date` datetime NOT NULL COMMENT '파일 등록일시',
  `expire_date` datetime DEFAULT NULL COMMENT '파일 만료일시 (파일 등록일시 + 파일 수명주기)',
  `del_date` datetime DEFAULT NULL COMMENT '파일 삭제일시',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `site_id` (`site_id`) USING BTREE,
  KEY `chat_list_id` (`chat_list_id`) USING BTREE,
  KEY `user_id` (`from_id`) USING BTREE,
  KEY `to_id` (`to_id`),
  KEY `file_status` (`file_status`),
  KEY `reg_date` (`reg_date`),
  KEY `expire_date` (`expire_date`)
) ENGINE=InnoDB AUTO_INCREMENT=796693 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin COMMENT='채팅중 전송한 파일 (AWS-S3)';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `chat_issue`
--

DROP TABLE IF EXISTS `chat_issue`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chat_issue` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `site_id` bigint unsigned NOT NULL,
  `site_name` varchar(100) COLLATE utf8mb4_general_ci NOT NULL DEFAULT '',
  `chat_list_id` char(30) COLLATE utf8mb4_general_ci NOT NULL DEFAULT '',
  `user_type` char(1) COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'H' COMMENT 'H상담원, B상담원봇, C고객',
  `contents_type` varchar(15) COLLATE utf8mb4_general_ci DEFAULT 'text' COMMENT '컨텐츠타입 image, text',
  `send_date` datetime DEFAULT NULL COMMENT '보낸 일시',
  `chat_id` bigint NOT NULL COMMENT '채팅 id',
  `email` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '이메일',
  `phone` varchar(30) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '전화번호',
  `auth_code` varchar(30) COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT '인증번호',
  `issue_list` varchar(100) COLLATE utf8mb4_general_ci NOT NULL DEFAULT '',
  PRIMARY KEY (`id`),
  KEY `chat_issue_auth_code_index` (`auth_code`)
) ENGINE=InnoDB AUTO_INCREMENT=3010 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='유출 정보 조회';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `chat_list`
--

DROP TABLE IF EXISTS `chat_list`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chat_list` (
  `id` char(30) NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT '0' COMMENT '0 접수대기 1진행중 2완료 3삭제',
  `archive_status` tinyint NOT NULL DEFAULT '0' COMMENT 'archive여부. 1 archive됨',
  `end_status` tinyint NOT NULL DEFAULT '0' COMMENT '0 상담원, 1 고객 (자동상담건수 체크를 위해)',
  `is_auto_end` tinyint DEFAULT '0',
  `end_check` tinyint DEFAULT '0',
  `title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '0' COMMENT '채팅제목, 아마 상품명정도 일듯',
  `ing_status` tinyint NOT NULL DEFAULT '1' COMMENT '0 응답대기 1답신대기 (상담원 기준)',
  `site_id` bigint unsigned NOT NULL,
  `manager_id` int NOT NULL,
  `counselor_id_1st` int DEFAULT NULL COMMENT '상담원 첫배정자',
  `counselor_id` int NOT NULL,
  `customer_id` int NOT NULL COMMENT '고객 아이디',
  `category_id` int NOT NULL COMMENT '대분류번호',
  `division_id` int NOT NULL COMMENT '중분류번호',
  `end_id1` int DEFAULT NULL COMMENT '종료분류1',
  `end_id2` int DEFAULT NULL COMMENT '종료분류2',
  `end_id3` int DEFAULT NULL COMMENT '종료분류3',
  `etc_assign` varchar(8) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '소분류 내용',
  `last_message_description` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '최종 채팅내용',
  `last_message_date` datetime NOT NULL COMMENT '최종 채팅내용 시간',
  `reg_date` datetime NOT NULL,
  `complate_date` datetime NOT NULL COMMENT '완료 시간',
  `delete_date` datetime NOT NULL COMMENT '삭제일시',
  `switch_counselor_date` datetime DEFAULT NULL COMMENT '상담원 변경일자',
  `flag` tinyint NOT NULL DEFAULT '7' COMMENT '1 red, 2 orange, 3 yellow, 4 green, 5 red, 6 grey',
  `division_idCopy` int DEFAULT NULL COMMENT '중분류번호',
  `postback` varchar(1024) DEFAULT NULL COMMENT 'postback URL',
  `postback_only` tinyint NOT NULL DEFAULT '0' COMMENT 'postback only, no emit',
  `out_api` tinyint NOT NULL DEFAULT '0' COMMENT '채널 1: 네이버, 2: 카카오',
  `today_init_counsel_time` time NOT NULL DEFAULT '00:00:00' COMMENT '당일 상담 초기화 시간',
  `today_lastst_counsel_date` datetime DEFAULT NULL COMMENT '상담원 마지막 상담 일자',
  `scenario_info` text COMMENT '시나리오 정보{sid:시나리오id,time:시간,type:시나리오상태값:data:채팅데이터}',
  PRIMARY KEY (`id`,`status`),
  KEY `site` (`site_id`),
  KEY `manager` (`manager_id`),
  KEY `counselor` (`counselor_id`),
  KEY `customer` (`customer_id`),
  KEY `chat_list_IDX_id` (`manager_id`,`counselor_id`,`customer_id`,`category_id`,`division_id`),
  KEY `chat_list_IDX_date` (`title`,`last_message_date`,`reg_date`,`complate_date`,`delete_date`),
  KEY `chat_list_IDX_status` (`status`,`ing_status`,`end_status`,`archive_status`,`flag`),
  KEY `index_complate_date` (`complate_date`),
  KEY `index_reg_date` (`reg_date`),
  KEY `index_status` (`status`),
  KEY `index_site_id_reg_date` (`site_id`,`reg_date`),
  KEY `index_site_id_complate_date` (`site_id`,`complate_date`),
  KEY `index_out_api` (`out_api`),
  KEY `chat_list_IDX_end_id` (`end_id1`,`end_id2`,`end_id3`),
  KEY `index_manager` (`manager_id`,`reg_date`),
  KEY `index_counselor_status` (`status`,`counselor_id`),
  KEY `index_manager_status` (`status`,`manager_id`),
  KEY `index_site_id_last_message_date` (`site_id`,`last_message_date`,`status`,`complate_date`,`ing_status`),
  KEY `index_counselor_status_regdate` (`counselor_id`,`status`,`reg_date`),
  KEY `index_manager_status_regdate` (`manager_id`,`status`,`reg_date`),
  KEY `index_counselor_status_complate_date` (`counselor_id`,`status`,`complate_date`),
  KEY `index_manager_status_complate_date` (`manager_id`,`status`,`complate_date`),
  KEY `index_status_reg_date_site_id` (`status`,`reg_date`,`site_id`),
  KEY `index_manager_id_last_message_date` (`manager_id`,`last_message_date`,`status`,`complate_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8 COMMENT='채팅방'
/*!50100 PARTITION BY RANGE (`status`)
(PARTITION ing VALUES LESS THAN (2) ENGINE = InnoDB,
 PARTITION `end` VALUES LESS THAN (4) ENGINE = InnoDB,
 PARTITION bot_end VALUES LESS THAN MAXVALUE ENGINE = InnoDB) */;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `chat_list_assign_history`
--

DROP TABLE IF EXISTS `chat_list_assign_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chat_list_assign_history` (
  `id` int NOT NULL AUTO_INCREMENT,
  `chat_list_id` char(32) NOT NULL DEFAULT '' COMMENT 'chat_list_id',
  `consult_type` tinyint(1) NOT NULL DEFAULT '0' COMMENT '0 :  수동 , 1 : 자동',
  `counselor_id` int NOT NULL DEFAULT '0' COMMENT '상담원 id',
  `counselor_id_change_id` int NOT NULL DEFAULT '0' COMMENT '변경된 상담원 id',
  `contsult_contents` varchar(255) DEFAULT NULL COMMENT '변경된 내용',
  `reg_date` datetime NOT NULL COMMENT '변경일',
  PRIMARY KEY (`id`),
  KEY `IDX_CHAT_LIST_ID` (`chat_list_id`),
  KEY `IDX_REG_DATE` (`reg_date`)
) ENGINE=InnoDB AUTO_INCREMENT=7073057 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `chat_list_assist_cursor`
--

DROP TABLE IF EXISTS `chat_list_assist_cursor`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chat_list_assist_cursor` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `chat_list_id` char(30) COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'chat_list.id',
  `chat_id` bigint NOT NULL COMMENT 'chat.id',
  `status` enum('wait','progress','error') COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'wait' COMMENT '처리 상태 (wait: 대기 / progress:처리중 / error: 오류)',
  `updated_at` datetime NOT NULL COMMENT '분석 시작 시간',
  PRIMARY KEY (`id`),
  UNIQUE KEY `ix_chat_list_id` (`chat_list_id`),
  KEY `ix_chat_id` (`chat_id`),
  KEY `ix_status` (`status`),
  KEY `ix_updated_at` (`updated_at`),
  KEY `ix_search` (`chat_list_id`,`status`,`updated_at`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=221973 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='AI가 분석한 상담방 메세지 커서';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `chat_list_category`
--

DROP TABLE IF EXISTS `chat_list_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chat_list_category` (
  `chat_list_id` char(30) NOT NULL,
  `category_id` int DEFAULT NULL,
  `category_name` varchar(100) DEFAULT NULL,
  `division_id` int DEFAULT NULL,
  `division_name` varchar(100) DEFAULT NULL,
  `etc_assign` varchar(100) DEFAULT NULL,
  `reg_datetime` datetime DEFAULT NULL,
  PRIMARY KEY (`chat_list_id`),
  KEY `chat_list_idx` (`chat_list_id`,`category_id`,`division_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='카테고리 매핑 정보';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `chat_list_end`
--

DROP TABLE IF EXISTS `chat_list_end`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chat_list_end` (
  `id` int unsigned NOT NULL AUTO_INCREMENT COMMENT '방종료 PK',
  `chat_list_id` char(32) NOT NULL DEFAULT '' COMMENT 'copy:chat_list.id',
  `status` char(1) NOT NULL DEFAULT '0' COMMENT 'copy:chat_list.status',
  `end_status` char(1) NOT NULL DEFAULT '0' COMMENT 'copy:chat_list.end_status',
  `ing_status` char(1) NOT NULL DEFAULT '0' COMMENT 'copy:chat_list.ing_status',
  `site_id` bigint unsigned NOT NULL COMMENT 'copy:chat_list.site_id',
  `manager_id` int NOT NULL COMMENT 'copy:chat_list.manager_id',
  `counselor_id` int NOT NULL COMMENT 'copy:chat_list.counselor_id',
  `counselor_id_1st` int NOT NULL COMMENT 'copy:chat_list.counselor_id_1st',
  `customer_id` int NOT NULL COMMENT 'copy:chat_list.customer_id',
  `category_id` int NOT NULL COMMENT 'copy:chat_list.category_id',
  `division_id` int NOT NULL COMMENT 'copy:chat_list.division_id',
  `last_message_description` tinytext NOT NULL COMMENT 'copy:chat_list.last_message_description',
  `last_message_date` datetime NOT NULL COMMENT 'copy:chat_list.last_message_date',
  `reg_date` datetime NOT NULL COMMENT 'copy:chat_list.reg_date',
  `complate_date` datetime NOT NULL COMMENT 'copy:chat_list.complate_date',
  `delete_date` datetime NOT NULL COMMENT 'copy:chat_list.delete_date',
  `switch_counselor_date` datetime DEFAULT NULL COMMENT 'copy:chat_list.switch_counselor_date',
  PRIMARY KEY (`id`),
  KEY `IX_chat_list_end_counselor` (`chat_list_id`,`site_id`,`manager_id`,`counselor_id`,`customer_id`,`category_id`,`division_id`),
  KEY `IX_chat_list_end_status` (`chat_list_id`,`status`,`end_status`,`ing_status`),
  KEY `IX_chat_list_end_datetime` (`chat_list_id`,`reg_date`,`complate_date`,`delete_date`)
) ENGINE=InnoDB AUTO_INCREMENT=118889553 DEFAULT CHARSET=utf8mb3 COMMENT='채팅방 종료 내역';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `chat_list_except`
--

DROP TABLE IF EXISTS `chat_list_except`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chat_list_except` (
  `id` int unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
  `chat_list_id` char(30) NOT NULL DEFAULT '' COMMENT '상담방 id',
  `auto_end_except` char(1) NOT NULL DEFAULT '' COMMENT '자동방종료 예외 여부(Y/N)',
  `counselor_id` int NOT NULL COMMENT '등록 상담원',
  `reg_date` datetime NOT NULL COMMENT '등록일(수정일)',
  PRIMARY KEY (`id`),
  UNIQUE KEY `idx_chat_list_id` (`chat_list_id`),
  KEY `idx_auto_end_except` (`auto_end_except`),
  KEY `idx_chat_list_id_auto_end` (`chat_list_id`,`auto_end_except`)
) ENGINE=InnoDB AUTO_INCREMENT=4727626 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `chat_list_extend`
--

DROP TABLE IF EXISTS `chat_list_extend`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chat_list_extend` (
  `chat_list_id` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `key` char(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT '',
  `site_id` bigint NOT NULL,
  `datetime` datetime NOT NULL,
  PRIMARY KEY (`chat_list_id`),
  KEY `index_search_key` (`key`,`chat_list_id`),
  KEY `index_site_id_key_value` (`key`,`site_id`,`value`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='룸 데이터의 추가 정보를 위한 테이블';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `chat_list_idx`
--

DROP TABLE IF EXISTS `chat_list_idx`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chat_list_idx` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `site_id` bigint unsigned NOT NULL COMMENT '사이트id',
  `key` varchar(45) NOT NULL DEFAULT '' COMMENT 'key',
  `value` varchar(255) NOT NULL DEFAULT '' COMMENT 'value',
  `chat_list_id` char(30) NOT NULL DEFAULT '' COMMENT '방번호',
  `t_users_id` int NOT NULL COMMENT '고객id',
  PRIMARY KEY (`id`),
  KEY `idx_key_value` (`site_id`,`key`,`value`),
  KEY `idx_chat_list_id` (`chat_list_id`),
  KEY `idx_t_users_id` (`t_users_id`)
) ENGINE=InnoDB AUTO_INCREMENT=64066238 DEFAULT CHARSET=utf8mb3 COMMENT='채팅방 파라미터 인덱스';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `chat_list_init`
--

DROP TABLE IF EXISTS `chat_list_init`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chat_list_init` (
  `id` char(30) NOT NULL COMMENT 'chat_list.id',
  `status_init` tinyint NOT NULL COMMENT '최초 생성시 chat_list.status',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8 COMMENT='채팅방 생성시 상태';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `chat_list_message_log`
--

DROP TABLE IF EXISTS `chat_list_message_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chat_list_message_log` (
  `id` int NOT NULL AUTO_INCREMENT,
  `kind` varchar(15) NOT NULL COMMENT '종류 (replyNotiAuto:고객이탈 자동알림, replyNoti: 고객이탈 수동알림, indiTalk: 개별톡, indiMsg: 개별문자)',
  `talk_send_message_id` bigint NOT NULL COMMENT '메시지 id (biz_talk.talk_send_message.id)',
  `chat_list_id` char(30) NOT NULL COMMENT '채팅방 id (chat_list.id)',
  `chat_id` bigint DEFAULT NULL COMMENT '채팅 id (chat.id)',
  `send_status` int DEFAULT NULL COMMENT '전송 상태 (-2: 접수대기, -1: 에러, 0: 접수, 1: 전송준비, 2: 전송대기, 3: 전송중, 4: 전송취소, 9: 완료)',
  `reg_date` datetime NOT NULL COMMENT '등록일시',
  `upd_date` datetime DEFAULT NULL COMMENT '수정일시',
  PRIMARY KEY (`id`),
  KEY `chat_list_id` (`chat_list_id`),
  KEY `chat_id` (`chat_id`),
  KEY `send_status` (`send_status`),
  KEY `chat_list_id_send_status` (`chat_list_id`,`send_status`),
  KEY `talk_send_message` (`talk_send_message_id`) USING BTREE,
  KEY `send_type` (`kind`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=174085 DEFAULT CHARSET=utf8mb3 COMMENT='채팅방의 알림톡, 문자 전송내역';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `chat_list_report`
--

DROP TABLE IF EXISTS `chat_list_report`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chat_list_report` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `chat_list_id` char(30) NOT NULL COMMENT 'chat_list.id',
  `type` varchar(5) NOT NULL COMMENT '유형 (FRT: 최초 응대, CCR: 상담원 연결 요청)',
  `report_at` datetime NOT NULL COMMENT '리포트 일시',
  `updated_at` datetime DEFAULT NULL COMMENT '수정일시',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `chat_list_id_type` (`chat_list_id`,`type`),
  KEY `created_at` (`report_at`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=29227923 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC COMMENT='상담방 리포트 테이블';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `chat_list_task`
--

DROP TABLE IF EXISTS `chat_list_task`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chat_list_task` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `chat_list_id` char(30) COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'chat_list.id',
  `task` text COLLATE utf8mb4_general_ci NOT NULL COMMENT '상담사가 수행해야 할 일',
  `request` text COLLATE utf8mb4_general_ci COMMENT '상세한 요청사항',
  `is_solve` tinyint(1) DEFAULT '0' COMMENT 'task의 해결 완료여부 (0: 미해결 / 1: 해결)',
  `status` tinyint NOT NULL DEFAULT '0' COMMENT '상태 (0: 답변 생성 준비 / 1: 답변 생성중 / 2: 답변 생성 완료 / 3: 답변 생성 실패)',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '생성 시간',
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '갱신 시간',
  PRIMARY KEY (`id`),
  KEY `ix_chat_list_id` (`chat_list_id`),
  KEY `ix_is_solve` (`is_solve`),
  KEY `ix_status` (`status`),
  KEY `ix_created_at` (`created_at`),
  KEY `ix_updated_at` (`updated_at`)
) ENGINE=InnoDB AUTO_INCREMENT=1202956 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='상담방에서 AI가 분석한 상담사 task';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `chat_list_task_assist`
--

DROP TABLE IF EXISTS `chat_list_task_assist`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chat_list_task_assist` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `chat_list_id` char(30) COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'chat_list.id',
  `task_id` bigint NOT NULL COMMENT 'chat_list_task.id',
  `answer_type` varchar(50) COLLATE utf8mb4_general_ci NOT NULL COMMENT '답변 유형 (sentence:자연어 답변 | template: 템플릿 연결)',
  `answer` text COLLATE utf8mb4_general_ci COMMENT '답변',
  `knowledge_list` json DEFAULT NULL COMMENT '답변 생성에 이용된 지식 목록',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '생성 시간',
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '갱신 시간',
  PRIMARY KEY (`id`),
  KEY `ix_chat_list_id` (`chat_list_id`),
  KEY `ix_task_id` (`task_id`),
  KEY `ix_answer_type` (`answer_type`),
  KEY `ix_created_at` (`created_at`)
) ENGINE=InnoDB AUTO_INCREMENT=219364 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='상담방에서 AI가 생성한 상담사 task별 답변';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `chat_list_task_opinion`
--

DROP TABLE IF EXISTS `chat_list_task_opinion`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chat_list_task_opinion` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `site_id` bigint unsigned NOT NULL COMMENT 'site_id',
  `chat_list_id` char(30) COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'chat_list.id',
  `task_id` bigint NOT NULL COMMENT 'chat_list_task.id',
  `assist_id` bigint NOT NULL COMMENT 'chat_list_task_assist.id',
  `answer_type` varchar(50) COLLATE utf8mb4_general_ci NOT NULL COMMENT '답변 유형 (sentence:자연어 답변 | template: 템플릿 연결)',
  `answer` text COLLATE utf8mb4_general_ci COMMENT '답변',
  `knowledge_list` json DEFAULT NULL COMMENT '답변 생성에 이용된 지식 목록',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '생성 시간',
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '갱신 시간',
  PRIMARY KEY (`id`),
  KEY `ix_site_id` (`site_id`),
  KEY `ix_chat_list_id` (`chat_list_id`),
  KEY `ix_task_id` (`task_id`),
  KEY `ix_assist_id` (`assist_id`),
  KEY `ix_answer_type` (`answer_type`),
  KEY `ix_created_at` (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='상담사 AI Assistant 의견 접수';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `chat_list_ver`
--

DROP TABLE IF EXISTS `chat_list_ver`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chat_list_ver` (
  `id` char(30) NOT NULL COMMENT '채팅방 id (chat_list.id)`',
  `ver` tinyint(1) NOT NULL COMMENT '채팅방 버전(2: 웹채팅v2)',
  PRIMARY KEY (`id`),
  KEY `ver` (`ver`),
  KEY `versioned_chat_list` (`id`,`ver`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 ROW_FORMAT=COMPRESSED COMMENT='채팅방 생성시 버전';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `chat_quota`
--

DROP TABLE IF EXISTS `chat_quota`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chat_quota` (
  `id` int NOT NULL AUTO_INCREMENT,
  `chat_request_id` int NOT NULL COMMENT '상담요청 번호',
  `chat_list_id` char(30) NOT NULL DEFAULT '' COMMENT '연결된 채팅방 아이디',
  `counselor_id` int NOT NULL COMMENT '상담원 아이디',
  `quota_date` datetime NOT NULL COMMENT '할당일시',
  `quota_updated` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '마지막 수정일자',
  PRIMARY KEY (`id`),
  KEY `chat_request_id` (`chat_request_id`),
  KEY `chat_list_id` (`chat_list_id`),
  KEY `counselor_id` (`counselor_id`),
  KEY `quota_updated` (`quota_updated`),
  KEY `idx_counselor_updated` (`counselor_id`,`quota_updated`)
) ENGINE=InnoDB AUTO_INCREMENT=124996518 DEFAULT CHARSET=utf8mb3 COMMENT='상담 할당';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `chat_quota_insert` AFTER INSERT ON `chat_quota` FOR EACH ROW BEGIN 
INSERT INTO chat_quota_updated_microtime VALUES (NEW.chat_list_id, now(6)); 
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `chat_quota_updated_microtime`
--

DROP TABLE IF EXISTS `chat_quota_updated_microtime`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chat_quota_updated_microtime` (
  `chat_list_id` char(30) NOT NULL COMMENT '연결된 채팅방 아이디',
  `quota_updated_microtime` datetime(6) DEFAULT NULL COMMENT '마지막 수정일자',
  PRIMARY KEY (`chat_list_id`),
  KEY `index_datetime` (`chat_list_id`,`quota_updated_microtime`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='최종할당';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `chat_relation`
--

DROP TABLE IF EXISTS `chat_relation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chat_relation` (
  `id` int NOT NULL AUTO_INCREMENT,
  `chat_list_id` char(30) NOT NULL DEFAULT '',
  `counselor_id` int NOT NULL COMMENT '상대 상담원아이디',
  `type` char(4) NOT NULL DEFAULT '' COMMENT 'site type',
  `status` int NOT NULL DEFAULT '1' COMMENT '1진행, 2종료',
  `ing_status` char(1) NOT NULL DEFAULT '0' COMMENT '0답변확인-상담원, 1응답확인-협력업체 (상담원 기준)',
  `socket_room_id` char(30) NOT NULL COMMENT '소켓방번호',
  `end_status` char(1) NOT NULL DEFAULT '0' COMMENT '0 상담원(나), 1 요청상담원',
  `end_date` datetime NOT NULL COMMENT '상담종료일시',
  `push_userid` int NOT NULL COMMENT '푸시유저번호',
  PRIMARY KEY (`id`),
  KEY `chat_list_id` (`chat_list_id`),
  KEY `cid` (`counselor_id`)
) ENGINE=InnoDB AUTO_INCREMENT=251 DEFAULT CHARSET=utf8mb3 COMMENT='상담방 상대 상담원 번호';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `chat_request`
--

DROP TABLE IF EXISTS `chat_request`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chat_request` (
  `id` int NOT NULL AUTO_INCREMENT,
  `users_id` int NOT NULL COMMENT '고객 아이디',
  `uuid` varchar(80) DEFAULT NULL,
  `nickname` varchar(50) DEFAULT NULL,
  `out_api` tinyint DEFAULT '0',
  `site_id` bigint unsigned NOT NULL COMMENT '사이트번호',
  `company_type` char(5) NOT NULL COMMENT 'D 택배, S 쇼핑',
  `company_code` char(10) NOT NULL DEFAULT '' COMMENT 'code 테이블의 번호',
  `parcel_number` varchar(40) NOT NULL DEFAULT '98395132065' COMMENT '배송장번호',
  `order_number` varchar(100) NOT NULL COMMENT '상품 주문번호, ENGINE 01,03 인 경우만 입력',
  `parcel_company_code` char(2) NOT NULL DEFAULT '06' COMMENT 'type 01,03 인 경우만 입력, 택배사 코드',
  `parcel_company_type` char(2) NOT NULL DEFAULT 'D' COMMENT 'type과 중복되는 필드. ',
  `product_info` text NOT NULL COMMENT '상품정보',
  `payload` text NOT NULL COMMENT '첫번째로 전송할 메세지, type에 따라 내용 또는 이미지주소',
  `title` varchar(100) NOT NULL COMMENT '채팅방 제목',
  `payload_type` char(20) NOT NULL COMMENT 'text, image',
  `status` tinyint NOT NULL DEFAULT '0' COMMENT '0 할당대기, 1 할당완료',
  `userid` int NOT NULL COMMENT 'ims01의 USERID',
  `category_id` int NOT NULL,
  `division_id` int NOT NULL,
  `usergb` char(3) NOT NULL DEFAULT '' COMMENT '어디서왔는지 I 아이폰, S 스마트택배',
  `reg_date` datetime DEFAULT NULL COMMENT '상담 요청 일시',
  `quota_date` datetime DEFAULT NULL COMMENT '할당일시',
  `user_parameter` varchar(200) NOT NULL DEFAULT '' COMMENT '커스텀 파라미터',
  `push_company_id` int NOT NULL COMMENT '푸시발송용 회사고유번호',
  `push_user_id` int NOT NULL COMMENT '푸시발송용 사용자번호',
  `app_hash` varchar(150) NOT NULL DEFAULT '',
  `app_ver` varchar(20) NOT NULL DEFAULT '',
  `phone_os` varchar(20) NOT NULL DEFAULT '',
  `phone_model` varchar(20) NOT NULL DEFAULT '',
  `phone_os_ver` varchar(20) NOT NULL DEFAULT '',
  `phone_telecomm` varchar(20) NOT NULL DEFAULT '',
  `parameter1` varchar(20) NOT NULL DEFAULT '',
  `parameter2` varchar(20) NOT NULL DEFAULT '',
  `parameter3` varchar(20) NOT NULL DEFAULT '',
  `parameter4` varchar(20) NOT NULL DEFAULT '',
  `parameter5` varchar(20) NOT NULL DEFAULT '',
  `parameter6` varchar(20) NOT NULL DEFAULT '',
  `parameter7` varchar(20) NOT NULL DEFAULT '',
  `parameter8` varchar(20) NOT NULL DEFAULT '',
  `parameter9` varchar(20) NOT NULL DEFAULT '',
  `parameter10` varchar(20) NOT NULL DEFAULT '',
  `postback` varchar(1024) DEFAULT NULL COMMENT 'postback URL',
  `postback_only` tinyint DEFAULT NULL COMMENT 'postback only, no emit',
  `today_init_counsel_time` time DEFAULT '00:00:00' COMMENT '당일상담 초기화시간',
  `syn_token` varchar(255) NOT NULL DEFAULT '' COMMENT '채팅요청시 토큰인증처리 사용시 토큰값',
  PRIMARY KEY (`id`),
  KEY `site` (`site_id`),
  KEY `users_id` (`users_id`),
  KEY `idx_push_user_id` (`push_user_id`),
  KEY `idx_userbase_push_user_id` (`push_company_id`,`app_hash`,`phone_os`),
  KEY `idx_uuid` (`uuid`),
  KEY `idx_parcel_number` (`parcel_number`)
) ENGINE=InnoDB AUTO_INCREMENT=126226771 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8 COMMENT='고객 상담요청, 할당전 ';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `chat_request_info`
--

DROP TABLE IF EXISTS `chat_request_info`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chat_request_info` (
  `chat_request_id` int NOT NULL,
  `info_key` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL,
  `info_value` text CHARACTER SET utf8mb4 COLLATE utf8mb4_bin,
  `reg_date` datetime DEFAULT NULL,
  `upd_date` datetime DEFAULT NULL,
  UNIQUE KEY `chat_request_id_info_key` (`chat_request_id`,`info_key`) USING BTREE,
  KEY `chat_request_id` (`chat_request_id`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 ROW_FORMAT=DYNAMIC COMMENT='고객 상담요청, 할당전 - 파라메터 확장 테이블';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `chat_send_fail`
--

DROP TABLE IF EXISTS `chat_send_fail`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chat_send_fail` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `msg_id` varchar(50) NOT NULL,
  `channel_type` char(1) NOT NULL DEFAULT '1' COMMENT '''해피톡0,카카오1,네이버2,라인3''',
  `error_code` varchar(45) NOT NULL,
  `error_msg` varchar(255) DEFAULT '' COMMENT '에러메시지',
  `error_msg_conv` varchar(255) DEFAULT '' COMMENT '에러메시지 한글변환',
  `reg_datetime` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_chat_id` (`msg_id`),
  KEY `idx_chat_id_type` (`msg_id`,`channel_type`)
) ENGINE=InnoDB AUTO_INCREMENT=376299 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `chat_summary`
--

DROP TABLE IF EXISTS `chat_summary`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chat_summary` (
  `summary_id` bigint NOT NULL AUTO_INCREMENT COMMENT '요약 고유 ID',
  `site_id` bigint NOT NULL COMMENT '사이트/테넌트 ID',
  `room_id` char(30) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '채팅방 고유 ID',
  `counselor_id` int NOT NULL COMMENT '상담사 ID',
  `summary_type` varchar(1) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '요약 유형 (W: 상담중 전체요약, E: 종료 후 전체 요약, T: 상담중 오늘의 요약, C: 카테고리 생성 요약)',
  `title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '요약 제목 (in_session 요약에만 해당)',
  `summary_text` text COLLATE utf8mb4_unicode_ci COMMENT '요약 전체 텍스트 (end_summary 요약에만 해당)',
  `user_sentiment` varchar(1) COLLATE utf8mb4_unicode_ci DEFAULT 'U' COMMENT '사용자의 감정 분석 결과 (P:긍정/N:부정/U:중립)',
  `tags` json DEFAULT NULL,
  `category_id` int DEFAULT NULL,
  `sub_category_id` int DEFAULT NULL,
  `llm_model` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '사용된 LLM 모델명 (예: gemini-2.0-flash)',
  `trace_id` char(36) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'LLM 응답 추적용 Trace ID(UUID)',
  `prompt_tokens` int DEFAULT NULL COMMENT 'LLM 입력 토큰 수',
  `completion_tokens` int DEFAULT NULL COMMENT 'LLM 응답 토큰 수',
  `user_feedback` varchar(1) COLLATE utf8mb4_unicode_ci DEFAULT 'N' COMMENT '상담요약에 대한 사용자 피드백 (L: 좋아요 / D: 싫어요 / N: 미응답)',
  `allow_training` varchar(1) COLLATE utf8mb4_unicode_ci DEFAULT 'N' COMMENT 'AI 학습 사용 허용 여부 (Y: 허용 / N: 비허용)',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '생성 일시',
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '수정 일시',
  `created_by` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '생성자 ID',
  `updated_by` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '수정자 ID',
  `deleted_by` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '삭제자 ID',
  `delete_yn` char(1) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'N' COMMENT '상담요약 삭제여부',
  `fail_yn` char(1) COLLATE utf8mb4_unicode_ci DEFAULT 'N' COMMENT '요약 일부 실패 여부',
  PRIMARY KEY (`summary_id`),
  KEY `idx_chat_summary_optimized` (`site_id`,`summary_type`,`counselor_id`,`delete_yn`,`created_at` DESC),
  KEY `idx_room_site` (`room_id`,`site_id`),
  KEY `idx_site_room_type` (`site_id`,`room_id`,`summary_type`),
  KEY `idx_site_type_counselor_created` (`site_id`,`summary_type`,`counselor_id`,`created_at` DESC),
  KEY `idx_site_type_counselor_updated` (`site_id`,`summary_type`,`counselor_id`,`updated_at` DESC),
  KEY `idx_site_type_room_updated` (`site_id`,`summary_type`,`room_id`,`updated_at` DESC,`created_at` DESC),
  KEY `idx_summary_site` (`summary_id`,`site_id`),
  KEY `idx_trace` (`trace_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2763 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='상담 세션 요약 메인 테이블';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `chat_summary_item`
--

DROP TABLE IF EXISTS `chat_summary_item`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chat_summary_item` (
  `item_id` bigint NOT NULL AUTO_INCREMENT COMMENT '요약 항목 고유 ID',
  `summary_id` bigint NOT NULL COMMENT 'chat_summary 테이블의 summary_id 참조 (FK)',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '생성 일시',
  `user_request` text COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '사용자의 요청 또는 불만',
  `counselor_response` text COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '상담사의 응답 요약',
  `user_sentiment` varchar(1) COLLATE utf8mb4_unicode_ci DEFAULT 'U' COMMENT '사용자의 감정 분석 결과 (P:긍정/N:부정/U:중립)',
  `chat_id` bigint DEFAULT NULL COMMENT '관련된 채팅 ID ',
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '수정 일시',
  `created_by` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '생성자 ID',
  PRIMARY KEY (`item_id`),
  KEY `idx_sentiment` (`user_sentiment`),
  KEY `idx_summary_created` (`summary_id`,`created_at`),
  CONSTRAINT `chat_summary_item_ibfk_1` FOREIGN KEY (`summary_id`) REFERENCES `chat_summary` (`summary_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=853 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='상담 요약 항목 테이블 (in_session 전용)';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `chat_system_message`
--

DROP TABLE IF EXISTS `chat_system_message`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chat_system_message` (
  `id` int unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
  `keyword` char(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'trigger keyword',
  `message` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'keyword 감지 시 발화되는 메시지',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'created at',
  `updated_at` datetime DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP COMMENT 'updated at',
  PRIMARY KEY (`id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=35 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='채팅 데이터 내 요구조건의 키워드가 있을 경우 시스템 메시지를 발화';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `chat_temp`
--

DROP TABLE IF EXISTS `chat_temp`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chat_temp` (
  `ct_id` int unsigned NOT NULL AUTO_INCREMENT,
  `site_id` bigint DEFAULT NULL,
  `sns_type` char(3) DEFAULT NULL,
  `user_key` varchar(100) DEFAULT NULL,
  `sender_key` varchar(100) DEFAULT NULL,
  `site_uid` varchar(255) DEFAULT NULL,
  `referer` varchar(255) DEFAULT NULL,
  `category_id` int DEFAULT NULL,
  `division_id` int DEFAULT NULL,
  `title` varchar(255) DEFAULT NULL,
  `parcel_number` varchar(255) DEFAULT NULL,
  `parcel_company_type` varchar(255) DEFAULT NULL,
  `parcel_company_code` varchar(255) DEFAULT NULL,
  `order_number` varchar(255) DEFAULT NULL,
  `product_number` varchar(255) DEFAULT NULL,
  `app_ver` varchar(20) DEFAULT '',
  `phone_os` varchar(20) DEFAULT NULL,
  `phone_model` varchar(20) DEFAULT NULL,
  `phone_os_ver` varchar(20) DEFAULT NULL,
  `phone_telecomm` varchar(20) DEFAULT NULL,
  `app_hash` varchar(20) DEFAULT NULL,
  `parameter1` varchar(255) DEFAULT NULL,
  `parameter2` varchar(255) DEFAULT NULL,
  `parameter3` varchar(255) DEFAULT NULL,
  `parameter4` varchar(255) DEFAULT NULL,
  `parameter5` varchar(255) DEFAULT NULL,
  `parameter6` varchar(255) DEFAULT NULL,
  `parameter7` varchar(255) DEFAULT NULL,
  `parameter8` varchar(255) DEFAULT NULL,
  `parameter9` varchar(255) DEFAULT NULL,
  `parameter10` varchar(255) DEFAULT NULL,
  `ct_reg_datetime` datetime DEFAULT NULL,
  PRIMARY KEY (`ct_id`),
  UNIQUE KEY `site_id` (`site_id`,`sns_type`,`user_key`)
) ENGINE=InnoDB AUTO_INCREMENT=62699579 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `chat_temp_extra`
--

DROP TABLE IF EXISTS `chat_temp_extra`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chat_temp_extra` (
  `id` int unsigned NOT NULL AUTO_INCREMENT COMMENT '고유번호(자동)',
  `ct_id` int unsigned NOT NULL COMMENT 'chat_temp 테이블의 ct_id 필드값 (참조키)',
  `ext_key` varchar(45) COLLATE utf8mb4_general_ci NOT NULL COMMENT '임시 정보 Key',
  `ext_category` varchar(45) COLLATE utf8mb4_general_ci NOT NULL COMMENT '임시 정보 종류',
  `ext_data` text COLLATE utf8mb4_general_ci COMMENT '임시 정보 데이터',
  `ext_order` varchar(20) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '정렬이 필요한 경우 사용하기 위한 필드',
  `ext_time` datetime(6) NOT NULL COMMENT '등록/수정 시간',
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_ct_id_key` (`ct_id`,`ext_key`,`ext_category`),
  KEY `idx_ct_ex_id_category` (`ct_id`,`ext_category`,`ext_order`,`ext_time`),
  CONSTRAINT `chat_temp_extra_fk_1` FOREIGN KEY (`ct_id`) REFERENCES `chat_temp` (`ct_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=42928825 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='chat_temp 테이블의 자식 테이블로 방생성 전 임시로 저장되어야 하는 정보를 다루기 위한 테이블';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `chat_toss_contents`
--

DROP TABLE IF EXISTS `chat_toss_contents`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chat_toss_contents` (
  `id` int NOT NULL AUTO_INCREMENT,
  `chat_list_id` char(30) NOT NULL DEFAULT '',
  `socket_room_id` char(30) NOT NULL COMMENT '소켓방번호',
  `from_id` int NOT NULL,
  `to_id` int NOT NULL,
  `type` char(1) NOT NULL DEFAULT 'C' COMMENT 'C채팅, M메모',
  `user_type` char(1) NOT NULL DEFAULT 'H' COMMENT 'H상담원, B상담원봇, Q템플릿질문, A템플릿답변, 1택배타상담원. 2상품타상담원',
  `contents` text COMMENT '채팅내용',
  `contents_type` varchar(15) DEFAULT 'text' COMMENT '컨텐츠타입 image, text',
  `status` char(2) NOT NULL DEFAULT '1' COMMENT 'STATE_USER_SENT = 1,    STATE_COUNTERPART_RECEIVED = 2,STATE_COUNTERPART_RECEIVED_NOTIFIED = 3, STATE_COUNTERPART_READ = 4, STATE_COUNTERPART_READ_NOTIFIED = 5, STATE_DELETED = 21',
  `counterpart_status` char(2) NOT NULL DEFAULT '11' COMMENT 'STATE_COUNTERPART_SENT = 11, STATE_USER_RECEIVED = 12, STATE_USER_READ = 13, STATE_DELETED = 21',
  `send_date` datetime DEFAULT NULL COMMENT '보낸 일시',
  `receive_date` datetime DEFAULT NULL COMMENT '받은 일시',
  `read_date` datetime DEFAULT NULL COMMENT '읽은 일시',
  `fail_date` datetime DEFAULT NULL COMMENT 'out_api 전송실패 일시',
  `msg_id` varchar(50) NOT NULL COMMENT 'msg_id',
  `seq` int DEFAULT NULL,
  `is_today_first_counsel` tinyint NOT NULL DEFAULT '0' COMMENT '당일 상담원 최초 상담여부',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9221170 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `chatbot_assign_list`
--

DROP TABLE IF EXISTS `chatbot_assign_list`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chatbot_assign_list` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `site_id` bigint NOT NULL,
  `out_api` tinyint(1) NOT NULL,
  `user_key` varchar(100) NOT NULL,
  `sender_key` varchar(100) NOT NULL,
  `chat_list_id` char(30) NOT NULL DEFAULT '',
  `request_chatbot_id` char(30) NOT NULL DEFAULT '',
  `chatbot_id` char(30) NOT NULL DEFAULT '',
  `reg_datetime` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_user_chat_list` (`site_id`,`out_api`,`user_key`,`sender_key`,`chat_list_id`),
  KEY `idx_chat_list_chatbot` (`chat_list_id`,`chatbot_id`)
) ENGINE=InnoDB AUTO_INCREMENT=106996647 DEFAULT CHARSET=utf8mb3 COMMENT='챗봇 배정 목록';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `chatbot_last_mail_send`
--

DROP TABLE IF EXISTS `chatbot_last_mail_send`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chatbot_last_mail_send` (
  `site_id` bigint NOT NULL COMMENT '사이트 아이디',
  `feature` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '기능코드 (ChatbotMailFeatureConst.php 코드 정의)',
  `last_send_microtime` datetime(6) DEFAULT NULL COMMENT '마지막 메일 발송 일시 (마이크로타임)',
  PRIMARY KEY (`site_id`,`feature`),
  KEY `chatbot_last_mail_send_last_send_microtime_index` (`last_send_microtime`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='챗봇 관련 마지막 메일 발송';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `chatbot_time_setting`
--

DROP TABLE IF EXISTS `chatbot_time_setting`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chatbot_time_setting` (
  `site_id` bigint NOT NULL,
  `cts_default` tinyint(1) DEFAULT '0' COMMENT '0 : 항시 챗봇 응대 , 1 : 일별 응대 설정',
  `cts_week_time` tinyint(1) DEFAULT '0' COMMENT '주중 , 0 : 24시간 챗봇 응대 , 1 : 근무시간 외 챗봇 응대  , 2 : 근무시간 내 챗봇 응대',
  `cts_week_btn_counselor` tinyint(1) DEFAULT '1' COMMENT '주중 , 1 : 상담원 연결 버튼 on , 0 :   상담원 연결 버튼 off',
  `cts_saturday_time` tinyint(1) DEFAULT '0' COMMENT '토 , 0 : 24시간 챗봇 응대 , 1 : 근무시간 외 챗봇 응대 , 2 : 근무시간 내 챗봇 응대',
  `cts_saturday_btn_counselor` tinyint(1) DEFAULT '1' COMMENT '토 , 1 : 상담원 연결 버튼 on , 0 :   상담원 연결 버튼 off',
  `cts_sunday_time` tinyint(1) DEFAULT '0' COMMENT '일 , 0 : 24시간 챗봇 응대 , 1 : 근무시간 외 챗봇 응대 , 2 : 근무시간 내 챗봇 응대',
  `cts_sunday_btn_counselor` tinyint(1) DEFAULT '1' COMMENT '일 , 1 : 상담원 연결 버튼 on , 0 :   상담원 연결 버튼 off',
  `cts_reg_date` datetime DEFAULT NULL COMMENT '등록일',
  `cts_up_reg_date` datetime DEFAULT NULL COMMENT '수정일',
  PRIMARY KEY (`site_id`),
  KEY `cts_reg_date` (`cts_reg_date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `chatroom_info`
--

DROP TABLE IF EXISTS `chatroom_info`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chatroom_info` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT 'id',
  `site_id` bigint NOT NULL COMMENT '사이트 ID',
  `info_key` varchar(45) NOT NULL COMMENT '고객정보 노출항목',
  `info_yn` char(1) NOT NULL DEFAULT 'N' COMMENT '설정유무',
  `reg_date` datetime NOT NULL COMMENT '적용일시',
  `reg_update` datetime NOT NULL COMMENT '수정일시',
  PRIMARY KEY (`id`),
  UNIQUE KEY `site_id_info_key` (`site_id`,`info_key`),
  KEY `idx_site_id_info_key` (`site_id`,`info_key`)
) ENGINE=InnoDB AUTO_INCREMENT=925 DEFAULT CHARSET=utf8mb3 COMMENT='상담방 노출 정보';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ci_sessions`
--

DROP TABLE IF EXISTS `ci_sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ci_sessions` (
  `session_id` varchar(40) NOT NULL DEFAULT '0',
  `ip_address` varchar(16) NOT NULL DEFAULT '0',
  `user_agent` varchar(120) NOT NULL,
  `last_activity` int unsigned NOT NULL DEFAULT '0',
  `user_data` text NOT NULL,
  PRIMARY KEY (`session_id`),
  KEY `last_activity_idx` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ci_sessions_happytalk`
--

DROP TABLE IF EXISTS `ci_sessions_happytalk`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ci_sessions_happytalk` (
  `session_id` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `ip_address` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `user_agent` varchar(300) COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int unsigned NOT NULL DEFAULT '0',
  `user_data` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint NOT NULL DEFAULT '0' COMMENT 'users.id',
  `expire_at` int unsigned NOT NULL DEFAULT '0' COMMENT '세션 만료시각',
  PRIMARY KEY (`session_id`),
  KEY `last_activity_idx` (`last_activity`),
  KEY `user_id` (`user_id`),
  KEY `expire_at` (`expire_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='해피톡 세션 테이블';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ci_sessions_smurf`
--

DROP TABLE IF EXISTS `ci_sessions_smurf`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ci_sessions_smurf` (
  `session_id` varchar(40) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `ip_address` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '0',
  `user_agent` varchar(300) COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int unsigned NOT NULL DEFAULT '0',
  `user_data` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint NOT NULL DEFAULT '0' COMMENT 'ht_admin.id',
  `expire_at` int NOT NULL DEFAULT '0' COMMENT '세션 만료시각',
  PRIMARY KEY (`session_id`),
  KEY `last_activity_idx` (`last_activity`),
  KEY `user_id` (`user_id`),
  KEY `expire_at` (`expire_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='스머프 세션 테이블';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `counselor_ai_feature`
--

DROP TABLE IF EXISTS `counselor_ai_feature`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `counselor_ai_feature` (
  `counselor_id` int NOT NULL COMMENT '상담사 users_id',
  `site_id` bigint unsigned NOT NULL COMMENT 'site_id',
  `use_ai_assistant` tinyint(1) DEFAULT '0' COMMENT '사용여부 (0: 비사용 / 1: 사용)',
  PRIMARY KEY (`counselor_id`),
  KEY `ix_site_id` (`site_id`),
  KEY `ix_use_ai_assistant` (`use_ai_assistant`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='상담사 AI 기능 사용여부';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `counselor_assign`
--

DROP TABLE IF EXISTS `counselor_assign`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `counselor_assign` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `pid` int DEFAULT '0' COMMENT '대분류번호(id). 대분류일경우 0',
  `site_id` bigint unsigned DEFAULT NULL COMMENT '사이트번호',
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL COMMENT '분류명',
  `sort` tinyint DEFAULT '0' COMMENT '순서',
  `use` char(1) DEFAULT 'Y' COMMENT 'Y사용, N미사용',
  PRIMARY KEY (`id`),
  KEY `pid` (`pid`),
  KEY `ix_site_using` (`site_id`,`use`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=201372 DEFAULT CHARSET=utf8mb3 COMMENT='상담분류';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `counselor_auto_message`
--

DROP TABLE IF EXISTS `counselor_auto_message`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `counselor_auto_message` (
  `idx` int NOT NULL AUTO_INCREMENT COMMENT 'idx',
  `site_id` bigint unsigned NOT NULL COMMENT 'site_id',
  `counselor_id` int DEFAULT NULL COMMENT '상담원id',
  `auto_message_use` char(1) COLLATE utf8mb4_general_ci DEFAULT 'N' COMMENT '자동응답메세지 사용여부',
  `date_range_use` char(1) COLLATE utf8mb4_general_ci DEFAULT 'N' COMMENT '상시형 : N',
  `start_date` datetime DEFAULT NULL COMMENT '기간설정 시작일',
  `end_date` datetime DEFAULT NULL COMMENT '기간설정 마지막일',
  `message_contents` text COLLATE utf8mb4_general_ci NOT NULL COMMENT '자동응답메세지',
  `counselor_image` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '첨부이지미',
  `counselor_image_name` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '이미지 명',
  `reg_date` datetime DEFAULT NULL COMMENT '기간설정 시작일',
  `up_date` datetime DEFAULT NULL COMMENT '기간설정 마지막일',
  PRIMARY KEY (`idx`),
  KEY `idx_counselor_id` (`counselor_id`),
  KEY `idx_site_id` (`site_id`),
  KEY `idx_users` (`site_id`,`counselor_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4260 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='상담원별 자동응답메세지';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `counselor_chat_limit`
--

DROP TABLE IF EXISTS `counselor_chat_limit`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `counselor_chat_limit` (
  `counselor_id` int NOT NULL DEFAULT '0' COMMENT '상담원 일련번호',
  `site_id` bigint NOT NULL DEFAULT '0' COMMENT '사이트번호',
  `limit` int DEFAULT NULL COMMENT '최대 상담건수',
  PRIMARY KEY (`counselor_id`,`site_id`),
  KEY `Index_site_id` (`site_id`),
  KEY `Index_counselor_id` (`counselor_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='상담원 최대 상담 건수';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `counselor_direct`
--

DROP TABLE IF EXISTS `counselor_direct`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `counselor_direct` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `site_id` bigint NOT NULL COMMENT 'site id',
  `assign_id` int NOT NULL COMMENT '상담분류 대 카테고리 counselor_assign id',
  `manager_id` int NOT NULL DEFAULT '0' COMMENT '매니저 users id 0 전체 임의 분배',
  `counselor_id` int NOT NULL DEFAULT '0' COMMENT '상담원 users id 전체 임의 분배',
  `reg_date` datetime DEFAULT NULL COMMENT '등록일',
  PRIMARY KEY (`id`),
  UNIQUE KEY `site_id` (`site_id`,`assign_id`)
) ENGINE=InnoDB AUTO_INCREMENT=8968 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `counselor_direct_assign`
--

DROP TABLE IF EXISTS `counselor_direct_assign`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `counselor_direct_assign` (
  `counselor_direct_id` int unsigned NOT NULL DEFAULT '0' COMMENT 'counselor_direct_id',
  `manager_id` int unsigned NOT NULL DEFAULT '0' COMMENT '매니저 users id 0 전체 임의 분배',
  `counselor_id` int unsigned NOT NULL DEFAULT '0' COMMENT '상담원 users id 전체 임의 분배',
  `reg_datetime` datetime DEFAULT NULL COMMENT '등록일',
  PRIMARY KEY (`counselor_direct_id`,`manager_id`,`counselor_id`),
  KEY `Index_counselor_direct_id` (`counselor_direct_id`),
  KEY `Index_manager_id` (`manager_id`),
  KEY `Index_counselor_id` (`counselor_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `counselor_direct_assign_test`
--

DROP TABLE IF EXISTS `counselor_direct_assign_test`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `counselor_direct_assign_test` (
  `counselor_direct_id` int unsigned NOT NULL DEFAULT '0' COMMENT 'counselor_direct_id',
  `manager_id` int unsigned NOT NULL DEFAULT '0' COMMENT '매니저 users id 0 전체 임의 분배',
  `counselor_id` int unsigned NOT NULL DEFAULT '0' COMMENT '상담원 users id 전체 임의 분배',
  `reg_datetime` datetime DEFAULT NULL COMMENT '등록일',
  PRIMARY KEY (`counselor_direct_id`,`manager_id`,`counselor_id`),
  KEY `Index_counselor_direct_id` (`counselor_direct_id`),
  KEY `Index_manager_id` (`manager_id`),
  KEY `Index_counselor_id` (`counselor_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `counselor_direct_back`
--

DROP TABLE IF EXISTS `counselor_direct_back`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `counselor_direct_back` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `site_id` bigint NOT NULL COMMENT 'site id',
  `assign_id` int NOT NULL COMMENT '상담분류 대 카테고리 counselor_assign id',
  `manager_id` int NOT NULL DEFAULT '0' COMMENT '매니저 users id 0 전체 임의 분배',
  `counselor_id` int NOT NULL DEFAULT '0' COMMENT '상담원 users id 전체 임의 분배',
  `reg_date` datetime DEFAULT NULL COMMENT '등록일',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=100 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `counselor_direct_division`
--

DROP TABLE IF EXISTS `counselor_direct_division`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `counselor_direct_division` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `site_id` bigint NOT NULL COMMENT 'site id',
  `assign_id` int NOT NULL COMMENT '상담분류 대 카테고리 counselor_assign id',
  `manager_id` int NOT NULL DEFAULT '0' COMMENT '사용안함 - 매니저 users id 0 전체 임의 분배',
  `counselor_id` int NOT NULL DEFAULT '0' COMMENT '사용안함 - 상담원 users id 전체 임의 분배',
  `reg_date` datetime DEFAULT NULL COMMENT '등록일',
  PRIMARY KEY (`id`),
  UNIQUE KEY `site_id` (`site_id`,`assign_id`)
) ENGINE=InnoDB AUTO_INCREMENT=182 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `counselor_direct_test`
--

DROP TABLE IF EXISTS `counselor_direct_test`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `counselor_direct_test` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `site_id` bigint NOT NULL COMMENT 'site id',
  `assign_id` int NOT NULL COMMENT '상담분류 대 카테고리 counselor_assign id',
  `manager_id` int NOT NULL DEFAULT '0' COMMENT '사용안함 - 매니저 users id 0 전체 임의 분배',
  `counselor_id` int NOT NULL DEFAULT '0' COMMENT '사용안함 - 상담원 users id 전체 임의 분배',
  `reg_date` datetime DEFAULT NULL COMMENT '등록일',
  PRIMARY KEY (`id`),
  UNIQUE KEY `site_id` (`site_id`,`assign_id`)
) ENGINE=InnoDB AUTO_INCREMENT=182 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `counselor_environment`
--

DROP TABLE IF EXISTS `counselor_environment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `counselor_environment` (
  `counselor_id` bigint NOT NULL COMMENT '상담사 아이디',
  `site_id` bigint NOT NULL COMMENT '사이트 아이디',
  `environment` json NOT NULL COMMENT '상담사 설정 정보(JSON)',
  PRIMARY KEY (`counselor_id`,`site_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci COMMENT='상담사 설정 정보';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `counselor_login_out`
--

DROP TABLE IF EXISTS `counselor_login_out`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `counselor_login_out` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `site_id` bigint NOT NULL COMMENT 'site id',
  `counselor_id` int NOT NULL COMMENT 'users id',
  `login_reg_datetime` datetime DEFAULT NULL COMMENT 'login date',
  `logout_reg_datetime` datetime DEFAULT NULL COMMENT 'logout date',
  `status` char(1) DEFAULT 'Y' COMMENT 'Y : 로그인 , N : 로그아웃',
  PRIMARY KEY (`id`),
  UNIQUE KEY `ux_counselor` (`counselor_id`),
  KEY `idx_login_datetime` (`login_reg_datetime`),
  KEY `idx_logout_datetime` (`logout_reg_datetime`),
  KEY `idx_counselor_status` (`counselor_id`,`status`)
) ENGINE=InnoDB AUTO_INCREMENT=9127186 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `counselor_mealtime`
--

DROP TABLE IF EXISTS `counselor_mealtime`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `counselor_mealtime` (
  `site_id` bigint NOT NULL COMMENT '관리자 ID',
  `counselor_id` int NOT NULL COMMENT '상담원 ID',
  `is_mealtime` tinyint(1) NOT NULL DEFAULT '1' COMMENT '식사시간 여부 1 = 개별설정, 0= 일괄 ',
  `active` tinyint(1) NOT NULL DEFAULT '1' COMMENT '1 = 상담, 0 = 식사가능',
  `start_time` time NOT NULL COMMENT '식사 시작 시간',
  `end_time` time NOT NULL COMMENT '식사 종료 시간',
  `reg_date` datetime NOT NULL COMMENT '등록일',
  `upd_date` datetime NOT NULL COMMENT '수정일',
  PRIMARY KEY (`site_id`,`counselor_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='상담원 식사시간 설정 테이블';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `counselor_mealtime_active`
--

DROP TABLE IF EXISTS `counselor_mealtime_active`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `counselor_mealtime_active` (
  `site_id` bigint NOT NULL COMMENT '관리자 ID',
  `counselor_id` int NOT NULL COMMENT '상담원 ID',
  `active` tinyint(1) DEFAULT '0' COMMENT '1 = 상담, 0 = 식사중',
  `reg_date` date NOT NULL COMMENT '등록일',
  PRIMARY KEY (`counselor_id`),
  UNIQUE KEY `counselor_id` (`counselor_id`,`reg_date`),
  KEY `site_id` (`site_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='상담원 식사시간 설정 테이블';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `counselor_relation`
--

DROP TABLE IF EXISTS `counselor_relation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `counselor_relation` (
  `site_id` bigint unsigned NOT NULL,
  `manager_id` int NOT NULL,
  `counselor_id` int NOT NULL,
  PRIMARY KEY (`site_id`,`manager_id`,`counselor_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='사이트-매니저-상담원 연결';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `counselor_report`
--

DROP TABLE IF EXISTS `counselor_report`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `counselor_report` (
  `id` int NOT NULL AUTO_INCREMENT,
  `site_id` bigint unsigned NOT NULL,
  `manager_id` int unsigned NOT NULL,
  `counselor_id` int unsigned NOT NULL,
  `count` int unsigned NOT NULL DEFAULT '0' COMMENT '상담건수',
  `end_time` int unsigned NOT NULL DEFAULT '0' COMMENT '완료시간',
  `receipt` int unsigned NOT NULL DEFAULT '0' COMMENT '상담대기',
  `end` int unsigned NOT NULL DEFAULT '0' COMMENT '상담완료',
  `auto` int unsigned NOT NULL DEFAULT '0' COMMENT '자동상담',
  `level` int unsigned NOT NULL DEFAULT '0' COMMENT '레벨',
  `ymd` int unsigned NOT NULL DEFAULT '0' COMMENT '141105',
  `time` char(2) NOT NULL DEFAULT '0' COMMENT '00-23',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='상담원별 일자, 시간 리포트';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `counselor_request`
--

DROP TABLE IF EXISTS `counselor_request`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `counselor_request` (
  `id` int NOT NULL AUTO_INCREMENT,
  `chat_list_id` char(30) DEFAULT NULL COMMENT '''상담방 번호''',
  `send_id` int DEFAULT NULL COMMENT '''요청한 상담원번호''',
  `receive_id` int DEFAULT NULL COMMENT '''요청받은 상담원번호''',
  `reg_date` datetime DEFAULT NULL COMMENT '''등록일''',
  PRIMARY KEY (`id`),
  KEY `chat_list_id` (`chat_list_id`),
  KEY `send_id` (`send_id`),
  KEY `receive_id` (`receive_id`)
) ENGINE=InnoDB AUTO_INCREMENT=244 DEFAULT CHARSET=utf8mb3 COMMENT='상담원이 상담원을 요청한 경우';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `counselor_worksheet`
--

DROP TABLE IF EXISTS `counselor_worksheet`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `counselor_worksheet` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT 'id',
  `site_id` bigint unsigned NOT NULL COMMENT 'site_id',
  `manager_id` int NOT NULL COMMENT '매니저 users_id',
  `counselor_id` int NOT NULL COMMENT '상담원 users_id',
  `status` char(1) NOT NULL DEFAULT '1' COMMENT '근무여부. 1 근무, 0 휴무',
  `work_date` date NOT NULL COMMENT '날짜',
  `not_work_time` varchar(5) NOT NULL DEFAULT '' COMMENT '10|16 형태. 휴무시간 시작|종료',
  PRIMARY KEY (`id`),
  UNIQUE KEY `site_id_manager_id_counselor_id_work_date` (`site_id`,`counselor_id`,`manager_id`,`work_date`),
  KEY `index_manager_id` (`manager_id`),
  KEY `index_counselor_id` (`counselor_id`),
  KEY `index_site_id` (`site_id`),
  KEY `index_site_id_work_date` (`site_id`,`work_date`)
) ENGINE=InnoDB AUTO_INCREMENT=77674720 DEFAULT CHARSET=utf8mb3 COMMENT='상담원 근무여부 테이블';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `counselor_worksheet_backup`
--

DROP TABLE IF EXISTS `counselor_worksheet_backup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `counselor_worksheet_backup` (
  `id` int unsigned NOT NULL COMMENT 'id',
  `site_id` bigint unsigned NOT NULL COMMENT 'site_id',
  `manager_id` int NOT NULL COMMENT '매니저 users_id',
  `counselor_id` int NOT NULL COMMENT '상담원 users_id',
  `status` char(1) NOT NULL DEFAULT '1' COMMENT '근무여부. 1 근무, 0 휴무',
  `work_date` date NOT NULL COMMENT '날짜',
  `not_work_time` varchar(5) NOT NULL DEFAULT '' COMMENT '10|16 형태. 휴무시간 시작|종료'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='상담원 근무여부 백업 테이블';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `cronjob_archive_failed_logs`
--

DROP TABLE IF EXISTS `cronjob_archive_failed_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cronjob_archive_failed_logs` (
  `id` int unsigned NOT NULL AUTO_INCREMENT COMMENT '고유번호',
  `batch_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '배치 이름',
  `try_date` date NOT NULL COMMENT '시도 일자',
  `status` char(1) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'W' COMMENT '상태 : S(성공),  W(대기), F(실패)',
  `retry_count` int NOT NULL DEFAULT '0' COMMENT '재시도 횟수',
  `error_message` text CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci COMMENT '오류 메시지',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '실패 로그 생성 시간',
  `updated_at` datetime DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP COMMENT '실패 로그 변경 시간',
  PRIMARY KEY (`id`),
  KEY `cronjob_archive_failed_logs_batch_name_index` (`batch_name`,`try_date`),
  KEY `cronjob_archive_failed_logs_batch_name_status_index` (`batch_name`,`status`)
) ENGINE=InnoDB AUTO_INCREMENT=2587 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='cronjob archive 실패 로그 적재';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `cronjob_chatbot_webhook`
--

DROP TABLE IF EXISTS `cronjob_chatbot_webhook`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cronjob_chatbot_webhook` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `status` char(10) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'WAIT' COMMENT 'FAIL: 실패 재수집 대상, DONE: 완료',
  `site_id` bigint unsigned NOT NULL DEFAULT '0' COMMENT 'site.id',
  `fail_log` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci COMMENT '실패 로그',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '생성 시간',
  `updated_at` datetime DEFAULT NULL ON UPDATE CURRENT_TIMESTAMP COMMENT '수정 시간',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `site_id` (`site_id`) USING BTREE,
  KEY `site_id_status` (`site_id`,`status`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='챗봇 관련 site 설정 webhook 전송 실패 시 재전송 cronjob 을 위한 테이블';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `custom_category_info`
--

DROP TABLE IF EXISTS `custom_category_info`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `custom_category_info` (
  `code` int NOT NULL AUTO_INCREMENT COMMENT '분류코드',
  `site_id` varchar(20) NOT NULL COMMENT '사이트 아이디',
  `p_code` int DEFAULT NULL COMMENT '상위 분류코드',
  `depth` char(1) NOT NULL COMMENT '분류 깊이',
  `name` varchar(30) NOT NULL COMMENT '분류명칭',
  `sort_key` int DEFAULT '0' COMMENT '정렬키',
  `del_yn` char(1) NOT NULL DEFAULT 'N' COMMENT '삭제여부',
  `update_date` datetime NOT NULL COMMENT '수정일',
  PRIMARY KEY (`code`,`site_id`),
  KEY `p_code` (`p_code`)
) ENGINE=InnoDB AUTO_INCREMENT=1001972 DEFAULT CHARSET=utf8mb3 COMMENT='custom 상담분류 코드';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `custom_chat_end_info`
--

DROP TABLE IF EXISTS `custom_chat_end_info`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `custom_chat_end_info` (
  `chat_list_id` char(30) NOT NULL COMMENT '해피톡 상담이력 PK(방번호)',
  `cate1` varchar(20) DEFAULT NULL COMMENT '상담유형코드(대)',
  `cate2` varchar(20) DEFAULT NULL COMMENT '상담유형코드(중)',
  `cate3` varchar(20) DEFAULT NULL COMMENT '상담유형코드(소)',
  `cate4` varchar(20) DEFAULT NULL COMMENT '상담유형코드(세)',
  `cate_nm1` varchar(50) DEFAULT NULL COMMENT '상담유형명칭(대)',
  `cate_nm2` varchar(50) DEFAULT NULL COMMENT '상담유형명칭(중)',
  `cate_nm3` varchar(50) DEFAULT NULL COMMENT '상담유형명칭(소)',
  `cate_nm4` varchar(50) DEFAULT NULL COMMENT '상담유형명칭(세)',
  `description` text COMMENT '상담내역',
  `upd_user_id` int NOT NULL COMMENT '수정자',
  `upd_datetime` datetime NOT NULL,
  PRIMARY KEY (`chat_list_id`),
  KEY `index_chat_list_id` (`chat_list_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='custom 상담종료 정보';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `customer_auth_key`
--

DROP TABLE IF EXISTS `customer_auth_key`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customer_auth_key` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `token_type` char(4) DEFAULT 'jwt' COMMENT 'token 방식',
  `site_id` bigint NOT NULL,
  `key` varchar(255) NOT NULL DEFAULT '' COMMENT '암호화',
  `token` varchar(255) NOT NULL DEFAULT '',
  `status` tinyint(1) NOT NULL DEFAULT '1' COMMENT '활성화',
  `ad_id` int DEFAULT NULL COMMENT 'ht_admin 관리자 id',
  `reg_date` datetime DEFAULT NULL COMMENT '등록일',
  PRIMARY KEY (`id`),
  UNIQUE KEY `key` (`key`,`token`),
  UNIQUE KEY `token_type` (`token_type`,`site_id`),
  KEY `site_id` (`site_id`,`status`)
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `customer_auth_key_manage`
--

DROP TABLE IF EXISTS `customer_auth_key_manage`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customer_auth_key_manage` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `site_id` bigint NOT NULL,
  `unique_key` varchar(255) NOT NULL DEFAULT '',
  `reg_date` datetime NOT NULL,
  `auth_num` tinyint NOT NULL,
  `link_url` varchar(255) NOT NULL DEFAULT '',
  `link_name` varchar(255) NOT NULL DEFAULT '',
  `link_msg` varchar(255) NOT NULL DEFAULT '',
  `link_img` varchar(255) NOT NULL DEFAULT '',
  `use_yn` varchar(1) NOT NULL DEFAULT 'N' COMMENT '사용여부 N: 미사용, Y:사용',
  `channel` varchar(255) NOT NULL DEFAULT '0||1||2||' COMMENT '채널 0:해피톡, 1:네이버톡톡, 2:카카오톡',
  PRIMARY KEY (`id`),
  KEY `site_id` (`site_id`),
  KEY `unique_key` (`unique_key`)
) ENGINE=InnoDB AUTO_INCREMENT=752 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `daily_stat`
--

DROP TABLE IF EXISTS `daily_stat`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `daily_stat` (
  `id` int NOT NULL AUTO_INCREMENT,
  `site_id` bigint unsigned NOT NULL COMMENT '사이트 순번',
  `chat_wait_count` int DEFAULT NULL COMMENT '미접수 건 (status : 0)',
  `chat_noreply_count` int DEFAULT NULL,
  `gather_date` date NOT NULL COMMENT '수집일',
  `reg_date` datetime NOT NULL COMMENT '입력일',
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_id_date` (`gather_date`,`site_id`),
  KEY `index_site_id` (`site_id`),
  KEY `index_gather_date` (`gather_date`)
) ENGINE=InnoDB AUTO_INCREMENT=126194 DEFAULT CHARSET=utf8mb3 COMMENT='일별 통계';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `delete_site_data`
--

DROP TABLE IF EXISTS `delete_site_data`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `delete_site_data` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `site_id` bigint unsigned NOT NULL,
  `complete` char(1) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'N' COMMENT 'N(미완료), Y(완료)',
  `type` char(20) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '삭제 기준',
  `job_type` char(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'auto' COMMENT 'auto(자동), manual(수동)',
  `job_start_date` datetime DEFAULT NULL COMMENT '크론 시작 날짜',
  `job_end_date` datetime DEFAULT NULL COMMENT '크론 종료 날짜',
  `logs` text COLLATE utf8mb4_unicode_ci COMMENT 'json',
  PRIMARY KEY (`id`),
  KEY `index_site_id` (`site_id`),
  KEY `index_type` (`type`),
  KEY `index_job_type` (`job_type`),
  KEY `index_job_start_date` (`job_start_date`),
  KEY `index_job_end_date` (`job_end_date`),
  KEY `index_type_end_date` (`type`,`job_end_date`),
  KEY `index_search` (`site_id`,`type`,`job_start_date`,`job_end_date`)
) ENGINE=InnoDB AUTO_INCREMENT=516356 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='데이터 파기 기록';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `delivery_return_setting`
--

DROP TABLE IF EXISTS `delivery_return_setting`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `delivery_return_setting` (
  `site_id` bigint unsigned NOT NULL COMMENT 'site id',
  `batch_yn` char(1) NOT NULL DEFAULT 'N' COMMENT '일괄 반품 처리 유무 Y:사용 N:미사용',
  `batch_day` char(1) NOT NULL DEFAULT '0' COMMENT '일괄 반품 처리 요일 0:매일 1:월 2:화 3:수 4:목 5:금 6:토 7:일',
  `batch_time` char(2) NOT NULL DEFAULT '0' COMMENT '일괄 반품 처리 시간 00~23',
  `return_days` tinyint(1) NOT NULL DEFAULT '30' COMMENT '자동 반품 접수 기간',
  `delivery_code` char(2) NOT NULL COMMENT '택배사코드 01:우체국 04:CJ대한통운 08:롯데',
  `credit_code` varchar(30) NOT NULL COMMENT '반품 신용 코드',
  `return_name` varchar(30) NOT NULL COMMENT '반품지명',
  `return_tel` varchar(1000) NOT NULL COMMENT '반품지 연락처',
  `return_zip` varchar(100) NOT NULL COMMENT '반품지 우편번호',
  `return_addr1` varchar(1000) NOT NULL COMMENT '반품지 주소1',
  `return_addr2` varchar(1000) NOT NULL COMMENT '반품지 주소2',
  PRIMARY KEY (`site_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='택배 자동 반품 설정';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ecom_delivery_return`
--

DROP TABLE IF EXISTS `ecom_delivery_return`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ecom_delivery_return` (
  `id` int NOT NULL AUTO_INCREMENT,
  `site_id` bigint unsigned NOT NULL COMMENT '사이트 번호',
  `chat_list_id` char(30) DEFAULT NULL COMMENT '채팅방 id',
  `wip_gbn` tinyint DEFAULT NULL COMMENT '운인구분(3.신용)',
  `com_code` varchar(2) DEFAULT NULL COMMENT '택배사 코드',
  `cus_cde` varchar(30) DEFAULT NULL COMMENT '택배사 신용코드',
  `ord_cde` varchar(50) DEFAULT NULL COMMENT '주문번호',
  `itm_lst` varchar(50) DEFAULT NULL COMMENT '상품명',
  `ad_memo` varchar(100) DEFAULT NULL COMMENT '배송 메모',
  `invoice` varchar(50) DEFAULT NULL COMMENT '운송장번호',
  `snd_name` varchar(30) DEFAULT NULL COMMENT '송화인 이름',
  `snd_tel` varchar(1000) DEFAULT NULL COMMENT '송화인 연락처',
  `snd_zip` varchar(100) DEFAULT NULL COMMENT '송화인 우편번호',
  `snd_ad1` varchar(1000) DEFAULT NULL COMMENT '송화인 주소1',
  `snd_ad2` varchar(1000) DEFAULT NULL COMMENT '송화인 주소2',
  `own_nme` varchar(30) DEFAULT NULL COMMENT '수화인 이름',
  `own_tel` varchar(1000) DEFAULT NULL COMMENT '수화인 연락처',
  `own_zip` varchar(100) DEFAULT NULL COMMENT '수화인 우편번호',
  `own_ad1` varchar(1000) DEFAULT NULL COMMENT '수화인 주소1',
  `own_ad2` varchar(1000) DEFAULT NULL COMMENT '수화인 주소2',
  `res_cde` char(2) DEFAULT NULL COMMENT '처리상태 코드',
  `res_nme` varchar(100) DEFAULT NULL COMMENT '처리상태 이름',
  `err_cde` char(4) DEFAULT NULL COMMENT '에러 코드',
  `err_msg` varchar(100) DEFAULT NULL COMMENT '에러 메시지',
  `reg_date` datetime DEFAULT NULL COMMENT '반품신청일시',
  PRIMARY KEY (`id`),
  KEY `site_id` (`site_id`),
  KEY `ord_cde` (`ord_cde`),
  KEY `snd_name` (`snd_name`),
  KEY `itm_lst` (`itm_lst`),
  KEY `ad_memo` (`ad_memo`),
  KEY `res_cde` (`res_cde`)
) ENGINE=InnoDB AUTO_INCREMENT=3473 DEFAULT CHARSET=utf8mb3 COMMENT='택배 반품 요청 내역';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `elephant`
--

DROP TABLE IF EXISTS `elephant`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `elephant` (
  `id` int NOT NULL AUTO_INCREMENT,
  `site_id` bigint unsigned NOT NULL COMMENT 'site_id',
  `manager_id` int NOT NULL COMMENT '매니저id',
  `chat_list_id` char(30) NOT NULL COMMENT '채팅방 번호',
  `users_id` int NOT NULL COMMENT '진상고객번호',
  `counselor_id` int NOT NULL COMMENT '등록상담원',
  `product_name` varchar(100) NOT NULL COMMENT '최종 문의 상품명',
  `reason` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '사유',
  `reg_date` datetime NOT NULL COMMENT '등록일',
  `user_grade` int NOT NULL DEFAULT '1' COMMENT '1,2,4,8,16 의 2진 덧셈을 이용한 표현',
  PRIMARY KEY (`id`),
  KEY `site_id` (`site_id`),
  KEY `chat_list_id` (`chat_list_id`),
  KEY `users_id` (`users_id`)
) ENGINE=InnoDB AUTO_INCREMENT=104570 DEFAULT CHARSET=utf8mb3 COMMENT='진상고객관리';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `end_user_trigger`
--

DROP TABLE IF EXISTS `end_user_trigger`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `end_user_trigger` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `site_id` bigint NOT NULL COMMENT 'site.id',
  `old_user_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '이전 site_users_id.users_id',
  `user_id` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '현재 site_users_id.users_id',
  `shoot` int NOT NULL DEFAULT '0',
  `updated_at` datetime NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNI_UPD_TYPE_N_USER` (`site_id`,`old_user_id`,`user_id`) USING BTREE,
  KEY `updated_at` (`updated_at`) USING BTREE,
  KEY `idx_site_id_user_id` (`site_id`,`user_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2335751 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin ROW_FORMAT=DYNAMIC COMMENT='고객 정보 변경 트리거 활용 테이블';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `favorites_keyword`
--

DROP TABLE IF EXISTS `favorites_keyword`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `favorites_keyword` (
  `idx` int NOT NULL AUTO_INCREMENT,
  `site_id` bigint unsigned NOT NULL COMMENT '사이트ID',
  `keyword` varchar(100) NOT NULL DEFAULT '' COMMENT '키워드',
  `selected_order` tinyint(1) DEFAULT '0' COMMENT '선택순서',
  `reg_date` datetime DEFAULT NULL COMMENT '등록일',
  PRIMARY KEY (`idx`),
  KEY `site_id` (`site_id`,`selected_order`)
) ENGINE=InnoDB AUTO_INCREMENT=863 DEFAULT CHARSET=utf8mb3 COMMENT='관심키워드';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `fine_tuning`
--

DROP TABLE IF EXISTS `fine_tuning`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fine_tuning` (
  `id` int NOT NULL AUTO_INCREMENT,
  `site_id` bigint unsigned NOT NULL COMMENT 'site_id',
  `counselor_id` int DEFAULT '0' COMMENT '상담원ID',
  `chat_list_id` char(30) DEFAULT NULL COMMENT '방번호',
  `question` text CHARACTER SET utf8mb4 COLLATE utf8mb4_bin COMMENT '질문',
  `answer` text CHARACTER SET utf8mb4 COLLATE utf8mb4_bin COMMENT '답변',
  `prompt` text CHARACTER SET utf8mb4 COLLATE utf8mb4_bin COMMENT 'AI질문',
  `completion` text CHARACTER SET utf8mb4 COLLATE utf8mb4_bin COMMENT 'AI답변',
  `keyword` text CHARACTER SET utf8mb4 COLLATE utf8mb4_bin COMMENT '키워드',
  `status` char(1) NOT NULL DEFAULT 'N' COMMENT '상태 (N:신규, R:대기, Y:완료, E:오류)',
  `reg_date` datetime NOT NULL COMMENT '등록일',
  `update_date` datetime DEFAULT NULL COMMENT '수정일',
  PRIMARY KEY (`id`),
  KEY `idx_site_id_status_reg_date` (`site_id`,`status`,`reg_date`),
  KEY `idx_site_id_reg_date` (`site_id`,`reg_date`),
  KEY `idx_chat_list_id` (`chat_list_id`),
  KEY `idx_chat_list_id_reg_date` (`chat_list_id`,`reg_date`)
) ENGINE=InnoDB AUTO_INCREMENT=9988 DEFAULT CHARSET=utf8mb3 COMMENT='AI 학습을 위한 데이터';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `fine_tuning_qna_reg`
--

DROP TABLE IF EXISTS `fine_tuning_qna_reg`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fine_tuning_qna_reg` (
  `chat_list_id` char(30) NOT NULL DEFAULT '' COMMENT '방번호',
  PRIMARY KEY (`chat_list_id`),
  KEY `idx_chat_list_id` (`chat_list_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='AI 학습을 위한 데이터 실행 테이블';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `fine_tuning_rate`
--

DROP TABLE IF EXISTS `fine_tuning_rate`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fine_tuning_rate` (
  `id` int NOT NULL AUTO_INCREMENT,
  `site_id` bigint DEFAULT NULL,
  `total_count` int DEFAULT NULL COMMENT '현재 챗봇에 자연어 처리 등록된 전체 카운트',
  `wait_count` int DEFAULT NULL COMMENT '현재 챗봇에 자연어 처리 등록된 건들중 dialogflow not sync 카운트',
  `deploy_count` int DEFAULT NULL COMMENT '현재 챗봇에 자연어 처리 등록된 건들중 dialogflow sync 카운트',
  `request_count` int DEFAULT NULL COMMENT '등록시도 카운트\n답변율 = (duplicate_wait_count + duplicate_deploy_count) / (request_count - ignore_count) * 100',
  `duplicate_wait_count` int DEFAULT NULL COMMENT 'chatbot 에서 등록된 string 및 키워드로 기준으로 중복 리턴된 카운트',
  `duplicate_deploy_count` int DEFAULT NULL COMMENT 'dialogflow 에서 intent 중복으로 리턴된 카운트',
  `ignore_count` int DEFAULT NULL COMMENT 'request 에서 무시되는 count (에러, 싱크전 등등)',
  `reg_datetime` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_site_id_deploy_count` (`site_id`,`deploy_count`) COMMENT '사이트별 '
) ENGINE=InnoDB AUTO_INCREMENT=539400 DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci COMMENT='수집항목 결과 테이블';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `global_config`
--

DROP TABLE IF EXISTS `global_config`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `global_config` (
  `key` char(30) NOT NULL COMMENT 'config key',
  `value` text COMMENT 'config value',
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='공통 설정';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `grade_manage`
--

DROP TABLE IF EXISTS `grade_manage`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `group`
--

DROP TABLE IF EXISTS `group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `group` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(45) NOT NULL COMMENT '그룹명',
  `en` varchar(45) DEFAULT NULL COMMENT '영문그룹명',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb3 COMMENT='템플릿 카테고리(사용안함)';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `hd_mall`
--

DROP TABLE IF EXISTS `hd_mall`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hd_mall` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `code` varchar(30) NOT NULL DEFAULT '',
  `name` varchar(100) NOT NULL DEFAULT '',
  `userid` varchar(100) NOT NULL DEFAULT '',
  `password` varchar(100) NOT NULL DEFAULT '',
  `type` varchar(5) NOT NULL DEFAULT '',
  `p_name` varchar(50) NOT NULL DEFAULT '',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `help_desk`
--

DROP TABLE IF EXISTS `help_desk`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `help_desk` (
  `id` int unsigned NOT NULL AUTO_INCREMENT COMMENT '고유번호(자동)',
  `users_id` int NOT NULL COMMENT '유저번호',
  `site_id` bigint unsigned NOT NULL COMMENT 'site_id',
  `reg_date` datetime NOT NULL COMMENT '등록일',
  `modify_date` datetime NOT NULL COMMENT '수정일',
  `subject` varchar(100) COLLATE utf8mb4_bin NOT NULL COMMENT '제목',
  `contents` text COLLATE utf8mb4_bin COMMENT '내용',
  `files_count` int NOT NULL DEFAULT '0' COMMENT '첨부파일 개수',
  `hit` int NOT NULL DEFAULT '0' COMMENT '조회수',
  `voted_count` int NOT NULL DEFAULT '0' COMMENT '추천수',
  `blamed_count` int NOT NULL DEFAULT '0' COMMENT '신고수',
  `ip` varchar(15) COLLATE utf8mb4_bin NOT NULL COMMENT '작성자 ip 주소',
  `is_show` enum('Y','N') COLLATE utf8mb4_bin NOT NULL DEFAULT 'N' COMMENT '노출 여부',
  `type` tinyint unsigned DEFAULT '0' COMMENT '노출 타입 - 0: 직접작성, 1: 외부링크 여부, 2: 초기 샘플데이터, 3: 사용자별로 Insert된 샘플데이터',
  `sort_order` tinyint NOT NULL COMMENT '헬프데스크 노출 순서',
  PRIMARY KEY (`id`),
  KEY `hd_user_id` (`users_id`),
  KEY `hd_siteid_isshow` (`site_id`,`is_show`)
) ENGINE=InnoDB AUTO_INCREMENT=37010 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin COMMENT='헬프데스크 문서(글)';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `help_desk_files`
--

DROP TABLE IF EXISTS `help_desk_files`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `help_desk_files` (
  `id` int unsigned NOT NULL AUTO_INCREMENT COMMENT '고유번호(자동)',
  `help_desk_id` int unsigned NOT NULL COMMENT '헬프데스크 문서(글) 번호',
  `original_name` varchar(128) COLLATE utf8mb4_bin NOT NULL COMMENT '원본 파일명',
  `file_name` varchar(128) COLLATE utf8mb4_bin NOT NULL COMMENT '파일명',
  `file_type` varchar(20) COLLATE utf8mb4_bin NOT NULL COMMENT '파일타입',
  `order_by` int NOT NULL DEFAULT '1' COMMENT '파일순서',
  `reg_date` datetime NOT NULL COMMENT '등록일',
  PRIMARY KEY (`id`),
  KEY `help_desk_id` (`help_desk_id`),
  CONSTRAINT `help_desk_files_ibfk_1` FOREIGN KEY (`help_desk_id`) REFERENCES `help_desk` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=1164 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin COMMENT='글헬프데스크 문서(글)의 파일 정보들';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `help_desk_like`
--

DROP TABLE IF EXISTS `help_desk_like`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `help_desk_like` (
  `id` int unsigned NOT NULL AUTO_INCREMENT COMMENT '고유번호(자동)',
  `help_desk_id` int unsigned NOT NULL COMMENT '헬프데스크 문서(글) 번호',
  `client_id` char(32) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '고객 고유 ID',
  `status` tinyint(1) NOT NULL COMMENT '0 : view, 1 : like, 2: unlike',
  `reg_date` datetime NOT NULL COMMENT '등록일',
  `modify_date` datetime NOT NULL COMMENT '수정일',
  PRIMARY KEY (`id`),
  UNIQUE KEY `help_desk_id` (`help_desk_id`,`client_id`)
) ENGINE=InnoDB AUTO_INCREMENT=626423 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin COMMENT='헬프데스크 좋아요 싫어요';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `help_desk_tags`
--

DROP TABLE IF EXISTS `help_desk_tags`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `help_desk_tags` (
  `id` int unsigned NOT NULL AUTO_INCREMENT COMMENT '고유번호(자동)',
  `site_id` bigint unsigned NOT NULL COMMENT 'site_id',
  `help_desk_id` int unsigned NOT NULL COMMENT '헬프데스크 문서() 번호',
  `tag_name` varchar(50) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '태그',
  `reg_date` datetime DEFAULT NULL COMMENT '등록일',
  PRIMARY KEY (`id`),
  KEY `help_desk_id` (`help_desk_id`),
  KEY `hdt_sid_tname` (`site_id`,`tag_name`),
  CONSTRAINT `help_desk_tags_ibfk_1` FOREIGN KEY (`help_desk_id`) REFERENCES `help_desk` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=205959 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin COMMENT='헬프데스크 문서(글)의 태그 정들';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `holiday_setting`
--

DROP TABLE IF EXISTS `holiday_setting`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `holiday_setting` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT 'id',
  `manager_setting_id` int NOT NULL COMMENT 'manager_setting id',
  `memo` varchar(255) NOT NULL,
  `date` date NOT NULL COMMENT '휴일 2014-01-01 형태',
  `holiday_work_yn` char(1) NOT NULL DEFAULT 'N' COMMENT '휴일근무 여부, Y:근무, N:미근무',
  `holiday_work_time` varchar(11) NOT NULL DEFAULT '00:00|00:00' COMMENT '휴일근무 시간,  시작시간|종료시간',
  `holiday_next_day` tinyint NOT NULL DEFAULT '0' COMMENT '익일근무 여부, 0:당일, 1:익일',
  PRIMARY KEY (`id`),
  KEY `manager_setting_id` (`manager_setting_id`),
  KEY `date` (`date`),
  KEY `holiday_work_yn` (`holiday_work_yn`)
) ENGINE=InnoDB AUTO_INCREMENT=31758 DEFAULT CHARSET=utf8mb3 COMMENT='site별로 지정한 개별 휴일';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ht_admin`
--

DROP TABLE IF EXISTS `ht_admin`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ht_admin` (
  `ad_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `ad_uid` varchar(30) NOT NULL DEFAULT '' COMMENT '아이디',
  `ad_password` varchar(255) NOT NULL DEFAULT '' COMMENT '비밀번호',
  `ad_password_upd_date` datetime DEFAULT NULL COMMENT '비밀번호 최종 변경일',
  `ad_otp` varchar(100) DEFAULT NULL COMMENT 'OTP 시크릿 키',
  `ad_name` varchar(100) NOT NULL DEFAULT '' COMMENT '이름',
  `ad_email` varchar(1000) NOT NULL DEFAULT '' COMMENT '이메일',
  `ad_tel` varchar(1000) DEFAULT NULL COMMENT '전화번호',
  `ad_reg_date` datetime DEFAULT NULL COMMENT '등록일',
  `ad_last_reg_date` datetime DEFAULT NULL COMMENT '수정일',
  `ad_last_login` datetime DEFAULT NULL COMMENT '마지막 로그인',
  `ad_write_id` bigint NOT NULL COMMENT '아이디 생성 ad_id',
  `ad_type` char(1) NOT NULL DEFAULT 'H' COMMENT 'H : 해피톡 , O : 외부',
  `site_id` bigint DEFAULT NULL,
  `site_name` varchar(20) DEFAULT NULL,
  `ad_status` char(1) NOT NULL DEFAULT 'Y',
  `ad_level` smallint NOT NULL DEFAULT '11',
  PRIMARY KEY (`ad_id`),
  UNIQUE KEY `ad_uid` (`ad_uid`)
) ENGINE=InnoDB AUTO_INCREMENT=183 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ht_admin_history`
--

DROP TABLE IF EXISTS `ht_admin_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ht_admin_history` (
  `ad_history_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `ad_id` int NOT NULL,
  `ad_menu_id` char(20) NOT NULL DEFAULT '',
  `ad_menu_sub_id` char(20) DEFAULT '0',
  `ad_history_json` text,
  `ad_history_datetime` datetime NOT NULL,
  PRIMARY KEY (`ad_history_id`)
) ENGINE=InnoDB AUTO_INCREMENT=796281 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ht_admin_login_fail_logs`
--

DROP TABLE IF EXISTS `ht_admin_login_fail_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ht_admin_login_fail_logs` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `login_id` varchar(30) NOT NULL COMMENT '로그인 아이디',
  `ip_address` varchar(45) NOT NULL COMMENT '로그인 IP',
  `fail_count` tinyint(1) NOT NULL DEFAULT '1' COMMENT '로그인 실패 횟수',
  `fail_date` datetime NOT NULL COMMENT '실패날짜',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `index_id_ip` (`login_id`,`ip_address`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=5472 DEFAULT CHARSET=utf8mb3 COMMENT='Smurf 로그인 실패 로그';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ht_admin_menu`
--

DROP TABLE IF EXISTS `ht_admin_menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ht_admin_menu` (
  `id` int NOT NULL AUTO_INCREMENT,
  `ad_id` bigint NOT NULL,
  `ad_menu_id` char(20) DEFAULT '',
  `ad_menu_order` tinyint DEFAULT '0',
  `ad_menu_level` tinyint DEFAULT '0',
  PRIMARY KEY (`id`),
  UNIQUE KEY `ad_id` (`ad_id`,`ad_menu_id`)
) ENGINE=InnoDB AUTO_INCREMENT=1871 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ht_api_lookup`
--

DROP TABLE IF EXISTS `ht_api_lookup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ht_api_lookup` (
  `hal_id` int unsigned NOT NULL AUTO_INCREMENT,
  `site_id` bigint DEFAULT NULL,
  `hal_token` varchar(255) DEFAULT NULL COMMENT 'haskey site_id 조합',
  `hal_haskey` varchar(255) DEFAULT NULL,
  `hal_regdate` datetime DEFAULT NULL COMMENT '등록일',
  `hal_status` enum('Y','N') DEFAULT 'Y' COMMENT 'Y : 사용 , N : 미사용',
  `ad_id` int DEFAULT NULL COMMENT '관리자  id',
  PRIMARY KEY (`hal_id`),
  UNIQUE KEY `hal_haskey` (`hal_haskey`),
  UNIQUE KEY `site_id` (`site_id`),
  KEY `hal_token` (`hal_token`,`hal_status`)
) ENGINE=InnoDB AUTO_INCREMENT=117 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ht_board`
--

DROP TABLE IF EXISTS `ht_board`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ht_partner_admin`
--

DROP TABLE IF EXISTS `ht_partner_admin`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ht_partner_admin` (
  `ad_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `ad_uid` varchar(30) NOT NULL DEFAULT '' COMMENT '아이디',
  `ad_password` varchar(255) NOT NULL DEFAULT '' COMMENT '비밀번호',
  `ad_name` varchar(100) NOT NULL DEFAULT '' COMMENT '이름',
  `ad_email` varchar(1000) NOT NULL DEFAULT '' COMMENT '이메일',
  `ad_tel` varchar(1000) DEFAULT NULL COMMENT '전화번호',
  `ad_reg_date` datetime DEFAULT NULL COMMENT '등록일',
  `ad_last_reg_date` datetime DEFAULT NULL COMMENT '수정일',
  `ad_last_login` datetime DEFAULT NULL COMMENT '마지막 로그인',
  `ad_status` char(1) NOT NULL DEFAULT 'Y' COMMENT '관리자 상태  Y : 접속 , N : 접속 금지',
  `partner_id` int DEFAULT '1' COMMENT '파트너업체 아이디(1 : happytalk , 2 : cafe24)',
  PRIMARY KEY (`ad_id`),
  UNIQUE KEY `ad_uid` (`ad_uid`),
  KEY `ad_uid_2` (`ad_uid`,`ad_status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ht_sales_info`
--

DROP TABLE IF EXISTS `ht_sales_info`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ht_sales_info` (
  `site_id` bigint unsigned NOT NULL COMMENT '사이트 id',
  `sales_users` text COMMENT '영업 담당자',
  `admin_id` varchar(30) NOT NULL COMMENT '등록 및 수정자',
  `reg_date` datetime NOT NULL COMMENT '등록 일',
  `reg_update` datetime NOT NULL COMMENT '수정 일',
  PRIMARY KEY (`site_id`),
  KEY `idx_update` (`reg_update`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='정산정보 영업 담당자';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ht_sales_info_backup`
--

DROP TABLE IF EXISTS `ht_sales_info_backup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ht_sales_info_backup` (
  `site_id` bigint unsigned NOT NULL COMMENT '사이트 id',
  `sales_users` text COMMENT '영업 담당자',
  `admin_id` varchar(30) NOT NULL COMMENT '등록 및 수정자',
  `reg_date` datetime NOT NULL COMMENT '등록 일',
  `reg_update` datetime NOT NULL COMMENT '수정 일'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ht_site_memo`
--

DROP TABLE IF EXISTS `ht_site_memo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ht_site_memo` (
  `memo_id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `site_id` bigint NOT NULL,
  `admin_id` varchar(30) NOT NULL,
  `site_memo` text,
  `reg_date` datetime NOT NULL,
  `reg_update` datetime NOT NULL,
  PRIMARY KEY (`memo_id`),
  KEY `idx_site_id` (`site_id`),
  KEY `idx_reg_date` (`reg_date`),
  KEY `idx_update` (`reg_update`)
) ENGINE=InnoDB AUTO_INCREMENT=330 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `isms_delete_count_info`
--

DROP TABLE IF EXISTS `isms_delete_count_info`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `isms_delete_count_info` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `site_id` bigint DEFAULT NULL COMMENT 'site_id',
  `target_table` varchar(30) DEFAULT '' COMMENT '삭제대상 테이블 명',
  `delete_count` int DEFAULT '0' COMMENT '삭제 count',
  `delete_start_date` datetime NOT NULL COMMENT '삭제 시작 일',
  `delete_end_date` datetime NOT NULL COMMENT '삭제 종료 일',
  `reg_date` datetime NOT NULL COMMENT '데이터 생성 일시',
  PRIMARY KEY (`id`),
  KEY `index_delete_date` (`delete_start_date`,`delete_end_date`),
  KEY `index_job_type` (`target_table`),
  KEY `index_reg_date` (`reg_date`),
  KEY `index_site_delete_date` (`site_id`,`delete_start_date`,`delete_end_date`),
  KEY `index_site_id` (`site_id`),
  KEY `index_site_reg_date` (`site_id`,`reg_date`),
  KEY `index_site_target` (`site_id`,`target_table`)
) ENGINE=InnoDB AUTO_INCREMENT=51858 DEFAULT CHARSET=utf8mb3 COMMENT='ISMS관련 테이블삭제 건수';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `issue`
--

DROP TABLE IF EXISTS `issue`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `issue` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(50) NOT NULL COMMENT '이슈 상황 요약',
  `site_id` bigint unsigned NOT NULL DEFAULT '0',
  `manager_id` int NOT NULL DEFAULT '0',
  `use_yn` char(1) NOT NULL DEFAULT 'N' COMMENT '이슈해제 N',
  `reg_date` datetime NOT NULL COMMENT '이슈등록일',
  `modify_date` datetime NOT NULL COMMENT '이슈해제일',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=62 DEFAULT CHARSET=utf8mb3 COMMENT='이슈관리 테이블';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `issue_check`
--

DROP TABLE IF EXISTS `issue_check`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `issue_check` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `site_id` bigint unsigned NOT NULL DEFAULT '0',
  `delivery_count` int NOT NULL DEFAULT '0' COMMENT '택배사 카운트',
  `product_count` int NOT NULL DEFAULT '0' COMMENT '동일 상품별 카운트',
  `region_count` int NOT NULL DEFAULT '0' COMMENT '동일 지역별 카운트',
  `send_count` int NOT NULL DEFAULT '0' COMMENT '사이트관리자 메세지 카운트 5이상이면 발송안함',
  PRIMARY KEY (`id`),
  KEY `site_id` (`site_id`)
) ENGINE=InnoDB AUTO_INCREMENT=1920 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `joins_temp`
--

DROP TABLE IF EXISTS `joins_temp`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `joins_temp` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `site_type` varchar(2) DEFAULT NULL COMMENT '회사 타입',
  `site_name` varchar(100) DEFAULT NULL COMMENT '회사 명',
  `username` varchar(100) DEFAULT NULL COMMENT '아이디',
  `password` varchar(255) DEFAULT NULL COMMENT '비밀번호',
  `charge_person` varchar(1000) DEFAULT NULL COMMENT '관리자 이름',
  `charge_phone` varchar(1000) DEFAULT NULL COMMENT '관리자 전화번호',
  `charge_email` varchar(1000) DEFAULT NULL COMMENT '관리자 이메일',
  `reg_ip` varchar(30) DEFAULT NULL COMMENT '가입 아이피',
  `reg_date` datetime DEFAULT NULL COMMENT '가입 일',
  `email_key` varchar(255) DEFAULT NULL COMMENT '이메일 인증 key',
  `service_type` char(1) DEFAULT 'T' COMMENT '이용상품',
  `url` varchar(255) DEFAULT NULL COMMENT '고객사 홈페이지',
  `marketing` tinyint(1) DEFAULT '0' COMMENT '마케팅 동의여부(0:거부, 1:동의)',
  `advertising` tinyint(1) DEFAULT NULL COMMENT '광고성 정보 수신 동의여부(0:거부, 1:동의)',
  PRIMARY KEY (`id`),
  UNIQUE KEY `site_name` (`site_name`),
  UNIQUE KEY `username` (`username`),
  UNIQUE KEY `email_key` (`email_key`)
) ENGINE=InnoDB AUTO_INCREMENT=9531 DEFAULT CHARSET=utf8mb3 COMMENT='이메일 인증 전 데이타 저장';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `kakao_abusing`
--

DROP TABLE IF EXISTS `kakao_abusing`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `kakao_sync_address`
--

DROP TABLE IF EXISTS `kakao_sync_address`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `kakao_sync_address` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT COMMENT '배송지 정보 번호',
  `cky_id` bigint unsigned NOT NULL COMMENT '인증요청 번호',
  `user_id` int unsigned NOT NULL COMMENT '사용자 ID',
  `default` text,
  `addr_id` text COMMENT '배송지 ID',
  `name` text COMMENT '배송지명',
  `is_default` text COMMENT '기본 배송지 여부',
  `updated_at` text COMMENT '수정시각',
  `type` text COMMENT '배송지 타입',
  `base_address` text COMMENT '우편번호 검색시 채워지는 기본 주소',
  `detail_address` text COMMENT '기본 주소에 추가하는 상세 주소',
  `receiver_name` text COMMENT '수령인 이름',
  `receiver_phone_number1` text COMMENT '수령인 연락처',
  `receiver_phone_number2` text COMMENT '수령인 추가 연락처',
  `zone_number` text COMMENT '신주소 우편번호',
  `zip_code` text COMMENT '구주소 우편번호',
  PRIMARY KEY (`id`),
  KEY `cky` (`cky_id`)
) ENGINE=InnoDB AUTO_INCREMENT=38587 DEFAULT CHARSET=utf8mb3 COMMENT='카카오싱크 배송지 정보';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `kakao_sync_user`
--

DROP TABLE IF EXISTS `kakao_sync_user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `kakao_sync_user` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT COMMENT '인증결과 번호',
  `cky_id` bigint unsigned NOT NULL COMMENT '인증요청 번호',
  `user_id` int unsigned NOT NULL COMMENT '사용자 ID',
  `synched_at` text COMMENT '간편가입을 통해 로그인한 시각',
  `connected_at` text COMMENT '서비스에 연결 완료된 시각',
  `nickname` text COMMENT '닉네임',
  `profile_image` text COMMENT '프로필 이미지 ',
  `thumbnail_image` text COMMENT '썸네일 프로필 이미지 ',
  `email` text COMMENT '카카오계정 대표 이메일',
  `age_range` text COMMENT '연령대',
  `birthday` text COMMENT '생일',
  `birthday_type` text COMMENT '양력(SOLAR)/음력(LUNAR)',
  `birthyear` text COMMENT '생년월일',
  `gender` text COMMENT '성별',
  `phone_number` text COMMENT '전화번호',
  `ci` text COMMENT '암호화된 이용자 확인 값',
  PRIMARY KEY (`id`),
  KEY `cky` (`cky_id`)
) ENGINE=InnoDB AUTO_INCREMENT=91192 DEFAULT CHARSET=utf8mb3 COMMENT='카카오싱크 인증 요청 기록';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `kolon_category_info`
--

DROP TABLE IF EXISTS `kolon_category_info`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `kolon_category_info` (
  `code` varchar(30) NOT NULL DEFAULT '' COMMENT '코드',
  `p_code` varchar(30) DEFAULT NULL COMMENT '상위코드',
  `name` varchar(100) NOT NULL DEFAULT '' COMMENT '코드명',
  `del_yn` char(1) DEFAULT 'N' COMMENT '삭제여부',
  `update_date` datetime NOT NULL COMMENT '수정일',
  PRIMARY KEY (`code`),
  KEY `p_code` (`p_code`,`del_yn`),
  KEY `name` (`name`,`del_yn`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='코오롱 카테고리';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `kolon_chat_info`
--

DROP TABLE IF EXISTS `kolon_chat_info`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `kolon_chat_info` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `happytalkSequence` char(30) NOT NULL DEFAULT '' COMMENT '해피톡 채팅방 ID',
  `csNo` varchar(50) NOT NULL DEFAULT '' COMMENT '코오롱몰 고객번호',
  `srTypeL` varchar(10) DEFAULT NULL COMMENT '상담대분류코드',
  `srTypeM` varchar(10) DEFAULT NULL COMMENT '상담중분류코드',
  `srTypeS` varchar(10) DEFAULT NULL COMMENT '상담소분류코드',
  `claimYn` char(1) NOT NULL DEFAULT 'N' COMMENT '클레임 여부',
  `srStatusC` char(2) NOT NULL DEFAULT '' COMMENT '상담 진행상태 (10:접수, 20:진행, 30:완료)',
  `completeDate` int DEFAULT NULL COMMENT '상담 완료일자',
  `owner` varchar(100) NOT NULL DEFAULT '' COMMENT '상담소유자',
  `terminator` varchar(100) DEFAULT NULL COMMENT '상담종료자',
  `brdC` char(2) DEFAULT NULL COMMENT '브랜드코드',
  `srContent` text COMMENT '상담문의내용',
  `respContent` text COMMENT '상담답변내용',
  `rdat` int NOT NULL COMMENT '상담시작일자',
  `remnNo` varchar(100) DEFAULT NULL COMMENT '등록자(상담사ID)',
  `udat` int DEFAULT NULL COMMENT '변경일',
  `momnNo` varchar(100) DEFAULT NULL COMMENT '변경자',
  PRIMARY KEY (`id`),
  UNIQUE KEY `unq_idx_chatlistid` (`happytalkSequence`)
) ENGINE=InnoDB AUTO_INCREMENT=1837037 DEFAULT CHARSET=utf8mb3 COMMENT='kolon 상담 방 정보';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `lfmall_chat_info`
--

DROP TABLE IF EXISTS `lfmall_chat_info`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `lfmall_chat_info` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `indate` varchar(8) DEFAULT NULL COMMENT '상담시작일자',
  `intime` varchar(6) DEFAULT NULL COMMENT '상담시작시간',
  `enddate` varchar(8) DEFAULT NULL COMMENT '상담종료일자',
  `endtime` varchar(6) DEFAULT NULL COMMENT '상담종료시간',
  `contactmajorcd` varchar(20) DEFAULT NULL COMMENT '상담유형코드(대)',
  `contactmiddlecd` varchar(20) DEFAULT NULL COMMENT '상담유형코드(중)',
  `contactminorcd` varchar(20) DEFAULT NULL COMMENT '상담유형코드(소)',
  `contactdetailcd` varchar(20) DEFAULT NULL COMMENT '상담유형코드(세)',
  `contactmajornm` varchar(50) DEFAULT NULL COMMENT '상담유형명칭(대)',
  `contactmiddlenm` varchar(50) DEFAULT NULL COMMENT '상담유형명칭(중)',
  `contactminornm` varchar(50) DEFAULT NULL COMMENT '상담유형명칭(소)',
  `contactdetailnm` varchar(100) DEFAULT NULL COMMENT '상담유형명칭(세)',
  `description` text COMMENT '상담내역',
  `telno` text COMMENT '고객전화번호',
  `userid` varchar(20) DEFAULT NULL COMMENT '상담사ID',
  `usernm` varchar(20) DEFAULT NULL COMMENT '상담사명',
  `shp_memid` varchar(20) DEFAULT NULL COMMENT '몰 회원ID',
  `shp_orderno` varchar(20) DEFAULT NULL COMMENT '주문번호',
  `as_productcd` varchar(15) DEFAULT NULL COMMENT '몰 제품코드',
  `category_code` int DEFAULT NULL COMMENT '해피톡 문의유형 코드(대)',
  `category_name` varchar(8) DEFAULT NULL COMMENT '해피톡 문의유형(대)',
  `division_code` int DEFAULT NULL COMMENT '해피톡 문의유형 코드(중)',
  `division_name` varchar(8) DEFAULT NULL COMMENT '해피톡 문의유형(중)',
  `chat_list_id` char(30) DEFAULT NULL COMMENT '해피톡 상담이력 PK(방번호)',
  PRIMARY KEY (`id`),
  KEY `index_chat_list_id` (`chat_list_id`)
) ENGINE=InnoDB AUTO_INCREMENT=304756 DEFAULT CHARSET=utf8mb3 COMMENT='lfmall 상담 방 정보';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `lfmall_codebook`
--

DROP TABLE IF EXISTS `lfmall_codebook`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `lfmall_codebook` (
  `codetype` varchar(20) NOT NULL,
  `code` varchar(30) NOT NULL,
  `codename` varchar(100) DEFAULT NULL,
  `etccode1` varchar(1500) DEFAULT NULL,
  `etccode2` varchar(30) DEFAULT NULL,
  `etccode3` varchar(30) DEFAULT NULL,
  `etccode4` varchar(30) DEFAULT NULL,
  `ischangable` varchar(1) DEFAULT NULL,
  `parentcode` varchar(20) DEFAULT NULL,
  `codedepth` varchar(1) DEFAULT NULL,
  `sortkey` int DEFAULT NULL,
  `parenttype` varchar(20) DEFAULT NULL,
  `isuseyn` varchar(1) DEFAULT NULL,
  `update_date` datetime DEFAULT NULL,
  PRIMARY KEY (`codetype`,`code`),
  KEY `index_issueyn` (`codetype`,`code`,`isuseyn`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='lfmall 상담분류 코드';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `login_attempts`
--

DROP TABLE IF EXISTS `login_attempts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `login_attempts` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT 'id',
  `ip_address` varchar(40) NOT NULL COMMENT 'ip_address',
  `login` varchar(50) NOT NULL COMMENT 'login',
  `time` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'time',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=283098 DEFAULT CHARSET=utf8mb3 COMMENT='login_attempts';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `login_fail_logs`
--

DROP TABLE IF EXISTS `login_fail_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `login_fail_logs` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `login_id` varchar(100) NOT NULL COMMENT '로그인 아이디',
  `ip_address` varchar(45) NOT NULL COMMENT '로그인 IP',
  `fail_count` tinyint(1) NOT NULL DEFAULT '1' COMMENT '로그인 실패 횟수',
  `fail_date` datetime NOT NULL COMMENT '실패날짜',
  PRIMARY KEY (`id`),
  UNIQUE KEY `index_id_ip` (`login_id`,`ip_address`)
) ENGINE=InnoDB AUTO_INCREMENT=499983 DEFAULT CHARSET=utf8mb3 COMMENT='로그인 실패 로그';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `login_page_manager`
--

DROP TABLE IF EXISTS `login_page_manager`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `logs`
--

DROP TABLE IF EXISTS `logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `logs` (
  `id` int NOT NULL AUTO_INCREMENT,
  `uri` varchar(255) NOT NULL,
  `method` varchar(6) NOT NULL,
  `params` text,
  `api_key` varchar(40) NOT NULL,
  `ip_address` varchar(45) NOT NULL,
  `time` int NOT NULL,
  `rtime` float DEFAULT NULL,
  `authorized` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `manager_relation`
--

DROP TABLE IF EXISTS `manager_relation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `manager_relation` (
  `site_id` bigint unsigned NOT NULL,
  `users_id` int NOT NULL,
  `use_yn` char(1) NOT NULL DEFAULT 'Y',
  PRIMARY KEY (`site_id`,`users_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='사이트-매니저연결';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `manager_setting`
--

DROP TABLE IF EXISTS `manager_setting`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `manager_setting` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT 'id',
  `site_id` bigint unsigned NOT NULL COMMENT 'site id',
  `counselor_yn` char(1) NOT NULL DEFAULT 'Y' COMMENT '상담진행여부',
  `week_time` varchar(30) NOT NULL COMMENT '00:00|11:11 평일 시작 시:분|종료 시:분',
  `week_next_day` int NOT NULL DEFAULT '0' COMMENT '0 당일, 1 익일',
  `saturday` varchar(30) NOT NULL COMMENT '00:00|11:11 토요일 시작 시:분|종료 시:분',
  `saturday_next_day` int NOT NULL DEFAULT '0' COMMENT '0 당일, 1 익일',
  `saturday_yn` char(1) NOT NULL DEFAULT 'Y' COMMENT '토요일 휴무여부, N휴무',
  `sunday` varchar(30) NOT NULL COMMENT '00:00|11:11 일요일 시작 시:분|종료 시:분',
  `sunday_next_day` int NOT NULL DEFAULT '0' COMMENT '0 당일, 1 익일',
  `sunday_yn` char(1) NOT NULL DEFAULT 'Y' COMMENT '일요일 휴무여부, N휴무',
  `alarm_set` char(1) NOT NULL DEFAULT 'A' COMMENT 'A 1시간, B 30분, C 5분',
  `issue` varchar(30) NOT NULL DEFAULT '300|300|300' COMMENT '택배사별|동일지역|동일상품별 건수',
  `issue_yn` char(1) NOT NULL DEFAULT 'N' COMMENT '이슈활성화 여부',
  `level` varchar(30) NOT NULL DEFAULT 'Y|Y|Y|Y|Y' COMMENT '대응 레벨 설정',
  `level_yn` char(1) NOT NULL DEFAULT 'N' COMMENT '대응레벨 활성화 여부',
  `vote_yn` char(1) NOT NULL DEFAULT 'N' COMMENT '상담평가 사용여부',
  `vote_message` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '상담은 잘 받으셨나요? 상담에 대한 만족도를 선택해 주세요<br>상담품질을 개선하는데 중요한 자료로 활용할겠습니다. ^^' COMMENT '상담평가 메세지',
  `skin` char(1) NOT NULL DEFAULT 'A' COMMENT 'A, B, C 스킨설정. 기획서 순서대로',
  `quota_limit` int NOT NULL DEFAULT '30' COMMENT '일일 상담 할당 제한. 넘으면sms 발송',
  `limit_mail_send_date` date NOT NULL COMMENT '제한도달메일 1일 1회발송 체크를 위해',
  `break_time_yn` char(1) NOT NULL DEFAULT 'N' COMMENT 'N 상담원 휴식시간 비활성, Y 활성화',
  `break_time` varchar(30) NOT NULL DEFAULT '5|60' COMMENT '휴식시간|점심시간 분단위 설정',
  `work_time_else_yn` char(1) NOT NULL DEFAULT 'Y' COMMENT '근무시간 외 상담 접수',
  `change_counselor_auto_yn` char(1) NOT NULL DEFAULT 'N' COMMENT '상담원 변경 자동승인 Y : 자동승인, N : 수동승인',
  `customer_no_response_close_yn` char(1) NOT NULL DEFAULT 'N' COMMENT '상담 리스트(고객 답변 대기 중) 자동 종료 유무',
  `customer_no_response_close_time` smallint NOT NULL DEFAULT '0' COMMENT '상담 리스트(고객 답변 대기 중) 자동 종료 시간',
  `customer_no_response_close_message` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT '고객님 답변대기시간이 초과되어 상담이 자동종료 되었습니다. 상담을 원하실 경우 다시 신청해주세요. ^^',
  `vote_img` varchar(255) DEFAULT NULL COMMENT '상담평가 이미지',
  `counselor_no_response_close_yn` char(1) NOT NULL DEFAULT 'N' COMMENT '상담 리스트(고객 답변 대기 중) 자동 종료 유무',
  `counselor_no_response_close_time` int NOT NULL DEFAULT '0' COMMENT '상담 리스트(고객 답변 대기 중) 자동 종료 시간',
  `counselor_no_response_close_message` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '죄송합니다. 현재 상담 가능한 상담사가 없어 상담이 자동종료 되었습니다.\n원활한 상담이 이루어지지 못한 점 양해 부탁드립니다.',
  PRIMARY KEY (`id`),
  KEY `manager_id` (`site_id`),
  KEY `week_time` (`week_time`),
  KEY `counselor_yn` (`counselor_yn`),
  KEY `customer_no_response` (`customer_no_response_close_yn`,`customer_no_response_close_time`)
) ENGINE=InnoDB AUTO_INCREMENT=36825 DEFAULT CHARSET=utf8mb3 COMMENT='manager가 setting하나 site에 연결한다.\r\n(모든 매니저가 수정가능)\r\n';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `manager_setting_extra`
--

DROP TABLE IF EXISTS `manager_setting_extra`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `manager_setting_extra` (
  `site_id` bigint NOT NULL,
  `manager_id` int NOT NULL COMMENT '매니저 아이디',
  `key` varchar(50) NOT NULL COMMENT '설정키값',
  `name` varchar(100) DEFAULT NULL COMMENT '설정이름 - 필수 아님',
  `value` text COMMENT '데이터 값',
  `on_off` char(1) DEFAULT 'N' COMMENT '사용유무',
  `reg_datetime` datetime DEFAULT NULL COMMENT '등록시간',
  `edit_datetime` datetime DEFAULT NULL COMMENT '업데이트 시간',
  PRIMARY KEY (`site_id`,`manager_id`,`key`),
  KEY `idx_site_id` (`site_id`,`key`),
  KEY `idx_site_id_on_off` (`site_id`,`key`,`on_off`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='manager_setting 의 설정';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `mbi_partner`
--

DROP TABLE IF EXISTS `mbi_partner`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mbi_partner` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` char(20) NOT NULL COMMENT '제휴사 이름',
  `created_at` datetime NOT NULL COMMENT '생성일',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb3 COMMENT='제휴사';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `mbi_partner_credential`
--

DROP TABLE IF EXISTS `mbi_partner_credential`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mbi_partner_credential` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `mbi_partner_id` int unsigned NOT NULL COMMENT 'mbi_partner.id',
  `key` char(36) NOT NULL COMMENT '식별키 (uuid-v4)',
  `secret` varchar(1000) NOT NULL COMMENT '암호화된 비밀키',
  `is_active` enum('Y','N') DEFAULT 'N' COMMENT '인증키 활성화 상태',
  `updated_at` datetime DEFAULT NULL COMMENT '갱신일시',
  `created_at` datetime NOT NULL COMMENT '생성일시',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_app_key` (`key`),
  KEY `idx_is_active` (`is_active`),
  KEY `idx_mbi_partner_id` (`mbi_partner_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb3 COMMENT='제휴사 인증 정보';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `menu`
--

DROP TABLE IF EXISTS `menu`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `menu` (
  `id` int NOT NULL AUTO_INCREMENT,
  `site_id` bigint unsigned NOT NULL COMMENT '관리용 site_id',
  `contents` text NOT NULL COMMENT 'json eng:kor 형태',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='menu';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `mobile_login_history`
--

DROP TABLE IF EXISTS `mobile_login_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mobile_login_history` (
  `id` int NOT NULL AUTO_INCREMENT,
  `site_id` bigint NOT NULL COMMENT '사이트 ID',
  `user_id` int NOT NULL COMMENT '상담원 계정 ID',
  `login_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '로그인 일시',
  `life_time` int NOT NULL COMMENT '세션 유지시간',
  `login_ip` varchar(16) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '로그인 IP',
  PRIMARY KEY (`id`),
  UNIQUE KEY `mobile_login_history_uk` (`site_id`,`user_id`),
  KEY `mobile_login_history_login_at_index` (`login_at`)
) ENGINE=InnoDB AUTO_INCREMENT=37803 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='모바일 로그인 히스토리';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `modified_memo`
--

DROP TABLE IF EXISTS `modified_memo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `modified_memo` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT 'ID',
  `chat_list_id` char(30) COLLATE utf8mb4_general_ci NOT NULL COMMENT '상담방 ID (chat_list_id)',
  `memo_id` bigint NOT NULL COMMENT '메모 ID (chat.id)',
  `modified_at` datetime NOT NULL COMMENT '메모 수정 일시',
  `users_id` int NOT NULL COMMENT '메모 수정한 유저 ID (users.id)',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_memo_id` (`memo_id`),
  KEY `idx_chat_list` (`chat_list_id`,`memo_id`)
) ENGINE=InnoDB AUTO_INCREMENT=36977 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `module_assign`
--

DROP TABLE IF EXISTS `module_assign`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `module_assign` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `code` varchar(20) NOT NULL DEFAULT '0' COMMENT '분류코드',
  `p_code` varchar(20) DEFAULT NULL COMMENT '상위분류 코드. 대분류일경우 null',
  `name` varchar(100) NOT NULL DEFAULT '' COMMENT '분류명',
  `site_id` bigint unsigned NOT NULL COMMENT '사이트번호',
  `use` char(1) DEFAULT 'Y' COMMENT 'Y사용, N미사용',
  `reg_date` datetime NOT NULL COMMENT '등록일',
  `upd_date` datetime DEFAULT NULL COMMENT '수정일',
  PRIMARY KEY (`id`),
  KEY `p_code` (`p_code`,`site_id`,`use`),
  KEY `name` (`name`,`site_id`,`use`)
) ENGINE=InnoDB AUTO_INCREMENT=251 DEFAULT CHARSET=utf8mb3 COMMENT='모듈화 상담분류';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `id` int NOT NULL AUTO_INCREMENT,
  `site_id` bigint unsigned NOT NULL COMMENT '사이트 번호',
  `type` char(2) NOT NULL DEFAULT '' COMMENT '0 최초입력, 1 갱신, 2 상담원수 업그레이드, 3 상담원수 다운그레이드',
  `price` int NOT NULL COMMENT '가격',
  `limit` int NOT NULL COMMENT '최대 상담원 수',
  `reg_date` datetime NOT NULL COMMENT '등록일',
  `start_date` date NOT NULL COMMENT '시작일',
  `end_date` date NOT NULL COMMENT '만료일',
  PRIMARY KEY (`id`),
  KEY `site_id` (`site_id`)
) ENGINE=InnoDB AUTO_INCREMENT=36880 DEFAULT CHARSET=utf8mb3 COMMENT='주문유형';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `orders_reservation`
--

DROP TABLE IF EXISTS `orders_reservation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders_reservation` (
  `id` int NOT NULL AUTO_INCREMENT,
  `site_id` bigint unsigned NOT NULL COMMENT '사이트 번호',
  `users_id` int NOT NULL COMMENT '결제한 유저번호',
  `from` char(5) NOT NULL DEFAULT '' COMMENT '기존 인원수',
  `to` char(5) NOT NULL COMMENT '변동 인원수',
  `price` int NOT NULL COMMENT '결제금액',
  `order_month` date NOT NULL COMMENT '적용 일',
  `reg_date` datetime NOT NULL COMMENT '등록일(결제일)',
  `is_delete` char(1) NOT NULL DEFAULT 'N' COMMENT '처리여부 N미처리 Y처리완료',
  PRIMARY KEY (`id`),
  KEY `site_id` (`site_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='상담원수 다운그레이드시 예약테이블\n\n16->14 다운시 다음달 결제일에 14명으로 수정. (현재는 16명)';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `partner_api_access_info`
--

DROP TABLE IF EXISTS `partner_api_access_info`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `partners`
--

DROP TABLE IF EXISTS `partners`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `partners` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `partner_name` varchar(127) NOT NULL DEFAULT '' COMMENT '파트너사명',
  `partner_trial_day` int unsigned NOT NULL DEFAULT '0' COMMENT 'trial 무료 기간',
  `partner_kakao_fee` int unsigned NOT NULL DEFAULT '0' COMMENT '카카오 무료 건수',
  `partner_R_price` int unsigned NOT NULL DEFAULT '0' COMMENT '파트너별 레귤러 가격',
  `partner_S_price` int unsigned NOT NULL DEFAULT '0' COMMENT '파트너별 스탠다드 가격',
  `partner_code` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb3 COMMENT='파트너사 정보';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `payment_gateway`
--

DROP TABLE IF EXISTS `payment_gateway`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment_gateway` (
  `pg_code` varchar(20) COLLATE utf8mb3_unicode_ci NOT NULL COMMENT '결제사 코드',
  `pg_name` varchar(25) COLLATE utf8mb3_unicode_ci NOT NULL COMMENT '결제사 이름',
  `pg_status` char(1) COLLATE utf8mb3_unicode_ci NOT NULL DEFAULT '0' COMMENT '결제사 사용여부',
  `pg_admin_link` varchar(500) COLLATE utf8mb3_unicode_ci DEFAULT NULL COMMENT '결제사 관리자 페이지 링크',
  `created` datetime NOT NULL COMMENT '등록일시',
  `updated` datetime DEFAULT NULL COMMENT '수정일시',
  UNIQUE KEY `pg_code` (`pg_code`),
  KEY `pg_status` (`pg_status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_unicode_ci COMMENT='Payment Gateway 결제사 관리';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `payment_manage`
--

DROP TABLE IF EXISTS `payment_manage`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment_manage` (
  `pm_id` int unsigned NOT NULL AUTO_INCREMENT,
  `ad_id` int NOT NULL COMMENT '관리자 아이디',
  `site_id` bigint NOT NULL COMMENT '사이트 아이디',
  `pm_claim` varchar(255) NOT NULL DEFAULT '' COMMENT '청구 내역',
  `pm_money` int DEFAULT '0' COMMENT '청구 금액',
  `pm_claim_date` date NOT NULL COMMENT '청구일',
  `pm_deposit_datetime` datetime DEFAULT NULL COMMENT '입금일',
  `pm_deposit_ad_id` int DEFAULT '0' COMMENT '입금 일 변경 아이디',
  `pm_reg_datetime` datetime NOT NULL COMMENT '등록일',
  `pm_status` char(1) DEFAULT 'N' COMMENT '상태 N : 입금 확인중 , Y : 완료',
  PRIMARY KEY (`pm_id`),
  KEY `ad_id` (`ad_id`),
  KEY `site_id` (`site_id`),
  KEY `pm_claim_date` (`pm_claim_date`),
  KEY `pm_deposit_datetime` (`pm_deposit_datetime`),
  KEY `pm_reg_datetime` (`pm_reg_datetime`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `payment_tax`
--

DROP TABLE IF EXISTS `payment_tax`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment_tax` (
  `pt_id` int unsigned NOT NULL AUTO_INCREMENT,
  `pm_id` int NOT NULL COMMENT 'payment_manage id',
  `ad_id` int DEFAULT NULL COMMENT '관리자 ',
  `pt_status` char(1) DEFAULT 'N' COMMENT '세금 계산서 발행',
  `pt_print_datetime` datetime DEFAULT NULL COMMENT '세금 계산서 발행 일',
  `pt_reg_datetime` datetime DEFAULT NULL,
  PRIMARY KEY (`pt_id`),
  KEY `pm_id` (`pm_id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `policies`
--

DROP TABLE IF EXISTS `policies`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `policies` (
  `privacy` mediumtext COMMENT '개인정보 수집',
  `terms` mediumtext COMMENT '이용약관',
  `operation` mediumtext COMMENT '운영정책',
  `reg_date` datetime DEFAULT NULL,
  `content_type` varchar(40) NOT NULL COMMENT '약관 구분자 happytalk cafe24',
  `edit_date` datetime DEFAULT NULL COMMENT '수정시간',
  PRIMARY KEY (`content_type`),
  UNIQUE KEY `content_type_UNIQUE` (`content_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `private_price`
--

DROP TABLE IF EXISTS `private_price`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `private_price` (
  `id` int NOT NULL AUTO_INCREMENT,
  `price_code` char(100) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '요금 코드',
  `max_traffic` int DEFAULT '0' COMMENT '트래픽 (0: 무제한, 그 외 숫자는 제한)',
  `price` int DEFAULT '0' COMMENT '요금',
  `per_price` int DEFAULT '0' COMMENT '건당 요금',
  `sale_percent` int DEFAULT '0' COMMENT '할인 퍼센트',
  `sale_price` int DEFAULT '0' COMMENT '할인 금액',
  `admin_id` int NOT NULL DEFAULT '0' COMMENT '어드민 ID',
  PRIMARY KEY (`id`,`price_code`),
  UNIQUE KEY `private_price_price_code_uindex` (`price_code`)
) ENGINE=InnoDB AUTO_INCREMENT=793 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='개별 요금제';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `product_code`
--

DROP TABLE IF EXISTS `product_code`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_code` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '상품 코드 ID',
  `type` char(5) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '서비스 종류 HT(해피톡), CB(챗봇).... 계속 추가할 수 있다,',
  `is_use` tinyint NOT NULL DEFAULT '1' COMMENT '사용 여부 (0: 미사용, 1: 사용)',
  `admin_id` int DEFAULT NULL COMMENT '관리자 계정 ID',
  `created_at` datetime DEFAULT NULL COMMENT '생성 날짜',
  `updated_at` datetime DEFAULT NULL COMMENT '수정 날짜',
  PRIMARY KEY (`id`),
  KEY `product_code_type_index` (`type`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='상품 코드';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `public_key`
--

DROP TABLE IF EXISTS `public_key`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `public_key` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `site_id` bigint unsigned NOT NULL,
  `key_name` varchar(50) NOT NULL DEFAULT '' COMMENT '키 생성시의 user name',
  `key_email` varchar(100) NOT NULL DEFAULT '' COMMENT '키 생성시의 email',
  `key_fingerprint` varchar(50) NOT NULL DEFAULT '' COMMENT '키 생성시의 fingerprint',
  `key_reg_date` datetime NOT NULL COMMENT '키 등록일시',
  `key_expire_date` date DEFAULT NULL COMMENT '키 만료일',
  PRIMARY KEY (`id`),
  KEY `site_id` (`site_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `public_price`
--

DROP TABLE IF EXISTS `public_price`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `public_price` (
  `price_code` char(100) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '요금 코드',
  `product_code_id` int NOT NULL COMMENT '상품 코드 번호',
  `price_type` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '요금 타입',
  `name` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '요금제 이름',
  `version` int NOT NULL COMMENT '요금 버전',
  `admin_id` int NOT NULL DEFAULT '0' COMMENT '어드민 계정 ID',
  `start_at` datetime DEFAULT NULL COMMENT '시작일',
  `created_at` datetime DEFAULT NULL COMMENT '등록일',
  `updated_at` datetime DEFAULT NULL COMMENT '수정일',
  PRIMARY KEY (`price_code`),
  KEY `public_price_price_code_index` (`price_code`),
  KEY `public_price_product_code_id_index` (`product_code_id`),
  KEY `public_price_start_at_index` (`start_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='공동 정액 요금제';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `public_price_history`
--

DROP TABLE IF EXISTS `public_price_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `public_price_history` (
  `id` int NOT NULL AUTO_INCREMENT,
  `price_code` char(100) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '요금 코드',
  `product_code_id` int NOT NULL COMMENT '상품 코드 번호',
  `price_type` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '요금 타입',
  `name` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '요금제 이름',
  `max_traffic` int NOT NULL DEFAULT '0',
  `price` int NOT NULL DEFAULT '0',
  `per_price` int NOT NULL DEFAULT '0',
  `sale_percent` int NOT NULL DEFAULT '0',
  `sale_price` int NOT NULL DEFAULT '0',
  `version` int NOT NULL COMMENT '요금 버전',
  `admin_id` int DEFAULT NULL COMMENT '어드민 계정 ID',
  `start_at` datetime DEFAULT NULL COMMENT '시작일',
  `finish_at` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT NULL COMMENT '등록일',
  `updated_at` datetime DEFAULT NULL COMMENT '수정일',
  PRIMARY KEY (`id`),
  KEY `public_price_history_finish_at_index` (`finish_at`),
  KEY `public_price_history_price_code_index` (`price_code`),
  KEY `public_price_history_start_at_index` (`start_at`),
  KEY `public_price_history_version_index` (`version`),
  KEY `public_price_history_price_code_version_index` (`price_code`,`version`)
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='공동 정액 요금제 히스토리';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `push_check`
--

DROP TABLE IF EXISTS `push_check`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `push_check` (
  `chat_list_id` char(30) NOT NULL DEFAULT '',
  `hashkey` varchar(50) NOT NULL DEFAULT '',
  `device` char(3) NOT NULL DEFAULT '' COMMENT 'LT 롯데',
  `chat_id` int NOT NULL,
  `userid` int NOT NULL,
  `msg` text NOT NULL,
  `send_date` datetime NOT NULL,
  `result` char(3) NOT NULL DEFAULT 'Y',
  KEY `chat_list_id` (`chat_list_id`,`device`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='푸시 로그.. 임시';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `push_url`
--

DROP TABLE IF EXISTS `push_url`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `push_url` (
  `site_id` bigint unsigned NOT NULL COMMENT '관리용 site_id',
  `url` varchar(200) NOT NULL DEFAULT '' COMMENT '카테고리명',
  `id` varchar(45) DEFAULT NULL COMMENT '영문카테고리명',
  `password` varchar(50) NOT NULL DEFAULT '' COMMENT '유형',
  PRIMARY KEY (`site_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='템플릿 카테고리';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `rand_code`
--

DROP TABLE IF EXISTS `rand_code`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `rand_code` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `type` char(1) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='랜덤 코드 생성 테이블';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `response_alarm`
--

DROP TABLE IF EXISTS `response_alarm`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `response_alarm` (
  `id` int NOT NULL AUTO_INCREMENT,
  `chat_list_id` char(30) NOT NULL COMMENT '채팅방 번호',
  `counselor_id` int NOT NULL COMMENT '상담원 번호',
  `alarm_time` datetime DEFAULT NULL COMMENT '알람시간',
  PRIMARY KEY (`id`),
  KEY `chat_list_id` (`chat_list_id`),
  KEY `index_counselor_id_alarm_time` (`counselor_id`,`alarm_time`)
) ENGINE=InnoDB AUTO_INCREMENT=19640 DEFAULT CHARSET=utf8mb3 COMMENT='응답 알림';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `short_link`
--

DROP TABLE IF EXISTS `short_link`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `short_link` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT 'id',
  `type` varchar(15) NOT NULL COMMENT 'short link 종류 (chat_room: 채팅방)',
  `url` varchar(32) NOT NULL COMMENT 'short link',
  `org_url` varchar(255) DEFAULT NULL,
  `site_id` bigint DEFAULT NULL COMMENT '사이트 id',
  `chat_list_id` char(30) DEFAULT NULL COMMENT '채팅방 id',
  `creator_id` int NOT NULL DEFAULT '0' COMMENT 'short link 생성자 id (0: 시스템, n: login.users.id)',
  `chat_id` bigint DEFAULT NULL COMMENT '채팅 id',
  `reg_date` datetime NOT NULL COMMENT '등록일시',
  `expire_date` datetime DEFAULT NULL COMMENT '만료일시',
  `extra_data` text COMMENT '추가 정보(json)',
  PRIMARY KEY (`id`),
  KEY `url` (`url`),
  KEY `site_id` (`site_id`),
  KEY `chat_list_id` (`chat_list_id`),
  KEY `chat_id` (`chat_id`),
  KEY `org_url` (`org_url`)
) ENGINE=InnoDB AUTO_INCREMENT=272790 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `site`
--

DROP TABLE IF EXISTS `site`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `site` (
  `id` bigint unsigned NOT NULL,
  `name` varchar(100) NOT NULL DEFAULT '' COMMENT '고객사 명',
  `type` varchar(11) NOT NULL COMMENT 'code table의 id',
  `url` varchar(100) DEFAULT NULL COMMENT '고객사 홈페이지',
  `company_type` char(5) NOT NULL DEFAULT '' COMMENT '회사코드 type',
  `company_code` char(10) NOT NULL DEFAULT '' COMMENT '회사코드',
  `ceo_name` varchar(10) NOT NULL COMMENT '대표자 명',
  `charge_person` varchar(10) NOT NULL COMMENT '담당자 명',
  `charge_phone` varchar(1000) DEFAULT NULL COMMENT '담당자 연락처',
  `charge_email` varchar(1000) DEFAULT NULL COMMENT '담당자 이메일',
  `business_no` varchar(20) DEFAULT NULL COMMENT '사업자등록번호',
  `business_pic` varchar(255) DEFAULT NULL,
  `business_logo_pic` varchar(255) DEFAULT NULL,
  `business_logo_yn` char(1) DEFAULT 'N',
  `upjong` varchar(30) DEFAULT NULL COMMENT '업종',
  `zipcode` varchar(10) DEFAULT NULL COMMENT '우편번호',
  `address1` varchar(1000) DEFAULT NULL COMMENT '주소1',
  `address2` varchar(1000) DEFAULT NULL COMMENT '주소2',
  `use_yn` char(1) NOT NULL DEFAULT 'Y' COMMENT 'Y, N',
  `issue_yn` char(1) NOT NULL DEFAULT 'N' COMMENT 'N 이슈해제, Y 이슈활성화',
  `robot_yn` char(1) DEFAULT 'N' COMMENT 'N 이슈해제, Y 이슈활성화',
  `message_work` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '근무시간외 메세지',
  `message_busy` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '긴급메세지',
  `message_issue` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT 'busy time 메세지',
  `message_const` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '공사중 메세지',
  `message_robot` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin COMMENT '근무 시간 로봇 메세지',
  `message_greeting` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '먼저 접수된 순서대로 상담원이 응답을 준비하고 있습니다. 잠시만 기다려 주세요.<br>관계법령에 의거하여 고객님과의 상담내용은 자동으로 기록됩니다.' COMMENT '상담 인사말',
  `message_greeting_img` varchar(255) NOT NULL DEFAULT '' COMMENT '상담 인사말 이미지',
  `message_cannot_counsel` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '현재는 상담 가능한 상담원이 없습니다. <br>채팅이 원활히 이루어지지 못한 점 양해 부탁 드립니다. <br>잠시 후 다시 시도하세요.' COMMENT '상담불가 안내메시지',
  `order_id` int NOT NULL COMMENT '주문번호',
  `reg_date` datetime NOT NULL COMMENT '등록일',
  `work_yn` char(1) NOT NULL DEFAULT 'N' COMMENT 'N 근무시간외 메세지해제, Y 활성화',
  `busy_yn` char(1) NOT NULL DEFAULT 'N' COMMENT 'N busytime 메세지해제, Y 활성화',
  `greeting_yn` char(1) NOT NULL DEFAULT 'Y' COMMENT 'N 상담 인사말 해제, Y 활성화',
  `archive_period` tinyint NOT NULL DEFAULT '6' COMMENT '아카이브할 개월수',
  `slack_key` varchar(50) NOT NULL DEFAULT '' COMMENT '슬랙 토큰',
  `slack_channel` varchar(20) NOT NULL DEFAULT 'general' COMMENT '메세지 받을 채널',
  `title` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '1:1 채팅 상담 문의 드립니다.' COMMENT '상담제목 설정',
  `chat_info` text NOT NULL COMMENT '상담정보 영역',
  `push_type` char(1) NOT NULL DEFAULT 'O' COMMENT 'O자체푸시, P 푸시3, N 푸시사용안함, S 스마트택배 자체',
  `user_parameter` text NOT NULL COMMENT '커스텀 파라미터',
  `vote_yn` char(1) NOT NULL DEFAULT 'N' COMMENT 'N , Y 활성화',
  `service_status` char(1) NOT NULL DEFAULT 'R' COMMENT '서비스상태 O on, R ready, F freeze, D delete',
  `service_type` char(1) NOT NULL DEFAULT 'F' COMMENT '이용상품 T: Trial, F: Free, A: bAsic, R: Regular, S: Standard, B: Business, E: Enterprise',
  `pay_yn` char(1) NOT NULL DEFAULT 'Y' COMMENT '과금여부 Y 과금, N과금안함',
  `pay_method` char(1) NOT NULL DEFAULT 'C' COMMENT '결제방법 O온라인입금, C카드결제',
  `pay_date` char(2) NOT NULL DEFAULT '01' COMMENT '결제일',
  `pay_maintain_date` date NOT NULL COMMENT '계약유지일(만료일)',
  `tax_yn` char(1) NOT NULL DEFAULT 'N' COMMENT '세금계산서 발행여부',
  `account_count` int NOT NULL DEFAULT '0' COMMENT '허용계정수',
  `comment` text NOT NULL COMMENT '코멘트',
  `deposit_yn` char(1) NOT NULL DEFAULT 'N' COMMENT '입금여부. 매일 크론으로 체크하여 입금이 안되었으면 N으로 바꾼다',
  `otp_yn` char(1) NOT NULL DEFAULT 'N' COMMENT 'otp사용여부 기본 N',
  `otp_date` datetime DEFAULT NULL COMMENT 'otp사용일',
  `password_yn` char(1) DEFAULT 'N' COMMENT '비밀번호 변경 주기 사용여부 Y : 사용 , N : 사용 안함',
  `counselor_direct_yn` char(1) DEFAULT 'N' COMMENT '상담원 배분 사용 여부',
  `robot_id` int NOT NULL COMMENT '로봇 ID',
  `channel_direct_yn` char(1) DEFAULT 'N' COMMENT '채널 배분 사용',
  `syn_use` char(1) NOT NULL DEFAULT 'N' COMMENT '채팅요청시 토큰인증 사용여부',
  `syn_name` varchar(20) NOT NULL DEFAULT 'synctoken' COMMENT '채팅요청시 토큰인증 토큰명',
  `syn_url` varchar(255) NOT NULL DEFAULT '' COMMENT '채팅요청시 토큰인증 외부 API url',
  `syn_url_dev` varchar(255) NOT NULL DEFAULT '' COMMENT '채팅요청시 토큰인증 외부 api url 개발',
  `ip_limit_yn` enum('Y','N') NOT NULL DEFAULT 'N' COMMENT 'IP 제한 사용여부 Y : 사용 , N : 사용 안함',
  `partner_id` int DEFAULT '1',
  `trial_end` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `order` (`order_id`),
  KEY `idx_company` (`company_type`,`company_code`),
  KEY `idx_partner_id` (`partner_id`),
  KEY `idx_trial_end` (`service_type`,`service_status`,`trial_end`,`reg_date`,`partner_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='고객사 정보 정의';
/*!40101 SET character_set_client = @saved_cs_client */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb3 */ ;
/*!50003 SET character_set_results = utf8mb3 */ ;
/*!50003 SET collation_connection  = utf8mb3_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `site_after_update` AFTER UPDATE ON `site` FOR EACH ROW BEGIN

IF OLD.service_type != NEW.service_type THEN
IF NEW.service_type IN('A', 'R') THEN
INSERT INTO site_extra (site_id, extra_key, extra_name, extra_on_off, extra_message)
VALUES (OLD.id, 'pro_plan_trial', '프로 기능 추가 적용(trigger)', 1, NOW())
ON DUPLICATE KEY UPDATE extra_on_off = 1, extra_message = NOW();
ELSE
UPDATE site_extra SET extra_on_off = 0 WHERE site_id = OLD.id AND extra_key = 'pro_plan_trial';
END IF;
END IF;

END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `site_ai_feature`
--

DROP TABLE IF EXISTS `site_ai_feature`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `site_ai_feature` (
  `site_id` bigint unsigned NOT NULL COMMENT 'site_id',
  `use_ai_assistant` tinyint(1) DEFAULT '0' COMMENT '사용여부 (0: 비사용 / 1: 사용)',
  `organization_key` varchar(255) COLLATE utf8mb4_general_ci NOT NULL COMMENT 'AI 고객사 키',
  `organization_secret` text COLLATE utf8mb4_general_ci NOT NULL COMMENT 'AI 고객사 비밀키',
  `system_user_key` varchar(255) COLLATE utf8mb4_general_ci NOT NULL COMMENT 'AI 시스템 사용자 키',
  `system_user_secret` text COLLATE utf8mb4_general_ci NOT NULL COMMENT 'AI 시스템 사용자 비밀키',
  PRIMARY KEY (`site_id`),
  KEY `ix_use_ai_assistant` (`use_ai_assistant`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='고객사 AI 기능 사용여부';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `site_ai_plan`
--

DROP TABLE IF EXISTS `site_ai_plan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `site_ai_plan` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '레코드 PK',
  `site_id` bigint NOT NULL COMMENT '사이트 ID',
  `plan_id` bigint NOT NULL COMMENT '요금제 ID',
  `start_date` date NOT NULL COMMENT '플랜 시작일',
  `end_date` date DEFAULT NULL COMMENT '플랜 종료일(NULL=현재 적용 중)',
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `end_date_is_null` tinyint(1) GENERATED ALWAYS AS ((`end_date` is null)) STORED,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_site_start` (`site_id`,`start_date`),
  KEY `idx_site_current2` (`site_id`,`end_date_is_null`),
  KEY `idx_site_date` (`site_id`,`start_date`,`end_date`),
  KEY `idx_site_plan_id` (`plan_id`)
) ENGINE=InnoDB AUTO_INCREMENT=313 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='사이트별 요금제 이력';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `site_app_credential`
--

DROP TABLE IF EXISTS `site_app_credential`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `site_app_credential` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `site_id` bigint unsigned NOT NULL COMMENT 'site.id',
  `label` char(20) DEFAULT NULL COMMENT '라벨 (메모)',
  `key` char(36) NOT NULL COMMENT '식별키 (uuid-v4)',
  `secret` varchar(1000) NOT NULL COMMENT '암호화된 비밀키',
  `is_active` enum('Y','N') DEFAULT 'N' COMMENT '인증키 활성화 상태',
  `updated_at` datetime DEFAULT NULL COMMENT '갱신일시',
  `created_at` datetime NOT NULL COMMENT '생성일시',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_app_key` (`key`),
  KEY `idx_is_active` (`is_active`),
  KEY `idx_site_id` (`site_id`)
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb3 COMMENT='사이트 앱 인증 정보';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `site_calculate`
--

DROP TABLE IF EXISTS `site_calculate`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `site_calculate` (
  `site_id` bigint NOT NULL,
  `is_use` tinyint(1) DEFAULT '0',
  `free_account` int DEFAULT NULL COMMENT '무료 계정수',
  `calculate_day` int DEFAULT NULL COMMENT '정산일',
  `charge_users` text COMMENT '정산 담당자',
  `service_start_day` date DEFAULT NULL,
  `account_discount` int DEFAULT '0' COMMENT '계정할인 금액',
  `kakao_discount` int DEFAULT '0' COMMENT '카카오톡 할인금액',
  `is_detail_file_send` tinyint(1) DEFAULT '0' COMMENT '상세메일 발송 유무',
  PRIMARY KEY (`site_id`),
  KEY `index_calculate_day` (`calculate_day`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='정산 전용 테이블';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `site_calculate_backup`
--

DROP TABLE IF EXISTS `site_calculate_backup`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `site_calculate_backup` (
  `site_id` bigint NOT NULL,
  `is_use` tinyint(1) DEFAULT '0',
  `free_account` int DEFAULT NULL COMMENT '무료 계정수',
  `calculate_day` int DEFAULT NULL COMMENT '정산일',
  `charge_users` text COMMENT '정산 담당자',
  `service_start_day` date DEFAULT NULL,
  `account_discount` int DEFAULT '0' COMMENT '계정할인 금액',
  `kakao_discount` int DEFAULT '0' COMMENT '카카오톡 할인금액',
  `is_detail_file_send` tinyint(1) DEFAULT '0' COMMENT '상세메일 발송 유무'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `site_calculate_collection`
--

DROP TABLE IF EXISTS `site_calculate_collection`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `site_calculate_log`
--

DROP TABLE IF EXISTS `site_calculate_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `site_calculate_log` (
  `id` int NOT NULL AUTO_INCREMENT,
  `site_id` bigint DEFAULT NULL,
  `type` varchar(20) DEFAULT NULL COMMENT '타입',
  `old_value` text COMMENT '-',
  `now_value` text COMMENT '-',
  `change_datetime` datetime NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1165 DEFAULT CHARSET=utf8mb3 COMMENT='정산 전용 테이블';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `site_calculate_result`
--

DROP TABLE IF EXISTS `site_calculate_result`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `site_calculate_result` (
  `site_id` bigint NOT NULL,
  `calculate_day` date NOT NULL COMMENT '정산날짜',
  `use_account_start_date` date NOT NULL DEFAULT '0000-00-00' COMMENT '계정사용 비용 책정시간',
  `use_account_end_date` date NOT NULL COMMENT '계정사용 비용 책정시간',
  `use_channel_start_date` date NOT NULL COMMENT '채널사용 비용 책정날짜',
  `use_channel_end_date` date NOT NULL COMMENT '채널사용 비용 책정날짜',
  `bill_file` varchar(200) DEFAULT NULL COMMENT '파일명',
  `bill_detail_file` varchar(200) DEFAULT NULL,
  `bill_detail_create_datetime` datetime DEFAULT NULL,
  `bill_detail_is_mail_send` tinyint(1) DEFAULT '0',
  `send_mail_datetime` datetime DEFAULT NULL,
  `use_account` int DEFAULT '0' COMMENT '정산당시 사용 계정수',
  `free_account` int DEFAULT '0',
  `admin_id` int DEFAULT NULL COMMENT '처리자 / 메일 발송시 입력됨',
  `mail_users` text COMMENT '메일발송 사용자 내역',
  PRIMARY KEY (`site_id`,`calculate_day`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='정산 전용 테이블';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `site_calculate_result_logs`
--

DROP TABLE IF EXISTS `site_calculate_result_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `site_calculate_result_logs` (
  `id` int NOT NULL AUTO_INCREMENT,
  `site_id` bigint NOT NULL,
  `calculate_day` date NOT NULL COMMENT '정산날짜',
  `use_account_start_date` date NOT NULL DEFAULT '0000-00-00' COMMENT '계정사용 비용 책정시간',
  `use_account_end_date` date NOT NULL COMMENT '계정사용 비용 책정시간',
  `use_channel_start_date` date NOT NULL COMMENT '채널사용 비용 책정날짜',
  `use_channel_end_date` date NOT NULL COMMENT '채널사용 비용 책정날짜',
  `bill_file` varchar(200) DEFAULT NULL COMMENT '파일명',
  `bill_detail_file` varchar(200) DEFAULT NULL,
  `bill_detail_create_datetime` datetime DEFAULT NULL,
  `bill_detail_is_mail_send` tinyint(1) DEFAULT '0',
  `send_mail_datetime` datetime DEFAULT NULL,
  `use_account` int DEFAULT '0' COMMENT '정산당시 사용 계정수',
  `free_account` int DEFAULT '0',
  `admin_id` int DEFAULT NULL COMMENT '처리자 / 메일 발송시 입력됨',
  `mail_users` text COMMENT '메일발송 사용자 내역',
  `mail_title` text,
  `mail_contents` text,
  `mail_result` tinyint(1) DEFAULT '0' COMMENT '0: 전송대기, 1: 전송성공, 2: 전송실패',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=536 DEFAULT CHARSET=utf8mb3 COMMENT='정산 전용 테이블 - 메일발송 리스트';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `site_cash`
--

DROP TABLE IF EXISTS `site_cash`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `site_cash` (
  `site_id` bigint unsigned NOT NULL COMMENT '사이트 번호',
  `cash` bigint unsigned NOT NULL DEFAULT '0' COMMENT '현재 캐시',
  PRIMARY KEY (`site_id`),
  KEY `site_id` (`site_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='사이트 현재 캐시';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `site_cb_cash_history`
--

DROP TABLE IF EXISTS `site_cb_cash_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `site_cb_cash_history` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '챗봇 과금 내역 ID',
  `site_id` bigint DEFAULT NULL COMMENT '사이트 ID',
  `end_user_uuid` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '고객 식별 번호',
  `out_api` tinyint DEFAULT NULL COMMENT '채널 타입 (0: 해피톡, 1: 네이버, 2: 카카오, 7: 인스타그램)',
  `bot_id` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '봇 ID',
  `bot_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '봇 이름',
  `pay_type` tinyint NOT NULL DEFAULT '1' COMMENT '과금 타입 (0: 무료, 1: 선불, 2: 후불)',
  `amount` int NOT NULL DEFAULT '0' COMMENT '결제 금액',
  `sale_percent` int DEFAULT NULL COMMENT '할인 정보',
  `history_content` char(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '사용내역',
  `price_version` int DEFAULT NULL COMMENT '요금제 버전',
  `price_code` char(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `comment` char(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '비고',
  `used_at` datetime DEFAULT NULL COMMENT '사용일시',
  `created_at` datetime DEFAULT NULL COMMENT '등록 일시',
  PRIMARY KEY (`id`),
  KEY `site_cb_cash_history_site_id_index` (`site_id`),
  KEY `site_cb_cash_history_used_at_index` (`used_at`),
  KEY `site_cb_cash_history_end_user_uuid_index` (`end_user_uuid`)
) ENGINE=InnoDB AUTO_INCREMENT=8972284 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='사이트별 챗봇 과금 내역';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `site_cb_plan`
--

DROP TABLE IF EXISTS `site_cb_plan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `site_cb_plan` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '사이트별 이용 플랜 정보 고유값',
  `site_id` bigint NOT NULL COMMENT '사이트 ID',
  `type` tinyint NOT NULL DEFAULT '1' COMMENT '공용 혹은 개별 (1: 공용, 2: 개별)',
  `price_code` char(100) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '요금코드',
  `per_price_use` tinyint NOT NULL DEFAULT '1' COMMENT '건당 과금 사용 여부 (1: 사용, 0: 미사용)',
  `start_at` datetime NOT NULL COMMENT '요금제 적용(시작) 일자',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '생성 일자',
  PRIMARY KEY (`id`),
  KEY `site_cb_plan_price_code_start_at_index` (`price_code`,`start_at`),
  KEY `site_cb_plan_site_id_start_at_index` (`site_id`,`start_at`)
) ENGINE=InnoDB AUTO_INCREMENT=2127 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='챗봇 과금 사이트별 이용 플랜 정보';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `site_cb_plan_history`
--

DROP TABLE IF EXISTS `site_cb_plan_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `site_cb_plan_history` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '정보 로그 ID',
  `site_id` bigint NOT NULL COMMENT '사이트 ID',
  `plan_id` int NOT NULL COMMENT '사이트별 이용 플랜 정보 ID',
  `type` tinyint NOT NULL COMMENT '공용 개별 요금 관련 정보',
  `price_code` char(100) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT '요금 코드',
  `per_price_use` int NOT NULL COMMENT '건당 과금 사용 여부 (0: 미사용, 1: 사용)',
  `public_version` int NOT NULL COMMENT '공용 요금제인 경우 버전으로 구분할 수 있도록 함. 요금제 코드가 동일하므로..',
  `start_at` datetime DEFAULT NULL COMMENT '시작 날짜',
  `finish_at` datetime DEFAULT NULL COMMENT '플랜 사용 종료 일자',
  `admin_id` int DEFAULT NULL COMMENT '어드민 계정 ID',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '생성 일자',
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '업데이트날짜',
  PRIMARY KEY (`id`),
  UNIQUE KEY `site_cb_plan_history_plan_id_uindex` (`plan_id`),
  KEY `site_cb_plan_history_public_version_index` (`public_version`),
  KEY `site_cb_plan_history_site_id_plan_id_index` (`site_id`,`plan_id`),
  KEY `site_cb_plan_history_site_id_price_code_start_at_index` (`site_id`,`price_code`,`start_at`),
  KEY `site_cb_plan_history_start_at_finish_at_index` (`start_at`,`finish_at`)
) ENGINE=InnoDB AUTO_INCREMENT=2127 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='사이트 챗봇 이용 플랜 정보 로그';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `site_channel_cancel`
--

DROP TABLE IF EXISTS `site_channel_cancel`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `site_channel_cancel` (
  `scc_id` int unsigned NOT NULL AUTO_INCREMENT,
  `shr_type` smallint NOT NULL DEFAULT '2',
  `scr_type` char(4) NOT NULL DEFAULT 'main' COMMENT 'main : site_channel_relation , sub : site_channel_relation_sub',
  `site_id` bigint NOT NULL COMMENT 'site id',
  `shr_id` int NOT NULL COMMENT 'site_channel_relation , sub id',
  `shr_uuid` varchar(255) NOT NULL DEFAULT '',
  `sender_key` varchar(255) NOT NULL DEFAULT '',
  `users_id` bigint NOT NULL COMMENT 'users id',
  `scc_status` char(1) NOT NULL DEFAULT 'N' COMMENT 'Y : 해지 완료 , N : 해지 신청중 , C : 해지신청 취소',
  `scc_reg_datetime` datetime DEFAULT NULL COMMENT '신청일',
  `ad_id` int DEFAULT NULL COMMENT '처리자',
  `ad_comment` varchar(255) DEFAULT NULL COMMENT '취소 사유',
  `scc_cancel_datetime` datetime DEFAULT NULL COMMENT '처리일',
  `cancel_type` varchar(50) DEFAULT NULL COMMENT '취소유형',
  `cancel_name` varchar(50) DEFAULT NULL COMMENT '취소유형이름',
  `cancel_comment` text COMMENT '고객 취소 사유',
  PRIMARY KEY (`scc_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4762 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `site_channel_relation`
--

DROP TABLE IF EXISTS `site_channel_relation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `site_channel_relation` (
  `shr_id` int unsigned NOT NULL AUTO_INCREMENT COMMENT 'PK',
  `site_id` bigint NOT NULL COMMENT 'site PK',
  `shr_type` int DEFAULT '2' COMMENT 'REF channel.ch_type',
  `shr_uuid` varchar(255) NOT NULL DEFAULT '' COMMENT 'REF channel.ch_id',
  `shr_status` char(1) DEFAULT 'Y' COMMENT 'Y:enable N:disable',
  `sender_key` varchar(255) NOT NULL DEFAULT '' COMMENT 'customer channel key',
  `api_key` varchar(255) DEFAULT NULL COMMENT 'customer channel api key',
  `shr_cash` int unsigned NOT NULL DEFAULT '100' COMMENT '톡캐시 과금 단가',
  `shr_free` int unsigned NOT NULL DEFAULT '100' COMMENT '무료 제공 횟수',
  `shr_datetime` datetime DEFAULT NULL COMMENT 'created',
  `shr_up_datetime` datetime DEFAULT NULL,
  `ad_id` bigint DEFAULT NULL COMMENT '등록 관리자',
  `shr_clear_datetime` datetime NOT NULL COMMENT '해지일',
  `chat_status` char(1) DEFAULT 'Y' COMMENT '채팅 활성 비활성',
  `partner_match_mall_id` varchar(20) DEFAULT NULL COMMENT 'CAFE24: 멀티쇼핑몰 아이디와 매칭',
  `partner_match_tracking_id` varchar(127) DEFAULT NULL,
  `partner_match_tracking_name` varchar(127) DEFAULT NULL,
  `partner_type` int NOT NULL DEFAULT '0' COMMENT '커머스 연동 타입 / 0: 연동하지 않음, 1: 스마트스토어 (0을 제외한 음수는 각 커머스 연동 해제)',
  `partner_bind_mall_id` varchar(127) DEFAULT NULL COMMENT '커머스 연동 쇼핑몰 ID',
  `partner_nickname` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL COMMENT '커머스 연동 닉네임',
  `partner_datetime` datetime DEFAULT NULL COMMENT '커머스 연동일',
  `partner_clear_datetime` datetime DEFAULT NULL COMMENT '커머스 연동 해제일',
  `partner_status` char(1) DEFAULT 'N' COMMENT '커머스 연동 활성 비활성',
  `chat_btn_status` char(1) DEFAULT 'N' COMMENT 'v2 채팅버튼 사용유무',
  `shr_nickname` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  PRIMARY KEY (`shr_id`),
  UNIQUE KEY `site_id` (`site_id`,`shr_type`,`sender_key`),
  KEY `site_id_2` (`site_id`),
  KEY `shr_type` (`shr_type`,`sender_key`),
  KEY `shr_type_2` (`shr_type`,`shr_uuid`),
  KEY `shr_status` (`shr_status`)
) ENGINE=InnoDB AUTO_INCREMENT=11873 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `site_channel_relation_extra`
--

DROP TABLE IF EXISTS `site_channel_relation_extra`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `site_channel_relation_extra` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT COMMENT '단순 Primary Key. DB 레코드 식별 용이하게 하기 위한 필드. 실제로는 key, value 두개 필드로 데이터 저장, 조회',
  `shr_id` int unsigned NOT NULL COMMENT 'site_channel_relation.id 참조키',
  `extra_key` varchar(200) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '데이터 Key.',
  `extra_value` text COLLATE utf8mb4_bin COMMENT '데이터 Value',
  `upd_time` datetime(6) DEFAULT NULL COMMENT '최종 갱신 시간',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uni_scre_shrid_key_value` (`shr_id`,`extra_key`),
  CONSTRAINT `site_channel_relation_extra_ibfk_1` FOREIGN KEY (`shr_id`) REFERENCES `site_channel_relation` (`shr_id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=48 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin COMMENT='채널 추가 데이터';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `site_channel_relation_sub`
--

DROP TABLE IF EXISTS `site_channel_relation_sub`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `site_channel_relation_sub` (
  `shr_id` int unsigned NOT NULL AUTO_INCREMENT,
  `site_id` bigint NOT NULL COMMENT 'site PK',
  `shr_type` char(2) NOT NULL DEFAULT '' COMMENT 'REF channel.ch_type',
  `shr_uuid` varchar(255) NOT NULL DEFAULT '' COMMENT 'REF channel.ch_id',
  `shr_status` char(1) NOT NULL DEFAULT 'Y' COMMENT 'Y:enable N:disable',
  `sender_key` varchar(255) NOT NULL DEFAULT '' COMMENT 'customer channel key',
  `api_key` varchar(255) DEFAULT NULL COMMENT 'customer channel api key',
  `shr_datetime` datetime DEFAULT NULL COMMENT '등록일',
  `shr_up_datetime` datetime DEFAULT NULL,
  `ad_id` bigint DEFAULT NULL COMMENT '등록한 관리자',
  `shr_clear_datetime` datetime DEFAULT NULL COMMENT '해지일',
  `chat_status` char(1) NOT NULL DEFAULT 'Y' COMMENT '채팅방 활성화',
  `partner_match_mall_id` varchar(20) DEFAULT NULL COMMENT 'CAFE24: 멀티쇼핑몰 아이디와 매칭',
  `partner_match_tracking_id` varchar(127) DEFAULT NULL,
  `partner_match_tracking_name` varchar(127) DEFAULT NULL,
  `partner_type` int NOT NULL DEFAULT '0' COMMENT '커머스 연동 타입 / 0: 연동하지 않음, 1: 스마트스토어 (0을 제외한 음수는 각 커머스 연동 해제)',
  `partner_bind_mall_id` varchar(127) DEFAULT NULL COMMENT '커머스 연동 쇼핑몰 ID',
  `partner_nickname` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL COMMENT '커머스 연동 닉네임',
  `partner_datetime` datetime DEFAULT NULL COMMENT '커머스 연동일',
  `partner_clear_datetime` datetime DEFAULT NULL COMMENT '커머스 연동 해제일',
  `partner_status` char(1) DEFAULT 'N' COMMENT '커머스 연동 활성 비활성',
  `chat_btn_status` char(1) DEFAULT 'N' COMMENT 'v2 채팅버튼 사용유무',
  `shr_nickname` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL,
  PRIMARY KEY (`shr_id`),
  UNIQUE KEY `site_id` (`site_id`,`shr_type`,`sender_key`),
  KEY `site_id_2` (`site_id`),
  KEY `shr_type` (`shr_type`,`sender_key`),
  KEY `shr_status` (`chat_status`),
  KEY `shr_type_2` (`shr_type`,`shr_uuid`)
) ENGINE=InnoDB AUTO_INCREMENT=4939 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `site_channel_relation_sub_extra`
--

DROP TABLE IF EXISTS `site_channel_relation_sub_extra`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `site_channel_request`
--

DROP TABLE IF EXISTS `site_channel_request`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `site_channel_request` (
  `scr_id` int unsigned NOT NULL AUTO_INCREMENT,
  `site_id` bigint NOT NULL COMMENT '사이트 아이디',
  `shr_type` smallint NOT NULL DEFAULT '2' COMMENT '1: 네이버 , 2: 카카오톡 , 3:페이스북',
  `shr_uuid` varchar(255) NOT NULL DEFAULT '' COMMENT '연동 키',
  `sender_key` varchar(255) DEFAULT '',
  `scr_status` char(1) NOT NULL DEFAULT 'N' COMMENT 'N : 신청중 , Y : 신청완료',
  `users_id` int NOT NULL COMMENT '신청인 아이디',
  `ad_id` int DEFAULT NULL,
  `ad_comment` varchar(255) DEFAULT NULL COMMENT '관리자 코멘트',
  `scr_reg_datetime` datetime NOT NULL COMMENT '신청 일',
  `scr_relation_datetime` datetime DEFAULT NULL COMMENT '승인 일',
  PRIMARY KEY (`scr_id`),
  KEY `site_id` (`site_id`),
  KEY `shr_type` (`shr_type`)
) ENGINE=InnoDB AUTO_INCREMENT=10121 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `site_channel_termination`
--

DROP TABLE IF EXISTS `site_channel_termination`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `site_channel_termination` (
  `id` int unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
  `shr_id` int unsigned NOT NULL COMMENT 'shr 아이디',
  `site_id` bigint NOT NULL COMMENT 'site 아이디',
  `shr_type` tinyint unsigned DEFAULT '2' COMMENT '채널타입 1:네이버, 2:카카오톡',
  `shr_uuid` varchar(255) NOT NULL DEFAULT '' COMMENT '채널  uuid',
  `shr_status` char(1) DEFAULT 'Y' COMMENT 'Y:enable N:disable',
  `sender_key` varchar(255) NOT NULL COMMENT 'sender_key',
  `api_key` varchar(255) DEFAULT NULL COMMENT 'api key',
  `shr_cash` int unsigned NOT NULL DEFAULT '100' COMMENT '톡캐시 과금 단가',
  `shr_free` int unsigned NOT NULL DEFAULT '100' COMMENT '무료 제공 횟수',
  `shr_datetime` datetime DEFAULT NULL COMMENT '연동일',
  `shr_up_datetime` datetime DEFAULT NULL COMMENT '연동 수정일',
  `ad_uid` bigint unsigned DEFAULT NULL COMMENT '등록자 ID',
  `ad_name` varchar(100) DEFAULT NULL COMMENT '등록자 명',
  `shr_clear_datetime` datetime NOT NULL COMMENT '해지일',
  `chat_status` char(1) DEFAULT 'Y' COMMENT '채팅 활성 비활성',
  `partner_match_mall_id` varchar(20) DEFAULT NULL COMMENT 'CAFE24 몰 아이디와 매칭',
  `partner_match_tracking_id` varchar(127) DEFAULT NULL COMMENT '대표 택배사 아이디 매칭',
  `partner_match_tracking_name` varchar(127) DEFAULT NULL COMMENT '대표 택배사 명',
  `name` varchar(100) NOT NULL DEFAULT '' COMMENT '고객사 명',
  `test_value` char(1) DEFAULT 'N' COMMENT '테스트계정여부',
  `partner_id` int unsigned DEFAULT '1' COMMENT '파트너 id',
  `termination_uid` varchar(30) NOT NULL DEFAULT '' COMMENT '해지자 아이디',
  `termination_name` varchar(100) NOT NULL DEFAULT '' COMMENT '해지자 명',
  PRIMARY KEY (`id`),
  KEY `idx_shr_type` (`shr_type`),
  KEY `idx_site_id` (`site_id`)
) ENGINE=InnoDB AUTO_INCREMENT=4285 DEFAULT CHARSET=utf8mb3 COMMENT='채널 해지 리스트';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `site_chat_btn_pos`
--

DROP TABLE IF EXISTS `site_chat_btn_pos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `site_chat_btn_pos` (
  `id` int NOT NULL AUTO_INCREMENT,
  `site_id` bigint NOT NULL,
  `partner_id` tinyint(1) DEFAULT '0' COMMENT '1 : 해피톡 , 2 : cafe24',
  `shops_no` tinyint DEFAULT NULL COMMENT '쇼핑몰 번호',
  `shops_name` varchar(100) DEFAULT NULL COMMENT '쇼핑몰 명',
  `yid` varchar(100) DEFAULT NULL COMMENT '카카오톡 엘로우 아이디',
  `scr_type` char(4) DEFAULT 'main' COMMENT '엘로우 아이디 연동테이블 main : site_channel_relation , sub : site_channel_relation_sub',
  `scr_id` int DEFAULT '0' COMMENT '엘로우 아이디 id',
  `script_name` varchar(255) DEFAULT NULL COMMENT '암호화된 스크립트명',
  `script_no` varchar(100) DEFAULT NULL COMMENT '파트너사 스크립트 번호',
  `reg_date` datetime DEFAULT NULL COMMENT '생성일',
  `reg_update` datetime DEFAULT NULL COMMENT '수정일',
  PRIMARY KEY (`id`),
  UNIQUE KEY `script_name` (`script_name`),
  UNIQUE KEY `scr_type` (`scr_type`,`scr_id`),
  KEY `site_id` (`site_id`)
) ENGINE=InnoDB AUTO_INCREMENT=341 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `site_counselor_mealtime`
--

DROP TABLE IF EXISTS `site_counselor_mealtime`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `site_counselor_mealtime` (
  `site_id` bigint NOT NULL,
  `scm_status` char(1) DEFAULT '' COMMENT '상담원 식사시간 적용 ON : Y , OFF : N',
  `scm_group` char(1) DEFAULT '' COMMENT '식사시간 일괄적용 Y : 일괄 , N : 개별',
  `scm_start_time` time DEFAULT NULL COMMENT '시작시간',
  `scm_end_time` time DEFAULT NULL COMMENT '종료시간',
  `scm_message_status` char(1) DEFAULT 'Y' COMMENT '식사 시간 안내 메세지 ON : Y , OFF : N',
  `scm_message` mediumtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin COMMENT '식사 시간 안내 메세지',
  `scm_reg_datetime` datetime NOT NULL COMMENT '등록일',
  `scm_reg_updatetime` datetime NOT NULL COMMENT '수정일',
  PRIMARY KEY (`site_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `site_custom`
--

DROP TABLE IF EXISTS `site_custom`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `site_custom` (
  `site_id` bigint NOT NULL,
  `value` text CHARACTER SET utf8mb3 COLLATE utf8mb3_unicode_ci,
  `regdt` datetime DEFAULT NULL,
  `udtdt` datetime DEFAULT NULL,
  PRIMARY KEY (`site_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `site_dormant`
--

DROP TABLE IF EXISTS `site_dormant`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `site_dormant` (
  `site_id` bigint unsigned NOT NULL,
  `partner_id` int NOT NULL DEFAULT '1' COMMENT '파트너사 아이디',
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '회사명',
  `dormant_date` datetime DEFAULT NULL COMMENT '전환일',
  `ad_uid` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '파기 담당자 아이디',
  `ad_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '파기 담당자명',
  `auto_delete` char(1) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Y' COMMENT '데이터 자동 삭제 여부 기본:Y, 결제 방식 후불:N',
  `delete_data` char(1) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'N' COMMENT '데이터 삭제 여부',
  `delete_chat` char(1) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'N' COMMENT '채팅 데이터 삭제 여부',
  `delete_biztalk` char(1) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'N' COMMENT '비즈톡 데이터 삭제 여부',
  PRIMARY KEY (`site_id`),
  KEY `index_name` (`name`),
  KEY `index_dormant_date` (`dormant_date`),
  KEY `index_auto_delete` (`auto_delete`),
  KEY `index_delete_data` (`delete_data`),
  KEY `index_delete_chat` (`delete_chat`),
  KEY `index_delete_biztalk` (`delete_biztalk`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='휴면 고객사 삭제 기록';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `site_extra`
--

DROP TABLE IF EXISTS `site_extra`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `site_extra` (
  `site_id` bigint NOT NULL,
  `extra_key` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '사용할 key',
  `extra_name` char(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `extra_on_off` tinyint(1) NOT NULL DEFAULT '0' COMMENT '0 : off , 1 : on',
  `extra_image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '이미지',
  `extra_message` mediumtext COLLATE utf8mb4_unicode_ci COMMENT '내용',
  `extra_value` int DEFAULT '0',
  PRIMARY KEY (`site_id`,`extra_key`),
  UNIQUE KEY `index_site_id_extra_key` (`site_id`,`extra_key`),
  KEY `site_id` (`site_id`),
  KEY `extra_key` (`extra_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='사이트 확장 설정';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `site_extra_btns`
--

DROP TABLE IF EXISTS `site_extra_btns`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `site_extra_btns` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `site_id` bigint NOT NULL,
  `extra_key` varchar(255) NOT NULL DEFAULT '' COMMENT '사용할 key',
  `btn_sort` tinyint DEFAULT '1' COMMENT '버튼 순서',
  `btn_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT '' COMMENT '버튼 명',
  `btn_url` varchar(255) DEFAULT '' COMMENT '버튼 액션 URL',
  `btn_url_mobile` varchar(255) DEFAULT '' COMMENT '버튼 액션 URL(mobile)',
  PRIMARY KEY (`id`),
  KEY `idx_site_id_extra_key` (`site_id`,`extra_key`)
) ENGINE=InnoDB AUTO_INCREMENT=2664 DEFAULT CHARSET=utf8mb3 COMMENT='자동메시지 버튼 정보';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `site_groups`
--

DROP TABLE IF EXISTS `site_groups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `site_groups` (
  `site_id` bigint NOT NULL COMMENT 'SITE ID',
  `site_group` varchar(45) NOT NULL COMMENT '''group code''',
  `group_division` varchar(45) NOT NULL COMMENT '그룹구분',
  `use_yn` char(1) NOT NULL DEFAULT 'Y',
  `reg_datetime` datetime DEFAULT NULL,
  `upd_datetime` datetime DEFAULT NULL,
  `group_name` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`site_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='site_id  그룹화';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `site_limit_ip`
--

DROP TABLE IF EXISTS `site_limit_ip`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `site_limit_ip` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `site_id` bigint unsigned NOT NULL DEFAULT '0' COMMENT '사이트 번호',
  `sort` int NOT NULL DEFAULT '0' COMMENT '순서',
  `ip_addr` varchar(255) NOT NULL DEFAULT '' COMMENT 'IP Address',
  `reg_date` datetime NOT NULL COMMENT '등록일',
  PRIMARY KEY (`id`),
  KEY `site_id` (`site_id`)
) ENGINE=InnoDB AUTO_INCREMENT=58993 DEFAULT CHARSET=utf8mb3 COMMENT='상담평가';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `site_logs`
--

DROP TABLE IF EXISTS `site_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `site_logs` (
  `id` int NOT NULL AUTO_INCREMENT,
  `site_id` bigint unsigned DEFAULT NULL,
  `type` char(1) NOT NULL DEFAULT 'A' COMMENT '수동 M, 자동 A',
  `kind` char(1) NOT NULL DEFAULT 'A' COMMENT '로그종류  A 아카이브, K 키발급, S 매니저액션',
  `request_user` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '신청자',
  `request_content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '신청내용',
  `request_date` datetime NOT NULL COMMENT '신청일시',
  `apply_id` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '적용 아이디',
  `apply_content` text CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL COMMENT '적용내용',
  `apply_date` datetime NOT NULL COMMENT '적용일시',
  `archive_id` int NOT NULL COMMENT 'archive_log의 id',
  PRIMARY KEY (`id`),
  KEY `idx_site_id` (`site_id`),
  KEY `idx_request_date` (`site_id`,`request_date`),
  KEY `idx_request_user` (`site_id`,`request_user`)
) ENGINE=InnoDB AUTO_INCREMENT=94145776 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `site_logs_category_eng`
--

DROP TABLE IF EXISTS `site_logs_category_eng`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `site_logs_category_eng` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `src_name` varchar(100) DEFAULT NULL COMMENT '원 이름(한글)',
  `target_name` varchar(100) DEFAULT NULL COMMENT '변경할 이름(영문)',
  `use_yn` char(1) DEFAULT NULL COMMENT '사용여부',
  `desc` varchar(200) DEFAULT NULL COMMENT '설명',
  `reg_date` datetime DEFAULT NULL COMMENT '등록일자',
  PRIMARY KEY (`id`),
  KEY `idx_src_name` (`src_name`),
  KEY `idx_target_name` (`target_name`),
  KEY `idx_use_yn` (`use_yn`)
) ENGINE=InnoDB AUTO_INCREMENT=143 DEFAULT CHARSET=utf8mb3 COMMENT='통계지표 테이블';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `site_mbi_partner_relation`
--

DROP TABLE IF EXISTS `site_mbi_partner_relation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `site_mbi_partner_relation` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `mbi_partner_id` int unsigned NOT NULL COMMENT 'mbi_partner.id',
  `site_id` bigint unsigned NOT NULL COMMENT 'site.id',
  `is_active` enum('Y','N') DEFAULT 'Y' COMMENT '연동 활성화 상태',
  `started_at` datetime NOT NULL COMMENT '연동 시작일시',
  `ended_at` datetime DEFAULT NULL COMMENT '연동 종료일시',
  PRIMARY KEY (`id`),
  KEY `idx_mbi_partner_id` (`mbi_partner_id`),
  KEY `idx_site_id` (`site_id`),
  KEY `idx_is_active` (`is_active`),
  KEY `idx_started_at` (`started_at`),
  KEY `idx_ended_at` (`ended_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='사이트와 제휴사 연동 정보';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `site_partner`
--

DROP TABLE IF EXISTS `site_partner`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `site_partner` (
  `site_id` bigint NOT NULL,
  `partner_id` int NOT NULL DEFAULT '1' COMMENT '파트너업체 아이디(1 : happytalk , 2 : cafe24)',
  `mall_id` varchar(127) NOT NULL DEFAULT '' COMMENT '파트너 사의 쇼핑몰 관리자 아이디',
  `access_token` text COMMENT '파트너 사의 API 통신 Access Token',
  `refresh_token` text COMMENT '파트너 사의 API 통신 Token',
  `expires_at` datetime DEFAULT NULL COMMENT '파트너 사의 Access Token 만료 시간',
  `refresh_token_expires_at` datetime DEFAULT NULL,
  `mall_persnor_agree` tinyint(1) NOT NULL DEFAULT '0' COMMENT '0 : 미동의 , 1 : 동의',
  `client_id` varchar(50) DEFAULT NULL,
  `client_secret` varchar(100) DEFAULT NULL,
  `refresh_cron_rs` tinyint DEFAULT NULL,
  `refresh_cron_reg_date` datetime DEFAULT NULL,
  `reg_date` datetime DEFAULT NULL COMMENT '등록 일시',
  `upd_date` datetime DEFAULT NULL,
  `api_domain` varchar(200) DEFAULT NULL COMMENT 'API 호출용 도메인 : 있을 경우에는 해당 도메인을 사용',
  `cancel_date` datetime DEFAULT NULL COMMENT '연동해제일자',
  `status` char(1) NOT NULL DEFAULT 'Y' COMMENT '(연동: Y: 연동해지: N)',
  PRIMARY KEY (`site_id`,`mall_id`),
  KEY `reg_date` (`reg_date`),
  KEY `expires_at` (`expires_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `site_plan`
--

DROP TABLE IF EXISTS `site_plan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `site_plan` (
  `site_id` bigint unsigned NOT NULL COMMENT '사이트 번호',
  `plan_date` char(7) NOT NULL COMMENT '예약 년월(2016-08)',
  `plan_type` char(2) NOT NULL COMMENT '예약 종류(ST: service_type, AC: account_count)',
  `plan_value` varchar(5) DEFAULT NULL COMMENT '예약 값',
  `status` char(1) NOT NULL DEFAULT 'W' COMMENT '변경상태(W:대기, C:취소, S: 성공, F: 실패)',
  `status_date` datetime DEFAULT NULL COMMENT '주문상태 변경 일시',
  `reg_date` datetime DEFAULT NULL COMMENT '대기(W) 일시',
  `cancel_date` datetime DEFAULT NULL COMMENT '취소(C) 일시',
  `success_date` datetime DEFAULT NULL COMMENT '성공(S) 일시',
  `fail_date` datetime DEFAULT NULL COMMENT '실패(F) 일시',
  PRIMARY KEY (`plan_date`,`site_id`,`plan_type`),
  KEY `site_id` (`site_id`),
  KEY `status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='서비스 상품 변경 예약';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `site_plan_temp`
--

DROP TABLE IF EXISTS `site_plan_temp`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `site_plan_temp` (
  `site_id` bigint NOT NULL COMMENT '사이트 ID',
  `price_code` char(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '요금 코드',
  `max_traffic` int DEFAULT '0' COMMENT '트래픽',
  `type` int DEFAULT '0' COMMENT '요금제 타입 (1: 공용, 2: 개별)',
  `finish_at` datetime NOT NULL COMMENT '종료일자',
  PRIMARY KEY (`site_id`),
  KEY `site_plan_temp_site_id_finish_at_index` (`site_id`,`finish_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='사이트 임시 플랜';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `site_postback`
--

DROP TABLE IF EXISTS `site_postback`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `site_postback` (
  `site_id` bigint unsigned NOT NULL,
  `postback_url` varchar(255) NOT NULL DEFAULT '',
  PRIMARY KEY (`site_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `site_profile_bot`
--

DROP TABLE IF EXISTS `site_profile_bot`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `site_profile_bot` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT 'pk',
  `site_id` bigint NOT NULL DEFAULT '0' COMMENT 'site id',
  `on_off` char(1) COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'N' COMMENT '프로필봇 실행 여부 Y : ON , N : OFF',
  `profile_bot_guide_message` varchar(500) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '프로필봇 안내메세지',
  `image_url` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '프로필봇 이미지 주소',
  `image_name` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '이미지 명',
  `send_type` tinyint NOT NULL DEFAULT '0' COMMENT '발송 시점\n0 : 상담원 연결전\n1 : 상담원 연결후',
  `privacy_use` char(1) COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'Y' COMMENT '개인정보 사용유무\\nY : 사용\\nN : 사용 안함',
  `privacy_url` varchar(255) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '개인정보 url',
  `passivity_use` char(1) COLLATE utf8mb4_general_ci DEFAULT 'N' COMMENT '개인정보 수동 발송 (상담원 발소)\\nY : 사용\\nN : 미사용',
  `reg_timestamp` int NOT NULL DEFAULT '0' COMMENT '등록일',
  `udp_timestamp` int DEFAULT '0' COMMENT '수정일',
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNI_SITE` (`site_id`),
  KEY `IDX_SITE_DATETIME` (`site_id`,`reg_timestamp`)
) ENGINE=InnoDB AUTO_INCREMENT=5883 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `site_profile_bot_info`
--

DROP TABLE IF EXISTS `site_profile_bot_info`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `site_profile_bot_info` (
  `site_id` bigint NOT NULL COMMENT 'site id',
  `info_key` char(45) COLLATE utf8mb4_general_ci NOT NULL DEFAULT '' COMMENT 'site_users_info info_key',
  `info_key_use` char(1) COLLATE utf8mb4_general_ci NOT NULL DEFAULT 'Y' COMMENT 'Y : 사용 , N : 사용안함',
  `reg_timestamp` int NOT NULL DEFAULT '0' COMMENT '등록일',
  `udp_timestamp` int NOT NULL DEFAULT '0' COMMENT '수정일',
  `info_sort` tinyint NOT NULL DEFAULT '0',
  `info_custom_name` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '커스텀 명칭',
  UNIQUE KEY `UNI_SITE_INFO_KEY` (`site_id`,`info_key`),
  KEY `IDX_SITE_INFO_USE` (`site_id`,`info_key_use`),
  KEY `IDX_SORT` (`info_sort`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `site_relation`
--

DROP TABLE IF EXISTS `site_relation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `site_relation` (
  `site_id` bigint unsigned NOT NULL COMMENT '로그인 ',
  `site_id2` bigint unsigned NOT NULL COMMENT '나와 연결된 사이트 아이디',
  `use_yn` char(1) NOT NULL DEFAULT 'Y' COMMENT '사용여부',
  `approve_yn` char(1) NOT NULL DEFAULT 'N' COMMENT '승인여부',
  `approve_id` int NOT NULL COMMENT '승인요청 아이디',
  `approve_reg_date` datetime NOT NULL COMMENT '승인요청일시',
  `approve_date` datetime NOT NULL COMMENT '승인일시',
  `approve_code` varchar(50) NOT NULL DEFAULT 'N' COMMENT '협력업체 인식코드 번',
  KEY `site2` (`site_id2`),
  KEY `site_id` (`site_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='사이트간 연결';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `site_relation_code`
--

DROP TABLE IF EXISTS `site_relation_code`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `site_relation_code` (
  `site_id` bigint unsigned NOT NULL COMMENT 'my site_id',
  `site_id2` bigint unsigned NOT NULL COMMENT '협력업체 site_id',
  `use_yn` char(1) NOT NULL DEFAULT 'Y' COMMENT '사용여부',
  `approve_code` varchar(50) NOT NULL DEFAULT 'N' COMMENT '협력업체 인식코드 번',
  `reg_date` datetime NOT NULL COMMENT '승인요청일시',
  KEY `site2` (`site_id2`),
  KEY `site_id` (`site_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='사이트간 연결';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `site_users_extra`
--

DROP TABLE IF EXISTS `site_users_extra`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `site_users_extra` (
  `t_users_id` int NOT NULL,
  `key` varchar(45) NOT NULL,
  `value` text,
  PRIMARY KEY (`key`,`t_users_id`),
  UNIQUE KEY `t_users_id_UNIQUE` (`t_users_id`,`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='사용자 확장 정보';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `site_users_id`
--

DROP TABLE IF EXISTS `site_users_id`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `site_users_id` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `site_id` bigint DEFAULT NULL,
  `uuid` varchar(100) DEFAULT NULL,
  `users_id` varchar(255) DEFAULT NULL,
  `t_users_id` bigint DEFAULT NULL,
  `reg_datetime` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `users_id` (`users_id`),
  KEY `index_uuid` (`uuid`),
  KEY `idx_t_users_id` (`t_users_id`),
  KEY `site_id_users_id` (`site_id`,`users_id`)
) ENGINE=InnoDB AUTO_INCREMENT=43377697 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `site_users_id_1000216835`
--

DROP TABLE IF EXISTS `site_users_id_1000216835`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `site_users_id_1000216835` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `site_id` bigint DEFAULT NULL,
  `uuid` varchar(100) DEFAULT NULL,
  `users_id` varchar(255) DEFAULT NULL,
  `t_users_id` bigint DEFAULT NULL,
  `reg_datetime` datetime DEFAULT NULL,
  `concat('잠재고객/',replace(uuid, '1000216835_', ''))` varchar(105) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=408428 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `site_users_info`
--

DROP TABLE IF EXISTS `site_users_info`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `site_users_info` (
  `site_id` bigint NOT NULL,
  `users_id` varchar(255) CHARACTER SET utf8mb3 COLLATE utf8mb3_bin NOT NULL DEFAULT '' COMMENT '고객정보 관리 ID',
  `info_key` varchar(45) NOT NULL COMMENT '고객정보 항목',
  `info_value` text COMMENT '고객정보 값',
  PRIMARY KEY (`site_id`,`users_id`,`info_key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='users_id 고객정보';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `site_volume`
--

DROP TABLE IF EXISTS `site_volume`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `site_volume` (
  `site_id` bigint NOT NULL,
  `volume` varchar(10) DEFAULT 'small' COMMENT 'xlarge 10000 ~ (1day)\n large  5000 ~ 10000\nmiddle 3000 ~ 5000\nsmall   1000 ~ 3000\nmini     ~ 1000',
  `reg_datetime` datetime DEFAULT NULL,
  `upd_datetime` datetime DEFAULT NULL,
  PRIMARY KEY (`site_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='사이트 데이터 크기';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `site_webhook_subscription`
--

DROP TABLE IF EXISTS `site_webhook_subscription`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `site_webhook_subscription` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `site_id` bigint unsigned NOT NULL COMMENT 'site.id',
  `site_app_credential_id` int unsigned NOT NULL COMMENT 'site_app_credential.id',
  `event_group` char(20) NOT NULL COMMENT '이벤트 그룹',
  `receive_url` varchar(500) NOT NULL COMMENT '웹훅 수신 URL',
  `is_deleted` enum('Y','N') DEFAULT 'N' COMMENT '삭제여부',
  `updated_at` datetime DEFAULT NULL COMMENT '갱신일시',
  `created_at` datetime NOT NULL COMMENT '생성일시',
  PRIMARY KEY (`id`),
  KEY `idx_site_id` (`site_id`),
  KEY `idx_site_app_credential_id` (`site_app_credential_id`),
  KEY `idx_event_group` (`event_group`),
  KEY `idx_is_deleted` (`is_deleted`),
  KEY `idx_active_event` (`event_group`,`site_id`,`is_deleted`,`site_app_credential_id`)
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb3 COMMENT='이벤트 구독 요청';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `slack`
--

DROP TABLE IF EXISTS `slack`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `slack` (
  `site_id` bigint unsigned NOT NULL COMMENT '고객사 아이디 ',
  `users_id` varchar(50) NOT NULL DEFAULT '' COMMENT '사용자 아이디 ',
  `channel_id` varchar(20) NOT NULL COMMENT '채널 아이디',
  `channel_name` varchar(255) NOT NULL COMMENT '채널 이름',
  `updated` datetime DEFAULT NULL,
  `last_send_room_id` char(30) DEFAULT NULL COMMENT '수집된 마지막 상담원 ID',
  `last_send_room_microtime` datetime(6) DEFAULT NULL COMMENT '수집된 마지막 상담원 변경 시간',
  PRIMARY KEY (`site_id`,`users_id`),
  KEY `last_send_room_microtime` (`last_send_room_microtime`),
  KEY `updated` (`updated`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='슬랙 연동 정보';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `social_login`
--

DROP TABLE IF EXISTS `social_login`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `social_login` (
  `id` int NOT NULL AUTO_INCREMENT,
  `social_uuid` varchar(100) NOT NULL COMMENT '소셜 로그인 고유 id',
  `social_provider` varchar(20) NOT NULL COMMENT '소셜 로그인 구분 값',
  `users_id` int DEFAULT NULL COMMENT '해피톡 사용자 ID',
  `name` varchar(60) DEFAULT NULL,
  `email` varchar(1000) NOT NULL,
  `phone_number` varchar(1000) NOT NULL,
  `created` datetime NOT NULL COMMENT '최초 연동 일시',
  `deleted` datetime DEFAULT NULL COMMENT '연동 해지 일시',
  `status` char(1) NOT NULL DEFAULT 'Y' COMMENT '소셜 연동 상태 (Y / N)',
  PRIMARY KEY (`id`),
  UNIQUE KEY `social_login_uk` (`social_uuid`,`social_provider`),
  KEY `email` (`email`),
  KEY `users_id` (`users_id`)
) ENGINE=InnoDB AUTO_INCREMENT=3126 DEFAULT CHARSET=utf8mb3 COMMENT='소셜 로그인 연동 정보';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `split_customer`
--

DROP TABLE IF EXISTS `split_customer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `split_customer` (
  `site_id` bigint unsigned NOT NULL COMMENT '사이트번호',
  `users_id` int NOT NULL COMMENT '고객 아이디',
  `uuid` varchar(80) DEFAULT NULL COMMENT 'uuid',
  `binary_users_id` int DEFAULT NULL COMMENT '분리한 고객 아이디',
  `binary_uuid` varchar(80) DEFAULT NULL COMMENT '분리한 uuid',
  `chat_request_id` int DEFAULT NULL COMMENT '방생성 요청 id',
  `chat_list_id` char(30) NOT NULL DEFAULT '' COMMENT '대화방 id',
  `reg_date` datetime DEFAULT NULL COMMENT '상담 요청 일시',
  `out_api` tinyint DEFAULT NULL COMMENT '채널',
  `postback` varchar(1024) DEFAULT NULL COMMENT 'postback URL',
  PRIMARY KEY (`site_id`,`chat_list_id`),
  UNIQUE KEY `chat_list_id` (`chat_list_id`),
  UNIQUE KEY `chat_request_id_2` (`chat_request_id`),
  KEY `site_id` (`site_id`),
  KEY `users_id` (`users_id`),
  KEY `room_id` (`chat_list_id`),
  KEY `chat_request_id` (`chat_request_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='uuid 분리 작업을 위한 테이블';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `stat_template`
--

DROP TABLE IF EXISTS `stat_template`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `stat_template` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT '로그번호',
  `year` varchar(4) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '년',
  `month` varchar(2) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '월',
  `day` varchar(2) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '일',
  `template_id` int DEFAULT NULL COMMENT '템플릿 번호',
  `site_id` bigint unsigned NOT NULL COMMENT '사이트 번호',
  `type` varchar(1) COLLATE utf8mb4_bin NOT NULL COMMENT '1 개인, 2 공용(매니저등록)',
  `owner_id` int NOT NULL COMMENT '소유자번호',
  `order_num` int DEFAULT '1' COMMENT '노출 순서',
  `action` varchar(30) COLLATE utf8mb4_bin NOT NULL COMMENT '실행',
  `data` varchar(500) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '데이터',
  `reg_date` datetime DEFAULT NULL COMMENT '등록일',
  PRIMARY KEY (`id`),
  KEY `Index_site_id` (`site_id`),
  KEY `Index_type` (`type`),
  KEY `Index_owner_id` (`owner_id`),
  KEY `Index_order_num` (`order_num`),
  KEY `Index_template_id` (`template_id`)
) ENGINE=InnoDB AUTO_INCREMENT=234912 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin COMMENT='통계_템플릿';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `status_c`
--

DROP TABLE IF EXISTS `status_c`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `status_c` (
  `site_id` bigint unsigned NOT NULL DEFAULT '0' COMMENT '사이트번호',
  `counselor_id` int unsigned NOT NULL DEFAULT '0' COMMENT '상담원번호',
  `timer` int unsigned NOT NULL DEFAULT '0' COMMENT '응대타이머',
  `cus_a_ready` int unsigned NOT NULL DEFAULT '0' COMMENT '고객답변대기중',
  `cus_a_request` int unsigned NOT NULL DEFAULT '0' COMMENT '응대필요',
  `not_read` int unsigned NOT NULL DEFAULT '0' COMMENT '읽지않은 대화방',
  `not_receipt` int unsigned NOT NULL DEFAULT '0' COMMENT '미접수',
  `coo_a_read` int unsigned NOT NULL DEFAULT '0' COMMENT '협력업체 답변확인',
  `coo_a_request` int unsigned NOT NULL DEFAULT '0' COMMENT '협력업체 응답 대기',
  `finished` int unsigned NOT NULL DEFAULT '0' COMMENT '상담완료',
  `date` date NOT NULL,
  KEY `counselor_id` (`counselor_id`,`date`),
  KEY `site_id` (`site_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='상담원용 상태 테이블';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `status_m`
--

DROP TABLE IF EXISTS `status_m`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `status_m` (
  `site_id` bigint unsigned NOT NULL DEFAULT '0',
  `manager_id` int unsigned NOT NULL DEFAULT '0',
  `ing_chat` int unsigned NOT NULL DEFAULT '0' COMMENT '진행중',
  `not_read` int unsigned NOT NULL DEFAULT '0' COMMENT '읽지않은 대화방',
  `timer` int unsigned NOT NULL DEFAULT '0' COMMENT '응대알람(사용하지 않음. 현재처럼 쿼리로 처리)',
  `date` date DEFAULT NULL,
  KEY `site_id` (`site_id`,`date`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='매니저(탑매니저)용 상태 테이블';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `survey_data`
--

DROP TABLE IF EXISTS `survey_data`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `survey_result`
--

DROP TABLE IF EXISTS `survey_result`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `survey_result` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
  `sid` int NOT NULL COMMENT 'survey.surveys.sid',
  `aid` int NOT NULL COMMENT 'survey.survey_{sid}.id',
  `site_id` bigint NOT NULL COMMENT 'site_users_id.site_id',
  `user_id` int NOT NULL COMMENT 'site_users_id.t_users_id',
  `room_id` varchar(32) NOT NULL DEFAULT '' COMMENT 'chat_list.id',
  `uuid` varchar(80) NOT NULL DEFAULT '' COMMENT 'site_users_id.uuid',
  `site_uuid` varchar(255) NOT NULL DEFAULT '' COMMENT 'site_users_id.site_uid',
  `startdate` datetime NOT NULL COMMENT 'survey.survey_{sid}.startdate',
  `datestamp` datetime NOT NULL COMMENT 'survey.survey_{sid}.datestamp',
  `ipaddr` text COMMENT 'survey.survey_{sid}.ipaddr',
  `refurl` text COMMENT 'survey.survey_{sid}.refurl',
  `created` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '생성일자',
  PRIMARY KEY (`id`),
  KEY `survey_result_IDX` (`sid`,`aid`,`startdate`,`datestamp`),
  KEY `survey_result_IDX2` (`site_id`,`user_id`,`room_id`)
) ENGINE=InnoDB AUTO_INCREMENT=211469 DEFAULT CHARSET=utf8mb3 COMMENT='시나리오 결과';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `surveys`
--

DROP TABLE IF EXISTS `surveys`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `swear`
--

DROP TABLE IF EXISTS `swear`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `swear` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `non` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '욕',
  `use` char(1) NOT NULL DEFAULT 'Y' COMMENT '사용여부',
  `site_id` bigint unsigned DEFAULT '1' COMMENT '사이트번호',
  PRIMARY KEY (`id`),
  KEY `site_id` (`site_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6362636 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `system_notice`
--

DROP TABLE IF EXISTS `system_notice`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `system_notice` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT 'id',
  `user_id` int NOT NULL COMMENT '유저번호',
  `subject` varchar(100) NOT NULL COMMENT '제목',
  `contents` text NOT NULL COMMENT '내용',
  `ip` varchar(15) NOT NULL COMMENT '작성자 ip 주소',
  `is_send` enum('Y','N') NOT NULL DEFAULT 'N' COMMENT '메일전송 여부',
  `is_delete` enum('Y','N') NOT NULL DEFAULT 'N' COMMENT '삭제 여부',
  `reg_date` datetime NOT NULL COMMENT '등록일',
  `modify_date` datetime NOT NULL COMMENT '수정일',
  `send_date` datetime NOT NULL COMMENT '메일전송일',
  `delete_date` datetime NOT NULL COMMENT '삭제일',
  `display_type` tinyint(1) DEFAULT '0' COMMENT '(0 : 모든 파트너사, 1 : 선택된 파트너사 board_display 참조)',
  `hit` int DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=452 DEFAULT CHARSET=utf8mb3 COMMENT='시스템 공지사항';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `system_notice_display`
--

DROP TABLE IF EXISTS `system_notice_display`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `system_notice_display` (
  `system_notice_id` int NOT NULL DEFAULT '0' COMMENT '게시글 아이디',
  `partner_id` int NOT NULL DEFAULT '0' COMMENT '파트너 아이디',
  `is_display` char(1) DEFAULT 'T' COMMENT '노출 유무 (T, F)',
  `reg_datetime` datetime DEFAULT '0000-00-00 00:00:00',
  PRIMARY KEY (`system_notice_id`,`partner_id`),
  UNIQUE KEY `system_notice_display_UNIQUE` (`system_notice_id`,`partner_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='게시판 파트너사 별 노출 유무';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `system_notice_target`
--

DROP TABLE IF EXISTS `system_notice_target`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `system_notice_target` (
  `notice_id` int NOT NULL COMMENT '공지사항 혹은 팝업 아이디',
  `target` text NOT NULL COMMENT '노출 대상(json array)',
  `notice_type` tinyint(1) DEFAULT '2' COMMENT '1: 공지사항, 2: 안내팝업',
  UNIQUE KEY `system_notice_target_system_notice_id_unique` (`notice_id`,`notice_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='시스템 공지사항,팝업 노출 대상';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `system_popup_notice`
--

DROP TABLE IF EXISTS `system_popup_notice`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `system_popup_notice` (
  `id` int unsigned NOT NULL AUTO_INCREMENT COMMENT 'id',
  `user_id` int unsigned NOT NULL COMMENT '작성자ID',
  `user_name` varchar(60) NOT NULL DEFAULT '' COMMENT '닉네임',
  `subject` varchar(100) NOT NULL COMMENT '제목',
  `contents` text NOT NULL COMMENT '내용',
  `display_type` tinyint unsigned DEFAULT '0' COMMENT '(0 : 모든 파트너사, 1 : 선택된 파트너사)',
  `popup_display` tinyint unsigned DEFAULT '0' COMMENT '(0 : 비노출, 1 : 노출)',
  `popup_close_box` tinyint unsigned DEFAULT '0' COMMENT '다시보지않기 체크박스 유무  0 : 사용않함  1 : 사용',
  `display_order` tinyint unsigned DEFAULT '1' COMMENT '(노출순서 1,2,3 최대 3개까지)',
  `button_name1` varchar(60) NOT NULL DEFAULT '' COMMENT '버튼명1',
  `button_name2` varchar(60) NOT NULL DEFAULT '' COMMENT '버튼명2',
  `button_url1` text NOT NULL COMMENT '버튼1 url',
  `button_url2` text NOT NULL COMMENT '버튼2 url',
  `is_delete` enum('Y','N') NOT NULL DEFAULT 'N' COMMENT '삭제 여부',
  `start_date` datetime NOT NULL COMMENT '등록일',
  `end_date` datetime NOT NULL COMMENT '등록일',
  `reg_date` datetime NOT NULL COMMENT '등록일',
  `reg_update` datetime NOT NULL COMMENT '수정일',
  PRIMARY KEY (`id`),
  KEY `idx_reg_update` (`reg_update`),
  KEY `idx_is_delete` (`is_delete`),
  KEY `idx_display_type` (`display_type`)
) ENGINE=InnoDB AUTO_INCREMENT=98 DEFAULT CHARSET=utf8mb3 COMMENT='popup 공지사항';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `system_popup_notice_display`
--

DROP TABLE IF EXISTS `system_popup_notice_display`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `system_popup_notice_display` (
  `system_popup_notice_id` int unsigned NOT NULL DEFAULT '0' COMMENT '게시글 아이디',
  `partner_id` int unsigned NOT NULL DEFAULT '0' COMMENT '파트너 아이디',
  `is_display` char(1) DEFAULT 'T' COMMENT '노출 유무 (T, F)',
  `reg_datetime` datetime DEFAULT '0000-00-00 00:00:00',
  PRIMARY KEY (`system_popup_notice_id`,`partner_id`),
  UNIQUE KEY `system_popup_notice_display_UNIQUE` (`system_popup_notice_id`,`partner_id`),
  KEY `idx_is_display` (`is_display`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='팝업 게시판 파트너사 별 노출 유무';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `tag`
--

DROP TABLE IF EXISTS `tag`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tag` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `tag` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT 'tag',
  `use` char(1) NOT NULL DEFAULT 'Y' COMMENT '사용여부',
  `site_id` bigint unsigned NOT NULL DEFAULT '1' COMMENT '사이트번호',
  `favorite` char(1) NOT NULL DEFAULT '0' COMMENT '자주사용하는 태그여부',
  PRIMARY KEY (`id`),
  KEY `index_site_id` (`site_id`),
  KEY `index_site_id_tag` (`site_id`,`tag`),
  KEY `site_id_favorite_use` (`site_id`,`favorite`,`use`)
) ENGINE=InnoDB AUTO_INCREMENT=3569259 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `tag_regist`
--

DROP TABLE IF EXISTS `tag_regist`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tag_regist` (
  `tag_target` varchar(80) NOT NULL,
  `tag_type` char(1) NOT NULL DEFAULT '0' COMMENT 'C: 고객 , R: 채팅방',
  `tag_ids` text,
  `tag_nms` text CHARACTER SET utf8mb4 COLLATE utf8mb4_bin COMMENT '태그명칭',
  `reg_person` bigint NOT NULL,
  `reg_date` datetime NOT NULL,
  `upd_person` bigint NOT NULL,
  `upd_date` datetime NOT NULL,
  PRIMARY KEY (`tag_target`,`tag_type`),
  KEY `site_id` (`reg_person`,`tag_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='고객,상담방 태그 등록';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `temp_plan`
--

DROP TABLE IF EXISTS `temp_plan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `temp_plan` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `site_id` bigint unsigned NOT NULL DEFAULT '0' COMMENT '사이트 번호',
  `manager_id` int unsigned NOT NULL DEFAULT '0' COMMENT '관리자번호',
  `service_type` char(1) NOT NULL DEFAULT '' COMMENT '서비스',
  `pay_method` char(1) NOT NULL DEFAULT '' COMMENT '결제방법',
  `account_count` int NOT NULL COMMENT '허용계정수',
  `account_type` char(1) NOT NULL DEFAULT '' COMMENT '계정액션타입 R예약필요 N일반 A계정추가',
  `reg_date` datetime NOT NULL COMMENT '등록일',
  `return_pay` int NOT NULL COMMENT '결제금액',
  PRIMARY KEY (`id`),
  KEY `site_id` (`site_id`)
) ENGINE=InnoDB AUTO_INCREMENT=68 DEFAULT CHARSET=utf8mb3 COMMENT='결제 임시테이블';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `template`
--

DROP TABLE IF EXISTS `template`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `template` (
  `id` int NOT NULL AUTO_INCREMENT,
  `site_id` bigint unsigned NOT NULL COMMENT '사이트번호',
  `manager_id` int NOT NULL COMMENT '사이트관리자번호',
  `owner_id` int NOT NULL COMMENT '소유자번호',
  `category_id` int NOT NULL COMMENT '카테고리 번호',
  `subject` varchar(100) COLLATE utf8mb4_bin NOT NULL COMMENT '제목',
  `question` mediumtext COLLATE utf8mb4_bin NOT NULL COMMENT '질문',
  `answer` mediumtext COLLATE utf8mb4_bin NOT NULL COMMENT '답변',
  `type` varchar(1) COLLATE utf8mb4_bin NOT NULL DEFAULT '1' COMMENT '1 개인, 2 공용(매니저등록)',
  `faq` varchar(1) COLLATE utf8mb4_bin NOT NULL DEFAULT '0' COMMENT '발행여부',
  `status_check` varchar(1) COLLATE utf8mb4_bin NOT NULL DEFAULT '0' COMMENT '공유 및 faq 상태표시 1 공유만, 2 faq만 3 둘다 체크',
  `template_type` varchar(1) COLLATE utf8mb4_bin NOT NULL DEFAULT 'T' COMMENT '템플릿 타입 T: Text N: Normal',
  `image_url` varchar(255) COLLATE utf8mb4_bin DEFAULT '' COMMENT '업로드 이미지',
  `link_name` varchar(255) COLLATE utf8mb4_bin DEFAULT '' COMMENT '링크 이름',
  `link_url` varchar(255) COLLATE utf8mb4_bin DEFAULT '' COMMENT '링크 주소',
  `order_num` int DEFAULT '1',
  `reg_date` datetime DEFAULT NULL COMMENT '등록일',
  PRIMARY KEY (`id`),
  KEY `Index_site_id` (`site_id`),
  KEY `Index_type` (`type`),
  KEY `Index_owner_id` (`owner_id`),
  KEY `Index_order_num` (`order_num`),
  KEY `Index_manager_id` (`manager_id`),
  KEY `Index_category_id` (`category_id`)
) ENGINE=InnoDB AUTO_INCREMENT=356727 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8 COMMENT='템플릿';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `template_check_list`
--

DROP TABLE IF EXISTS `template_check_list`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `template_check_list` (
  `id` int NOT NULL AUTO_INCREMENT,
  `site_id` bigint unsigned NOT NULL COMMENT '사이트번호',
  `manager_id` int NOT NULL COMMENT '사이트관리자번호',
  `owner_id` int NOT NULL COMMENT '소유자번호',
  `category_id` int NOT NULL COMMENT '카테고리 번호',
  `org_template_id` int NOT NULL DEFAULT '0' COMMENT '신청 템플릿 id',
  `share_template_id` int NOT NULL DEFAULT '0' COMMENT '공유 템플릿 id',
  `status` char(1) COLLATE utf8mb4_bin NOT NULL DEFAULT '0' COMMENT '상태 0접수, 1완료, 2삭제',
  `subject` varchar(100) COLLATE utf8mb4_bin NOT NULL COMMENT '제목',
  `question` text COLLATE utf8mb4_bin NOT NULL COMMENT '질문',
  `answer` text COLLATE utf8mb4_bin NOT NULL COMMENT '답변',
  `share` varchar(1) COLLATE utf8mb4_bin NOT NULL DEFAULT '0',
  `faq` varchar(1) COLLATE utf8mb4_bin NOT NULL DEFAULT '0',
  `template_type` varchar(1) COLLATE utf8mb4_bin NOT NULL DEFAULT 'T' COMMENT '템플릿 타입 T: Text N: Normal',
  `image_url` varchar(255) COLLATE utf8mb4_bin DEFAULT '' COMMENT '업로드 이미지',
  `link_name` varchar(255) COLLATE utf8mb4_bin DEFAULT '' COMMENT '링크 이름',
  `link_url` varchar(255) COLLATE utf8mb4_bin DEFAULT '' COMMENT '링크 주소',
  `reg_date` datetime NOT NULL COMMENT '등록일',
  `mod_date` datetime NOT NULL COMMENT '처리일',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6651 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin COMMENT='등록 대기 템플릿';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `template_check_list_group`
--

DROP TABLE IF EXISTS `template_check_list_group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `template_check_list_group` (
  `id` int NOT NULL AUTO_INCREMENT,
  `template_id` int NOT NULL COMMENT '템플릿번호',
  `group_id` int NOT NULL COMMENT 'group id',
  PRIMARY KEY (`id`),
  KEY `template_id` (`template_id`)
) ENGINE=InnoDB AUTO_INCREMENT=25045 DEFAULT CHARSET=utf8mb3 COMMENT='템플릿 그룹';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `template_check_list_keyword`
--

DROP TABLE IF EXISTS `template_check_list_keyword`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `template_check_list_keyword` (
  `id` int NOT NULL AUTO_INCREMENT,
  `template_id` int NOT NULL COMMENT '템플릿번호',
  `keyword` varchar(10) NOT NULL DEFAULT '' COMMENT '키워드',
  `reg_date` datetime DEFAULT NULL COMMENT '등록일',
  PRIMARY KEY (`id`),
  KEY `template_id` (`template_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6976 DEFAULT CHARSET=utf8mb3 COMMENT='템플릿';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `template_favorites`
--

DROP TABLE IF EXISTS `template_favorites`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `template_favorites` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `site_id` bigint NOT NULL COMMENT 'site id',
  `counselor_id` int NOT NULL COMMENT '상담원 id',
  `template_id` int NOT NULL COMMENT '템플릿 id',
  `order_num` int NOT NULL COMMENT '순서',
  `reg_date` datetime NOT NULL COMMENT '등록일',
  PRIMARY KEY (`id`),
  UNIQUE KEY `UNI_TEP_COUNSELOR_ID` (`counselor_id`,`template_id`),
  KEY `IDX_COUNSELOR_ID` (`counselor_id`),
  KEY `idx_counselor_id_order` (`counselor_id`,`order_num`)
) ENGINE=InnoDB AUTO_INCREMENT=133016 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `template_group`
--

DROP TABLE IF EXISTS `template_group`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `template_group` (
  `id` int NOT NULL AUTO_INCREMENT,
  `template_id` int NOT NULL COMMENT '템플릿번호',
  `group_id` int NOT NULL COMMENT 'group id',
  PRIMARY KEY (`id`),
  KEY `template_id` (`template_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2885843 DEFAULT CHARSET=utf8mb3 COMMENT='템플릿 그룹';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `template_keyword`
--

DROP TABLE IF EXISTS `template_keyword`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `template_keyword` (
  `id` int NOT NULL AUTO_INCREMENT,
  `template_id` int NOT NULL COMMENT '템플릿번호',
  `keyword` varchar(100) COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '키워드',
  `reg_date` datetime DEFAULT NULL COMMENT '등록일',
  PRIMARY KEY (`id`),
  KEY `template_id` (`template_id`)
) ENGINE=InnoDB AUTO_INCREMENT=676271 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin COMMENT='템플릿';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `template_links`
--

DROP TABLE IF EXISTS `template_links`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `template_links` (
  `tpl_link_id` int unsigned NOT NULL AUTO_INCREMENT,
  `tpl_id` int DEFAULT '0' COMMENT 'template id',
  `tpl_btn_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '버튼 명',
  `tpl_btn_url` varchar(500) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '' COMMENT '버튼 url',
  `tpl_btn_code` char(10) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT '버튼 hidden',
  `tpl_url_blank` enum('Y','N') COLLATE utf8mb4_unicode_ci DEFAULT 'Y' COMMENT '새창 유무',
  PRIMARY KEY (`tpl_link_id`),
  KEY `tpl_id` (`tpl_id`)
) ENGINE=InnoDB AUTO_INCREMENT=39664 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `template_log`
--

DROP TABLE IF EXISTS `template_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `template_log` (
  `id` int NOT NULL AUTO_INCREMENT,
  `site_id` bigint unsigned NOT NULL COMMENT '사이트번호',
  `customer_id` int NOT NULL COMMENT '고객번호',
  `counselor_id` int NOT NULL COMMENT '상담원번호',
  `template_id` int NOT NULL COMMENT '템플릿번호',
  `question` text NOT NULL COMMENT '질문',
  `answer` text NOT NULL COMMENT '답변',
  `reg_date` datetime DEFAULT NULL COMMENT '등록일',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=30465963 DEFAULT CHARSET=utf8mb3 ROW_FORMAT=COMPRESSED KEY_BLOCK_SIZE=8 COMMENT='템플릿 로그';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `template_shortcut`
--

DROP TABLE IF EXISTS `template_shortcut`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `template_shortcut` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT 'PK',
  `template_id` int NOT NULL COMMENT 'template.id (FK)',
  `counselor_id` int NOT NULL COMMENT '단축키를 등록한 상담사 ID ',
  `shortcut` varchar(50) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '단축키',
  `reg_date` datetime NOT NULL COMMENT '생성일자',
  `edit_date` datetime DEFAULT NULL COMMENT '수정일자',
  PRIMARY KEY (`id`),
  KEY `Index_template_id` (`template_id`),
  KEY `Index_counselor_id` (`counselor_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2759 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin COMMENT='템플릿 단축키';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ticket`
--

DROP TABLE IF EXISTS `ticket`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ticket` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `site_id` bigint unsigned NOT NULL COMMENT '사이트 ID',
  `ticket_no` varchar(20) COLLATE utf8mb4_bin NOT NULL COMMENT '티켓 고유 번호',
  `ticket_category_id` int NOT NULL COMMENT '티켓 분류 ID',
  `customer_id` bigint NOT NULL COMMENT '엔드유저 ID',
  `room_id` char(30) COLLATE utf8mb4_bin NOT NULL COMMENT 'chat_list.id',
  `title` varchar(255) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '티켓 제목',
  `memo` varchar(5000) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '내용',
  `priority` tinyint DEFAULT NULL COMMENT '우선 순위 (0: 낮음, 1: 보통, 2: 높음, 3: 긴급)',
  `status` tinyint DEFAULT NULL COMMENT '티켓 상태 (0: 미정, 1: 성공, 2: 실패)',
  `is_completed` tinyint(1) DEFAULT '0' COMMENT '완료 여부 (0: 진행 중, 1: 종료)',
  `sort_order` varchar(255) COLLATE utf8mb4_bin NOT NULL COMMENT '티켓 정렬 순서',
  `search_keyword` text COLLATE utf8mb4_bin COMMENT '통합 검색용 필드(티켓고유번호, 제목, 메모)',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '생성 일시',
  `updated_at` datetime DEFAULT NULL COMMENT '수정 일시',
  `deleted_at` datetime DEFAULT NULL COMMENT '삭제 일시',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_created_at` (`created_at`) USING BTREE,
  KEY `idx_site_id_ticket_no_id` (`site_id`,`ticket_no`,`id`) USING BTREE,
  KEY `idx_site_id_room_id` (`site_id`,`room_id`) USING BTREE,
  KEY `idx_ticket_filter` (`site_id`,`ticket_category_id`,`is_completed`,`sort_order` DESC,`id` DESC) USING BTREE,
  FULLTEXT KEY `idx_ticket_no_fulltext` (`search_keyword`) /*!50100 WITH PARSER `ngram` */ 
) ENGINE=InnoDB AUTO_INCREMENT=2362 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin COMMENT='티켓';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ticket_category`
--

DROP TABLE IF EXISTS `ticket_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ticket_category` (
  `id` int NOT NULL AUTO_INCREMENT,
  `site_id` bigint unsigned NOT NULL COMMENT '사이트 ID',
  `name` varchar(100) COLLATE utf8mb4_bin NOT NULL COMMENT '티켓 분류명',
  `color` varchar(25) COLLATE utf8mb4_bin NOT NULL COMMENT '티켓 분류 색상',
  `sort_order` tinyint NOT NULL COMMENT '티켓 분류 순서',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '생성 일시',
  `updated_at` datetime DEFAULT NULL COMMENT '수정 일시',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_site_id` (`site_id`) USING BTREE,
  KEY `idx_order` (`sort_order`) USING BTREE,
  KEY `idx_created_at` (`created_at`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=993 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin COMMENT='티켓 분류';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ticket_category_history`
--

DROP TABLE IF EXISTS `ticket_category_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ticket_category_history` (
  `id` int NOT NULL AUTO_INCREMENT,
  `ticket_category_id` int NOT NULL COMMENT '티켓 분류 ID',
  `site_id` bigint unsigned NOT NULL COMMENT '사이트 ID',
  `action` enum('INSERT','UPDATE','DELETE') COLLATE utf8mb4_general_ci NOT NULL COMMENT '이력 유형',
  `type` varchar(20) CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci NOT NULL COMMENT '변경 타입',
  `message` text COLLATE utf8mb4_general_ci COMMENT '변경 메시지 (변경 사유 등)',
  `system` tinyint(1) NOT NULL DEFAULT '1' COMMENT '시스템(0: 자동, 1: 수동)',
  `reg_user_name` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '변경한 사용자 이름',
  `new_name` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '변경 후 분류명',
  `old_name` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '변경 전 분류명',
  `new_color` varchar(25) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '변경 후 색상',
  `old_color` varchar(25) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '변경 전 색상',
  `new_sort_order` tinyint DEFAULT NULL COMMENT '변경 후 정렬 순서',
  `old_sort_order` tinyint DEFAULT NULL COMMENT '변경 전 정렬 순서',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '기록 시각',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_ticket_category_id` (`ticket_category_id`) USING BTREE,
  KEY `idx_site_id` (`site_id`) USING BTREE,
  KEY `idx_created_at` (`created_at`) USING BTREE,
  KEY `idx_type` (`type`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=437 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='티켓 분류 변경 이력';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ticket_checklist`
--

DROP TABLE IF EXISTS `ticket_checklist`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ticket_checklist` (
  `id` int NOT NULL AUTO_INCREMENT,
  `ticket_id` bigint NOT NULL COMMENT '티켓 ID',
  `content` varchar(255) COLLATE utf8mb4_bin DEFAULT NULL COMMENT '내용',
  `is_solve` tinyint(1) DEFAULT NULL COMMENT '완료 여부(0: 미완료, 1: 완료)',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '생성 일시',
  `updated_at` datetime DEFAULT NULL COMMENT '수정 일시',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_ticket_id` (`ticket_id`) USING BTREE,
  KEY `idx_is_solve` (`is_solve`) USING BTREE,
  KEY `idx_created_at` (`created_at`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=788 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_bin COMMENT='티켓 체크리스트';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ticket_counselor_relation`
--

DROP TABLE IF EXISTS `ticket_counselor_relation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ticket_counselor_relation` (
  `id` int NOT NULL AUTO_INCREMENT,
  `ticket_id` bigint NOT NULL COMMENT '티켓 ID',
  `site_id` bigint unsigned NOT NULL COMMENT '사이트 ID',
  `relation_type` tinyint NOT NULL COMMENT '담당자 역할 (0: 주 담당자, 1: 연관 담당자)',
  `counselor_id` int NOT NULL COMMENT '상담사 ID',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '생성 일시',
  `updated_at` datetime DEFAULT NULL COMMENT '수정 일시',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_ticket_id` (`ticket_id`) USING BTREE,
  KEY `idx_site_id` (`site_id`) USING BTREE,
  KEY `idx_created_at` (`created_at`) USING BTREE,
  KEY `idx_site_counselor_id` (`site_id`,`counselor_id`) USING BTREE,
  KEY `idx_counselor_id_relation_type_ticket_id` (`counselor_id`,`relation_type`,`ticket_id`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=2473 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='티켓 담당자';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ticket_file`
--

DROP TABLE IF EXISTS `ticket_file`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ticket_file` (
  `id` int NOT NULL AUTO_INCREMENT,
  `ticket_id` bigint NOT NULL COMMENT '티켓 ID',
  `file_name` varchar(255) COLLATE utf8mb4_general_ci NOT NULL COMMENT '파일명',
  `origin_file_name` varchar(255) COLLATE utf8mb4_general_ci NOT NULL COMMENT '원본 파일명',
  `file_size` bigint unsigned NOT NULL COMMENT '파일 크기(바이트 단위)',
  `file_extension` varchar(8) COLLATE utf8mb4_general_ci NOT NULL COMMENT '파일 확장자',
  `media_type` varchar(85) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '파일 mimetype',
  `download_count` int NOT NULL DEFAULT '0' COMMENT '다운로드 횟수',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '생성 일시',
  `updated_at` datetime DEFAULT NULL COMMENT '수정 일시(마지막 다운로드)',
  `deleted_at` datetime DEFAULT NULL COMMENT '삭제 일시',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_ticket_id` (`ticket_id`) USING BTREE,
  KEY `idx_created_at` (`created_at`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='티켓 파일';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ticket_history`
--

DROP TABLE IF EXISTS `ticket_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ticket_history` (
  `id` int NOT NULL AUTO_INCREMENT,
  `ticket_id` bigint NOT NULL COMMENT '티켓 ID',
  `site_id` bigint unsigned NOT NULL COMMENT '사이트 ID',
  `action` enum('INSERT','UPDATE','DELETE') COLLATE utf8mb4_general_ci NOT NULL COMMENT '동작 유형 (INSERT: 추가, UPDATE: 수정, DELETE: 삭제)',
  `type` varchar(20) COLLATE utf8mb4_general_ci NOT NULL COMMENT '변경 타입',
  `message` text COLLATE utf8mb4_general_ci COMMENT '메시지',
  `system` tinyint(1) NOT NULL DEFAULT '1' COMMENT '시스템(0: 자동, 1: 수동)',
  `reg_user_name` varchar(100) COLLATE utf8mb4_general_ci DEFAULT NULL COMMENT '등록한 사용자 이름',
  `new_counselor_id` int DEFAULT NULL COMMENT '상담사 변경 시 새 상담사 ID',
  `old_counselor_id` int DEFAULT NULL COMMENT '상담사 변경 시 이전 상담사 ID',
  `counselor_relation_type` tinyint DEFAULT NULL COMMENT '상담사 변경 시 담당자 역할 (0: 주 담당자, 1: 연관 담당자)',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '등록 일시',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_created_at` (`created_at`) USING BTREE,
  KEY `idx_ticket_id_id` (`ticket_id`,`id`) USING BTREE,
  KEY `idx_ticket_id_type_relation_type_created_at` (`ticket_id`,`type`,`counselor_relation_type`,`created_at`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=21091 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='티켓 히스토리';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ticket_statistics`
--

DROP TABLE IF EXISTS `ticket_statistics`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ticket_statistics` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT COMMENT 'PK',
  `site_id` bigint unsigned NOT NULL COMMENT '사이트 ID',
  `statistics_date` date NOT NULL COMMENT '통계 기준 날짜 yyyy-mm-dd',
  `statistics_type` varchar(50) COLLATE utf8mb4_general_ci NOT NULL COMMENT '통계 이벤트',
  `statistics_count` int NOT NULL DEFAULT '0' COMMENT '이벤트 횟수',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '생성 일시',
  `updated_at` datetime DEFAULT NULL COMMENT '수정 일시',
  PRIMARY KEY (`id`) USING BTREE,
  UNIQUE KEY `uq_site_date_type` (`site_id`,`statistics_date`,`statistics_type`) USING BTREE,
  KEY `idx_site_id` (`site_id`) USING BTREE,
  KEY `idx_created_at` (`created_at`) USING BTREE,
  KEY `date` (`statistics_date`) USING BTREE,
  KEY `type` (`statistics_type`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=13484 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='티켓 통계';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `ticket_step`
--

DROP TABLE IF EXISTS `ticket_step`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ticket_step` (
  `id` bigint NOT NULL AUTO_INCREMENT COMMENT '티켓 단계 ID',
  `ticket_id` bigint NOT NULL COMMENT '티켓 ID',
  `ticket_category_id` int NOT NULL COMMENT '티켓 분류 ID',
  `status` tinyint DEFAULT '0' COMMENT '단계 상태값 (0: 대기, 1: 진행 중, 2: 완료)',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '생성 일시',
  `progress_at` datetime DEFAULT NULL COMMENT '스텝 진행(status: 1) 상태 시작 시간',
  `completed_at` datetime DEFAULT NULL COMMENT '완료 일시',
  `duration_seconds` int unsigned DEFAULT '0' COMMENT '해당 분류에서 머문 시간 (초 단위)',
  PRIMARY KEY (`id`) USING BTREE,
  KEY `idx_ticket_id` (`ticket_id`) USING BTREE,
  KEY `idx_ticket_category_id` (`ticket_category_id`) USING BTREE,
  KEY `idx_status` (`status`) USING BTREE,
  KEY `idx_created_at` (`created_at`) USING BTREE
) ENGINE=InnoDB AUTO_INCREMENT=4816 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci COMMENT='티켓 단계';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `tk_foreign_auth_key`
--

DROP TABLE IF EXISTS `tk_foreign_auth_key`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tk_foreign_auth_key` (
  `site_id` bigint NOT NULL,
  `login_id` varchar(45) NOT NULL COMMENT '로그인 아이디',
  `service_code` varchar(45) NOT NULL COMMENT '서비스 코드 : sejong',
  `access_token` varchar(100) DEFAULT NULL COMMENT '인증토큰',
  `refresh_token` varchar(100) DEFAULT NULL COMMENT '리플레쉬 토큰 : 현재 사용안됨',
  `expires_at` datetime DEFAULT NULL COMMENT '만료시간',
  `refresh_expires_at` datetime DEFAULT NULL COMMENT '리플레시 토큰 만료시간 : 현재 사용안됨',
  `scope` text COMMENT '권한 : LOGIN 로그인, ALL 전체',
  `reg_datetime` datetime NOT NULL COMMENT '등록일시',
  `upd_datetime` datetime NOT NULL COMMENT '수정일시',
  `force_ip_address` text COMMENT '사용 아이피 주소',
  PRIMARY KEY (`site_id`,`login_id`,`service_code`),
  KEY `idx_access_token` (`access_token`,`service_code`,`expires_at`),
  KEY `idx_refresh_token` (`refresh_token`,`service_code`,`refresh_expires_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='서비스 연동정보';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `tk_foreign_counselor_auth_key`
--

DROP TABLE IF EXISTS `tk_foreign_counselor_auth_key`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tk_foreign_counselor_auth_key` (
  `user_id` int NOT NULL COMMENT '로그인 유저 코드',
  `site_id` bigint NOT NULL COMMENT '사이트 아이디',
  `login_id` varchar(45) NOT NULL COMMENT '로그인 아이디',
  `service_code` varchar(45) NOT NULL COMMENT '서비스 코드 : sejong',
  `access_token` varchar(100) DEFAULT NULL COMMENT '인증토큰',
  `refresh_token` varchar(100) DEFAULT NULL COMMENT '리플레쉬 토큰 : 현재 사용안됨',
  `expires_at` datetime DEFAULT NULL COMMENT '만료시간',
  `refresh_expires_at` datetime DEFAULT NULL COMMENT '리플레시 토큰 만료시간 : 현재 사용안됨',
  `scope` text COMMENT '권한 : LOGIN 로그인, ALL 전체',
  `reg_datetime` datetime NOT NULL COMMENT '등록일시',
  `upd_datetime` datetime NOT NULL COMMENT '수정일시',
  `force_ip_address` text COMMENT '사용 아이피 주소',
  PRIMARY KEY (`user_id`,`login_id`),
  KEY `idx_access_token` (`access_token`,`service_code`,`expires_at`),
  KEY `idx_refresh_token` (`refresh_token`,`service_code`,`refresh_expires_at`),
  KEY `idx_site_id` (`site_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='서비스 연동 매니저, 상담원정보';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `tk_foreign_service`
--

DROP TABLE IF EXISTS `tk_foreign_service`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tk_foreign_service` (
  `site_id` bigint NOT NULL,
  `foreign_site_id` varchar(50) NOT NULL COMMENT '연동 site_id',
  `foreign_user_id` varchar(100) DEFAULT NULL COMMENT '연동 로그인ID',
  `foreign_site_name` varchar(100) DEFAULT NULL COMMENT '연동 고객사명',
  `service_code` varchar(50) NOT NULL DEFAULT 'happytalk' COMMENT 'code 명 = 연동 회사명',
  `is_connect` tinyint NOT NULL DEFAULT '-1' COMMENT '연동미신청: -1 , 연동신청 : 0 , 연동완료 1',
  `access_token` text COMMENT '인증토큰',
  `refresh_token` text,
  `expires_at` datetime DEFAULT NULL,
  `reg_datetime` datetime NOT NULL COMMENT '등록일시',
  `upd_datetime` datetime NOT NULL COMMENT '수정일시',
  PRIMARY KEY (`site_id`,`foreign_site_id`),
  KEY `service_code` (`service_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='서비스 연동정보';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `total_delete_chat_data`
--

DROP TABLE IF EXISTS `total_delete_chat_data`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `total_delete_chat_data` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `job_type` varchar(20) DEFAULT '' COMMENT '작업 type (auto : 일별 cronjob 자동, manual: 기간별 작업 수동, dormant_auto : 휴면계정 데이터 삭제 자동, dormant_manual : 휴면계정 데이터 삭제 수동)',
  `total_logs` text COMMENT 'total delete site data json',
  `total_work_time` int DEFAULT '0' COMMENT 'total  작업 수행 시간(단위:초)',
  `delete_start_date` datetime DEFAULT NULL COMMENT '삭제 시작 일',
  `delete_end_date` datetime DEFAULT NULL COMMENT '삭제 종료 일',
  `reg_date` datetime DEFAULT NULL COMMENT '데이터 생성 일시',
  PRIMARY KEY (`id`),
  KEY `index_job_type` (`job_type`),
  KEY `index_reg_date` (`reg_date`),
  KEY `index_job_reg_date` (`job_type`,`reg_date`),
  KEY `index_job_delete_date` (`job_type`,`delete_start_date`,`delete_end_date`),
  KEY `index_delete_date` (`delete_start_date`,`delete_end_date`)
) ENGINE=InnoDB AUTO_INCREMENT=1318 DEFAULT CHARSET=utf8mb3 COMMENT='total chat 데이터 삭제 카운트';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `tracking_js_log`
--

DROP TABLE IF EXISTS `tracking_js_log`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `tracking_js_log` (
  `site_id` bigint NOT NULL COMMENT 'site.id',
  `count` int NOT NULL COMMENT 'tracking.js 요청 횟수',
  `created` datetime NOT NULL,
  `updated` datetime NOT NULL COMMENT '마지막 수정 일시',
  UNIQUE KEY `site_id` (`site_id`) USING BTREE,
  KEY `updated` (`updated`) USING BTREE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='사이트별 tracking.js 호출수 기록 (사용유무 판별)';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `user_apphash`
--

DROP TABLE IF EXISTS `user_apphash`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_apphash` (
  `key` varchar(100) COLLATE utf8mb3_bin NOT NULL DEFAULT '' COMMENT 'app hash',
  `user_id` int unsigned NOT NULL DEFAULT '0' COMMENT 'users 테이블 id',
  `site_id` bigint unsigned NOT NULL COMMENT 'site_id',
  `use_push` varchar(1) COLLATE utf8mb3_bin DEFAULT 'Y' COMMENT '푸시사용여부 Y:사용, N:미사용',
  `device_type` varchar(1) COLLATE utf8mb3_bin DEFAULT NULL COMMENT '디바이스타입 A:안드로이디, I:아이폰',
  `token` varchar(512) COLLATE utf8mb3_bin NOT NULL DEFAULT '' COMMENT '푸시토큰',
  `login_status` varchar(1) COLLATE utf8mb3_bin DEFAULT 'Y' COMMENT '로그인 여부 Y/N',
  `login_reg_datetime` datetime DEFAULT CURRENT_TIMESTAMP COMMENT '마지막 로그인 시간',
  `logout_reg_datetime` datetime DEFAULT NULL COMMENT '마지막 로그아웃 시간',
  PRIMARY KEY (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='user app hash';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `user_autologin`
--

DROP TABLE IF EXISTS `user_autologin`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_autologin` (
  `key_id` char(32) COLLATE utf8mb3_bin NOT NULL DEFAULT '' COMMENT '고유키',
  `user_id` int NOT NULL DEFAULT '0' COMMENT 'users 테이블 id',
  `user_agent` varchar(150) COLLATE utf8mb3_bin NOT NULL DEFAULT '' COMMENT '접속브라우저정보',
  `last_ip` varchar(40) COLLATE utf8mb3_bin NOT NULL DEFAULT '' COMMENT '마지막 접속 ip',
  `last_login` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '마지막 로그인',
  PRIMARY KEY (`key_id`,`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_bin COMMENT='자동로그인';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int NOT NULL AUTO_INCREMENT COMMENT 'id',
  `nickname` varchar(60) CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL DEFAULT '' COMMENT '닉네임',
  `username` varchar(100) NOT NULL DEFAULT '' COMMENT '아이디',
  `password` varchar(255) NOT NULL COMMENT '비밀번호',
  `password_update` datetime DEFAULT NULL COMMENT '비밀번호 변경일',
  `email` varchar(1000) NOT NULL DEFAULT '' COMMENT '이메일',
  `device_key` varchar(100) NOT NULL COMMENT '고객사 고객 식별용 기기의 device_key ',
  `code` varchar(10) NOT NULL COMMENT '고객사 식별 코드(통합코드 id)',
  `phone` varchar(1000) DEFAULT NULL COMMENT '전화번호',
  `auth_code` varchar(15) NOT NULL DEFAULT '3' COMMENT '회원레벨 1: 앱유저, 3: 상담원, 5:매니저, 7:사이트관리자, 9:슈퍼운영자',
  `level` varchar(20) NOT NULL DEFAULT 'P' COMMENT 'auth_code가 3(상담원)인 경우 P상담원, R로봇',
  `activated` tinyint(1) NOT NULL DEFAULT '1' COMMENT 'activated',
  `banned` tinyint(1) NOT NULL DEFAULT '0' COMMENT 'banned',
  `ban_reason` varchar(255) DEFAULT NULL COMMENT 'ban_reason',
  `new_password_key` varchar(50) DEFAULT NULL COMMENT 'new_password_key',
  `new_password_requested` datetime DEFAULT NULL COMMENT 'new_password_requested',
  `new_email` varchar(100) DEFAULT NULL COMMENT 'new_email',
  `new_email_key` varchar(50) DEFAULT NULL COMMENT 'new_email_key',
  `last_ip` varchar(40) NOT NULL COMMENT 'last_ip',
  `last_login` datetime NOT NULL COMMENT 'last_login',
  `created` datetime NOT NULL COMMENT 'created',
  `modified` timestamp NULL DEFAULT NULL COMMENT 'modified',
  `is_delete` varchar(1) NOT NULL DEFAULT 'N' COMMENT '탈퇴여부',
  `file_name` varchar(150) DEFAULT '1' COMMENT '사진경로',
  `setting` text COMMENT 'json 형태로 설정 값 저장',
  `enter` char(1) NOT NULL DEFAULT 'Y' COMMENT '엔터로 입력내용 전송',
  `alarm_type` char(1) NOT NULL DEFAULT 'A' COMMENT 'A, B, C',
  `sock_id` varchar(22) DEFAULT NULL,
  `counselor_yn` char(1) NOT NULL DEFAULT 'Y' COMMENT '상담진행여부 Y진행, N상담안함',
  `alarm_popup` char(1) NOT NULL DEFAULT 'N' COMMENT '알람팝업여부 Y사용, N안함',
  `otp_key` varchar(50) DEFAULT '' COMMENT 'opt 발급용 개인키',
  `otp_apply_yn` char(1) NOT NULL DEFAULT 'N' COMMENT 'otp초기화 신청',
  `otp_reg_date` datetime DEFAULT NULL COMMENT '키 발급시간',
  `counselor_app_push_always` char(1) DEFAULT 'Y' COMMENT 'Y상시 알림적용, N 상시알림 미적용',
  `auto_complete` char(1) DEFAULT 'N' COMMENT '자동완성',
  PRIMARY KEY (`id`),
  KEY `idx_level_is_delete` (`level`,`is_delete`),
  KEY `idx_created` (`created`),
  KEY `idx_username` (`username`)
) ENGINE=InnoDB AUTO_INCREMENT=90398 DEFAULT CHARSET=utf8mb3 COMMENT='users';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `users_auth_login`
--

DROP TABLE IF EXISTS `users_auth_login`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users_auth_login` (
  `site_id` bigint NOT NULL COMMENT '사이트 아이디',
  `users_id` int NOT NULL COMMENT '사용자 아이디',
  `auth_type` char(2) NOT NULL DEFAULT '' COMMENT '인증타입',
  `auth_key` varchar(255) DEFAULT NULL COMMENT '인증키',
  `expire_datetime` datetime DEFAULT NULL COMMENT '인증만료시간',
  PRIMARY KEY (`site_id`,`users_id`,`auth_type`),
  KEY `idx_expire_datetime` (`expire_datetime`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `users_awesomebot`
--

DROP TABLE IF EXISTS `users_awesomebot`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users_awesomebot` (
  `site_id` bigint NOT NULL,
  `member_id` varchar(255) NOT NULL COMMENT '어썸봇 member id',
  `default_bot` varchar(255) DEFAULT NULL COMMENT '대표 챗봇 id',
  `ibot_uuid` varchar(255) DEFAULT NULL,
  `multi_bot_config` text COMMENT '멀티봇(어썸봇) 설정 정보',
  PRIMARY KEY (`site_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `users_organization`
--

DROP TABLE IF EXISTS `users_organization`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users_organization` (
  `users_id` int NOT NULL COMMENT '계정 아이디',
  `site_id` bigint NOT NULL COMMENT '사이트 아이디',
  `affiliation` varchar(20) DEFAULT NULL COMMENT '소속',
  `department` varchar(20) DEFAULT NULL COMMENT '부서',
  `team` varchar(20) DEFAULT NULL COMMENT '팀',
  `position` varchar(10) DEFAULT NULL COMMENT '직위(직급)',
  `responsibilities` varchar(40) DEFAULT NULL COMMENT '담당업무',
  `created_at` datetime DEFAULT NULL COMMENT '생성 일자',
  `created_by` int DEFAULT NULL COMMENT '생성자',
  `updated_at` datetime DEFAULT NULL COMMENT '업데이트 일자',
  `updated_by` int DEFAULT NULL COMMENT '수정자',
  PRIMARY KEY (`site_id`,`users_id`),
  KEY `users_organization_created_at_index` (`created_at`),
  KEY `users_organization_site_id_index` (`site_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COMMENT='계정 조직관리 정보를 관리하는 테이블';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `users_smurf_auth`
--

DROP TABLE IF EXISTS `users_smurf_auth`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users_smurf_auth` (
  `site_id` bigint NOT NULL COMMENT '사이트 아이디',
  `ad_id` int NOT NULL COMMENT 'Smurf 관리자 아이디',
  `auth_key` varchar(255) DEFAULT NULL COMMENT '인증키',
  `edit_datetime` datetime DEFAULT NULL,
  PRIMARY KEY (`site_id`,`ad_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `vote`
--

DROP TABLE IF EXISTS `vote`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `vote` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `site_id` bigint unsigned NOT NULL DEFAULT '0' COMMENT '사이트 번호',
  `chat_list_id` char(30) NOT NULL DEFAULT '0' COMMENT '상담방 번호',
  `customer_id` int unsigned NOT NULL DEFAULT '0' COMMENT '고객번호',
  `counselor_id` int unsigned NOT NULL DEFAULT '0' COMMENT '상담원번호',
  `score` int unsigned NOT NULL DEFAULT '5' COMMENT '별점1-5',
  `comment` varchar(255) NOT NULL,
  `reg_date` datetime NOT NULL COMMENT '등록일',
  `ym` int NOT NULL DEFAULT '0' COMMENT '1507',
  `ymd` int NOT NULL DEFAULT '0' COMMENT '150716',
  `action_type` varchar(10) DEFAULT NULL COMMENT '접속 사이트 구분(happytalk,kakao,naver)',
  PRIMARY KEY (`id`),
  KEY `site_id` (`site_id`),
  KEY `chat_list_id` (`chat_list_id`),
  KEY `ym` (`ym`),
  KEY `ymd` (`ymd`),
  KEY `reg_date` (`reg_date`)
) ENGINE=InnoDB AUTO_INCREMENT=3292212 DEFAULT CHARSET=utf8mb3 COMMENT='상담평가';
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `webhook_channel_relation`
--

DROP TABLE IF EXISTS `webhook_channel_relation`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `webhook_channel_relation` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `webhook_site_id` bigint NOT NULL COMMENT 'webhook_site id',
  `channel_type` tinyint NOT NULL DEFAULT '2' COMMENT '0 : 해피톡 , 1 : 네이버 , 2 : 카카오톡 , 3 : 페이스북 , 4 : E-MAIL , 5 : SMS',
  `channel_name` varchar(50) NOT NULL DEFAULT '' COMMENT '채널 아이디',
  `channel_key` varchar(255) DEFAULT NULL COMMENT '채널 키',
  `channel_status` tinyint NOT NULL DEFAULT '1' COMMENT '채널 상태 1 : 활성 , 0 : 비활성',
  `receive_domain` varchar(255) NOT NULL DEFAULT '' COMMENT '수신 받을 도메인',
  `ad_id` int DEFAULT '0' COMMENT '등록 관리자',
  `reg_date` datetime DEFAULT NULL COMMENT '등록일',
  `ad_reg_date` datetime DEFAULT NULL COMMENT '관리자 최종 수정일',
  `company_name` varchar(100) NOT NULL DEFAULT '' COMMENT '회사명',
  `company_number` varchar(100) NOT NULL DEFAULT '' COMMENT '사업자 번호',
  PRIMARY KEY (`id`),
  UNIQUE KEY `webhook_site_id_2` (`webhook_site_id`,`channel_type`,`channel_name`),
  KEY `webhook_site_id` (`webhook_site_id`),
  KEY `webhook_site_id_3` (`webhook_site_id`,`channel_type`)
) ENGINE=InnoDB AUTO_INCREMENT=52 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `webhook_channel_relation_history`
--

DROP TABLE IF EXISTS `webhook_channel_relation_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `webhook_channel_relation_history` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `wcr_id` int DEFAULT NULL COMMENT 'webhook_channel_realtin id',
  `channel_name` varchar(50) DEFAULT NULL,
  `receive_domain` varchar(255) DEFAULT NULL,
  `reg_date` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `webhook_site`
--

DROP TABLE IF EXISTS `webhook_site`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `webhook_site` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `site_id` varchar(100) DEFAULT NULL COMMENT '사이트 아이디 ',
  `site_name` varchar(100) DEFAULT NULL COMMENT '업체 명',
  `status` char(1) DEFAULT '1' COMMENT '1 : 사용 , 0 : 중지',
  `client_id` varchar(255) DEFAULT NULL,
  `client_secret` varchar(255) DEFAULT NULL,
  `reg_date` datetime DEFAULT NULL COMMENT '등록일',
  `last_reg_date` datetime DEFAULT NULL COMMENT '종료일',
  `ad_id` bigint DEFAULT NULL COMMENT '관리자',
  PRIMARY KEY (`id`),
  UNIQUE KEY `client_id` (`client_id`),
  UNIQUE KEY `site_id` (`site_id`),
  KEY `ad_id` (`ad_id`)
) ENGINE=InnoDB AUTO_INCREMENT=54 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `woowahan_room_limit_cnt`
--

DROP TABLE IF EXISTS `woowahan_room_limit_cnt`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `woowahan_room_limit_cnt` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `site_id` bigint NOT NULL COMMENT 'site id',
  `limit_date` date NOT NULL COMMENT '등록일',
  `time_over_cnt` int unsigned NOT NULL DEFAULT '0' COMMENT '3시간 만료후 생긴 방 갯수',
  `direct_cnt` int unsigned NOT NULL DEFAULT '0' COMMENT '주문번호 , 주문일 없이 들어온 방갯수',
  `counselor_cnt` int unsigned NOT NULL DEFAULT '0' COMMENT '상담원 연결 안됨',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_limit_date` (`site_id`,`limit_date`)
) ENGINE=InnoDB AUTO_INCREMENT=309080 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Table structure for table `woowahan_room_limit_history`
--

DROP TABLE IF EXISTS `woowahan_room_limit_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `woowahan_room_limit_history` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `site_id` bigint unsigned NOT NULL COMMENT 'site id',
  `user_key` varchar(80) NOT NULL DEFAULT '' COMMENT '사용자 id',
  `limit_type` char(20) NOT NULL DEFAULT '' COMMENT 'time_over : 시간 만료 , direct : 바로 상담 시작 요청 , counselor : 상담원 배정 요청 실패',
  `limit_date` date NOT NULL COMMENT '기준 04:00분 기준으로 하루에 한번',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_limit` (`site_id`,`user_key`,`limit_type`,`limit_date`),
  KEY `site_id` (`site_id`)
) ENGINE=InnoDB AUTO_INCREMENT=311812 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-08-06 12:47:14
