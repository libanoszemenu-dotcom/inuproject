-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Oct 18, 2026 at 08:19 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `recruitment_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `applicant_profiles`
--

CREATE TABLE `applicant_profiles` (
  `user_id` int(10) UNSIGNED NOT NULL,
  `date_of_birth` date DEFAULT NULL,
  `city` varchar(80) DEFAULT NULL,
  `highest_education` varchar(80) DEFAULT NULL,
  `field_of_study` varchar(120) DEFAULT NULL,
  `years_experience` tinyint(3) UNSIGNED DEFAULT NULL,
  `summary` text DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `applicant_profiles`
--

INSERT INTO `applicant_profiles` (`user_id`, `date_of_birth`, `city`, `highest_education`, `field_of_study`, `years_experience`, `summary`, `updated_at`) VALUES
(6, '2026-10-11', 'dt', 'Bachelor\'s degree', 'cs', 0, 'im professional database adminstrator', '2026-10-17 18:44:26'),
(7, NULL, NULL, NULL, NULL, NULL, NULL, '2026-10-17 18:08:28');

-- --------------------------------------------------------

--
-- Table structure for table `applications`
--

CREATE TABLE `applications` (
  `id` int(10) UNSIGNED NOT NULL,
  `application_no` varchar(40) NOT NULL,
  `vacancy_id` int(10) UNSIGNED NOT NULL,
  `applicant_id` int(10) UNSIGNED NOT NULL,
  `cover_note` text DEFAULT NULL,
  `status` enum('submitted','under_review','screened','shortlisted','interview_scheduled','interview_completed','selected','rejected','withdrawn') NOT NULL DEFAULT 'submitted',
  `submitted_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `applications`
--

INSERT INTO `applications` (`id`, `application_no`, `vacancy_id`, `applicant_id`, `cover_note`, `status`, `submitted_at`, `updated_at`) VALUES
(3, 'APP-2026-00003', 4, 6, NULL, 'interview_scheduled', '2026-10-17 19:06:49', '2026-10-17 19:33:03'),
(4, 'APP-2026-00004', 5, 6, 'WWWWWWWww', 'submitted', '2026-10-18 06:12:23', '2026-10-18 06:12:23');

-- --------------------------------------------------------

--
-- Table structure for table `application_assignments`
--

CREATE TABLE `application_assignments` (
  `application_id` int(10) UNSIGNED NOT NULL,
  `reviewer_id` int(10) UNSIGNED NOT NULL,
  `assigned_by` int(10) UNSIGNED NOT NULL,
  `assigned_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `application_assignments`
--

INSERT INTO `application_assignments` (`application_id`, `reviewer_id`, `assigned_by`, `assigned_at`) VALUES
(3, 3, 2, '2026-10-17 19:31:26');

-- --------------------------------------------------------

--
-- Table structure for table `application_documents`
--

CREATE TABLE `application_documents` (
  `id` int(10) UNSIGNED NOT NULL,
  `application_id` int(10) UNSIGNED NOT NULL,
  `document_type_id` tinyint(3) UNSIGNED NOT NULL,
  `original_name` varchar(255) NOT NULL,
  `stored_name` char(36) NOT NULL,
  `mime_type` varchar(100) NOT NULL,
  `size_bytes` int(10) UNSIGNED NOT NULL,
  `uploaded_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `application_documents`
--

INSERT INTO `application_documents` (`id`, `application_id`, `document_type_id`, `original_name`, `stored_name`, `mime_type`, `size_bytes`, `uploaded_at`) VALUES
(1, 3, 1, 'Getting started with OneDrive.pdf', 'ea194a85-3bce-425a-8a88-2181ad1c153a', 'application/pdf', 1151898, '2026-10-17 19:06:49'),
(2, 3, 2, 'Getting started with OneDrive.pdf', '823315f8-2bf3-496c-9496-1846858c144f', 'application/pdf', 1151898, '2026-10-17 19:06:49'),
(3, 3, 4, 'Getting started with OneDrive.pdf', 'b94b7724-5355-4aad-aec9-d46d5b093863', 'application/pdf', 1151898, '2026-10-17 19:06:49'),
(4, 4, 1, 'New schedule  - Copy.pdf', '8d45a439-3986-45ed-9eed-3a4995f2475d', 'application/pdf', 1098902, '2026-10-18 06:12:23'),
(5, 4, 2, 'New schedule  - Copy.pdf', '11dce670-c542-417a-8550-2fb7a0ee1ce2', 'application/pdf', 1098902, '2026-10-18 06:12:23'),
(6, 4, 3, 'New schedule  - Copy.pdf', '21ece1b3-95b3-4e20-8e44-54d98d1c244c', 'application/pdf', 1098902, '2026-10-18 06:12:23'),
(7, 4, 4, 'New schedule  - Copy.pdf', '13a845b3-8b67-47a3-badd-2840ab3e6101', 'application/pdf', 1098902, '2026-10-18 06:12:23'),
(8, 4, 5, 'New schedule  - Copy.pdf', '3b477c19-5b22-442b-a32d-42f6d17e9022', 'application/pdf', 1098902, '2026-10-18 06:12:23');

-- --------------------------------------------------------

--
-- Table structure for table `application_status_history`
--

CREATE TABLE `application_status_history` (
  `id` int(10) UNSIGNED NOT NULL,
  `application_id` int(10) UNSIGNED NOT NULL,
  `from_status` varchar(30) DEFAULT NULL,
  `to_status` varchar(30) NOT NULL,
  `changed_by` int(10) UNSIGNED NOT NULL,
  `reason` varchar(500) DEFAULT NULL,
  `changed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `application_status_history`
--

INSERT INTO `application_status_history` (`id`, `application_id`, `from_status`, `to_status`, `changed_by`, `reason`, `changed_at`) VALUES
(8, 3, NULL, 'submitted', 6, 'Application submitted', '2026-10-17 19:06:49'),
(9, 3, 'submitted', 'under_review', 2, NULL, '2026-10-17 19:31:38'),
(10, 3, 'under_review', 'screened', 2, NULL, '2026-10-17 19:31:42'),
(11, 3, 'screened', 'shortlisted', 2, NULL, '2026-10-17 19:31:48'),
(12, 3, 'shortlisted', 'interview_scheduled', 2, 'Interview scheduled', '2026-10-17 19:33:03'),
(13, 4, NULL, 'submitted', 6, 'Application submitted', '2026-10-18 06:12:23');

-- --------------------------------------------------------

--
-- Table structure for table `audit_logs`
--

CREATE TABLE `audit_logs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED DEFAULT NULL,
  `action` varchar(60) NOT NULL,
  `entity_type` varchar(40) NOT NULL,
  `entity_id` int(10) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `details` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`details`)),
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `audit_logs`
--

INSERT INTO `audit_logs` (`id`, `user_id`, `action`, `entity_type`, `entity_id`, `ip_address`, `details`, `created_at`) VALUES
(1, 2, 'vacancy.create', 'job_vacancy', 1, NULL, '{\"note\": \"sample seed\"}', '2026-10-17 17:22:58'),
(2, 6, 'auth.register', 'user', 6, '::1', '{\"method\":\"google\"}', '2026-10-17 18:07:22'),
(3, 6, 'auth.login', 'user', 6, '::1', '{\"method\":\"google\"}', '2026-10-17 18:07:22'),
(4, NULL, 'auth.login_failed', 'user', NULL, '::1', '{\"method\":\"password\",\"reason\":\"unknown_email\"}', '2026-10-17 18:07:30'),
(5, NULL, 'auth.login_failed', 'user', NULL, '::1', '{\"method\":\"password\",\"reason\":\"unknown_email\"}', '2026-10-17 18:07:36'),
(6, 1, 'auth.login', 'user', 1, '::1', '{\"method\":\"password\"}', '2026-10-17 18:07:44'),
(7, 7, 'auth.register', 'user', 7, '::1', '{\"method\":\"google\"}', '2026-10-17 18:08:28'),
(8, 7, 'auth.login', 'user', 7, '::1', '{\"method\":\"google\"}', '2026-10-17 18:08:28'),
(9, 7, 'profile.resume_parse', 'user', 7, '::1', '{\"education\":0,\"experience\":0,\"skills\":0}', '2026-10-17 18:09:28'),
(10, 6, 'auth.login', 'user', 6, '::1', '{\"method\":\"google\"}', '2026-10-17 18:15:06'),
(11, 1, 'auth.login', 'user', 1, '::1', '{\"method\":\"password\"}', '2026-10-17 18:15:15'),
(12, NULL, 'auth.login_failed', 'user', NULL, '::1', '{\"method\":\"password\",\"reason\":\"unknown_email\"}', '2026-10-17 18:15:30'),
(13, NULL, 'auth.login_failed', 'user', NULL, '::1', '{\"method\":\"password\",\"reason\":\"unknown_email\"}', '2026-10-17 18:15:41'),
(14, 3, 'auth.login', 'user', 3, '::1', '{\"method\":\"password\"}', '2026-10-17 18:15:54'),
(15, 3, 'application.evaluate', 'application', 1, '::1', '{\"stage\":\"department_head\",\"recommendation\":\"proceed\"}', '2026-10-17 18:17:05'),
(16, 3, 'application.evaluate', 'application', 1, '::1', '{\"stage\":\"department_head\",\"recommendation\":\"proceed\"}', '2026-10-17 18:20:00'),
(17, 3, 'interview.feedback', 'interview', 1, '::1', NULL, '2026-10-17 18:21:06'),
(18, 1, 'auth.login', 'user', 1, '::1', '{\"method\":\"password\"}', '2026-10-17 18:28:25'),
(19, 1, 'user.update', 'user', 7, '::1', '{\"is_active\":false}', '2026-10-17 18:33:56'),
(20, 7, 'auth.login_failed', 'user', 7, '::1', '{\"method\":\"google\",\"reason\":\"inactive\"}', '2026-10-17 18:34:12'),
(21, 6, 'auth.login', 'user', 6, '::1', '{\"method\":\"google\"}', '2026-10-17 18:34:37'),
(22, 1, 'auth.login', 'user', 1, '::1', '{\"method\":\"password\"}', '2026-10-17 18:34:46'),
(23, 1, 'user.update', 'user', 7, '::1', '{\"is_active\":true}', '2026-10-17 18:34:59'),
(24, 1, 'department.create', 'department', 5, '::1', NULL, '2026-10-17 18:37:32'),
(25, NULL, 'auth.login_failed', 'user', NULL, '::1', '{\"method\":\"password\",\"reason\":\"unknown_email\"}', '2026-10-17 18:37:58'),
(26, 2, 'auth.login', 'user', 2, '::1', '{\"method\":\"password\"}', '2026-10-17 18:38:07'),
(27, 2, 'vacancy.create', 'job_vacancy', 4, '::1', NULL, '2026-10-17 18:40:59'),
(28, 2, 'vacancy.submit', 'job_vacancy', 4, '::1', NULL, '2026-10-17 18:41:04'),
(29, 1, 'auth.login', 'user', 1, '::1', '{\"method\":\"password\"}', '2026-10-17 18:41:12'),
(30, 1, 'vacancy.approve', 'job_vacancy', 4, '::1', NULL, '2026-10-17 18:41:24'),
(31, 6, 'auth.login', 'user', 6, '::1', '{\"method\":\"google\"}', '2026-10-17 18:42:02'),
(32, NULL, 'vacancy.auto_close', 'job_vacancy', 4, NULL, '{\"reason\":\"deadline passed\"}', '2026-10-17 18:42:14'),
(33, 6, 'profile.update', 'user', 6, '::1', NULL, '2026-10-17 18:44:26'),
(34, 6, 'profile.update', 'user', 6, '::1', NULL, '2026-10-17 18:45:35'),
(35, NULL, 'auth.login_failed', 'user', NULL, '::1', '{\"method\":\"password\",\"reason\":\"unknown_email\"}', '2026-10-17 18:47:24'),
(36, 2, 'auth.login', 'user', 2, '::1', '{\"method\":\"password\"}', '2026-10-17 18:47:51'),
(37, 2, 'auth.login', 'user', 2, '::1', '{\"method\":\"password\"}', '2026-10-17 18:53:51'),
(38, 2, 'auth.login', 'user', 2, '::1', '{\"method\":\"password\"}', '2026-10-17 18:55:53'),
(39, 7, 'auth.login', 'user', 7, '::1', '{\"method\":\"google\"}', '2026-10-17 19:00:00'),
(40, 6, 'auth.login', 'user', 6, '::1', '{\"method\":\"google\"}', '2026-10-17 19:00:38'),
(41, 6, 'auth.login', 'user', 6, '::1', '{\"method\":\"google\"}', '2026-10-17 19:06:13'),
(42, 6, 'application.submit', 'application', 3, '::1', '{\"vacancy_id\":4}', '2026-10-17 19:06:50'),
(43, 2, 'auth.login', 'user', 2, '::1', '{\"method\":\"password\"}', '2026-10-17 19:07:11'),
(44, 6, 'auth.login', 'user', 6, '::1', '{\"method\":\"google\"}', '2026-10-17 19:15:47'),
(45, 6, 'profile.update', 'user', 6, '::1', NULL, '2026-10-17 19:29:28'),
(46, 2, 'auth.login', 'user', 2, '::1', '{\"method\":\"password\"}', '2026-10-17 19:30:46'),
(47, 2, 'application.assign', 'application', 3, '::1', '{\"reviewer_id\":3}', '2026-10-17 19:31:26'),
(48, 2, 'application.status_change', 'application', 3, '::1', '{\"to_status\":\"under_review\",\"applicant_id\":6,\"by_role\":\"hr_officer\"}', '2026-10-17 19:31:38'),
(49, 2, 'application.status_change', 'application', 3, '::1', '{\"to_status\":\"screened\",\"applicant_id\":6,\"by_role\":\"hr_officer\"}', '2026-10-17 19:31:42'),
(50, 2, 'application.status_change', 'application', 3, '::1', '{\"to_status\":\"shortlisted\",\"applicant_id\":6,\"by_role\":\"hr_officer\"}', '2026-10-17 19:31:49'),
(51, 2, 'interview.schedule', 'interview', 2, '::1', '{\"application_id\":3}', '2026-10-17 19:33:03'),
(52, 6, 'auth.login', 'user', 6, '::1', '{\"method\":\"google\"}', '2026-10-17 19:33:34'),
(53, 2, 'auth.login', 'user', 2, '::1', '{\"method\":\"password\"}', '2026-10-17 19:54:04'),
(54, 2, 'auth.login', 'user', 2, '::1', '{\"method\":\"password\"}', '2026-10-17 19:55:23'),
(55, 2, 'application.evaluate', 'application', 3, '::1', '{\"stage\":\"screening\",\"recommendation\":\"proceed\"}', '2026-10-17 19:56:37'),
(56, 3, 'auth.login', 'user', 3, '::1', '{\"method\":\"password\"}', '2026-10-17 20:06:29'),
(57, 1, 'auth.login', 'user', 1, '::1', '{\"method\":\"password\"}', '2026-10-17 20:10:33'),
(58, 2, 'auth.login', 'user', 2, '::1', '{\"method\":\"password\"}', '2026-10-18 04:32:40'),
(59, 1, 'auth.login', 'user', 1, '::1', '{\"method\":\"password\"}', '2026-10-18 04:32:54'),
(60, 7, 'auth.login_failed', 'user', 7, '::1', '{\"method\":\"password\",\"reason\":\"bad_password\"}', '2026-10-18 04:34:11'),
(61, 7, 'auth.login', 'user', 7, '::1', '{\"method\":\"google\"}', '2026-10-18 04:34:27'),
(62, 7, 'auth.login_failed', 'user', 7, '::1', '{\"method\":\"password\",\"reason\":\"bad_password\"}', '2026-10-18 05:58:16'),
(63, 6, 'auth.login', 'user', 6, '::1', '{\"method\":\"google\"}', '2026-10-18 05:58:31'),
(64, 2, 'auth.login', 'user', 2, '::1', '{\"method\":\"password\"}', '2026-10-18 05:58:52'),
(65, 2, 'application.evaluate', 'application', 3, '::1', '{\"stage\":\"screening\",\"recommendation\":\"proceed\"}', '2026-10-18 05:59:48'),
(66, 1, 'auth.login', 'user', 1, '::1', '{\"method\":\"password\"}', '2026-10-18 06:00:06'),
(67, 2, 'auth.login', 'user', 2, '::1', '{\"method\":\"password\"}', '2026-10-18 06:00:53'),
(68, 1, 'auth.login', 'user', 1, '::1', '{\"method\":\"password\"}', '2026-10-18 06:02:41'),
(69, 2, 'auth.login', 'user', 2, '::1', '{\"method\":\"password\"}', '2026-10-18 06:02:54'),
(70, 2, 'vacancy.create', 'job_vacancy', 5, '::1', NULL, '2026-10-18 06:08:21'),
(71, 2, 'vacancy.submit', 'job_vacancy', 5, '::1', NULL, '2026-10-18 06:08:31'),
(72, 1, 'vacancy.approve', 'job_vacancy', 5, '::1', NULL, '2026-10-18 06:09:06'),
(73, NULL, 'auth.login_failed', 'user', NULL, '::1', '{\"method\":\"password\",\"reason\":\"unknown_email\"}', '2026-10-18 06:09:40'),
(74, 6, 'auth.login', 'user', 6, '::1', '{\"method\":\"google\"}', '2026-10-18 06:10:31'),
(75, 6, 'application.submit', 'application', 4, '::1', '{\"vacancy_id\":5}', '2026-10-18 06:12:23'),
(76, 2, 'auth.login', 'user', 2, '::1', '{\"method\":\"password\"}', '2026-10-18 06:12:40');

-- --------------------------------------------------------

--
-- Table structure for table `departments`
--

CREATE TABLE `departments` (
  `id` smallint(5) UNSIGNED NOT NULL,
  `name` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `departments`
--

INSERT INTO `departments` (`id`, `name`) VALUES
(1, 'Department of Computer Science (sample)'),
(2, 'Department of Mathematics (sample)'),
(5, 'dtu'),
(3, 'Human Resource Office (sample)'),
(4, 'Library Services (sample)');

-- --------------------------------------------------------

--
-- Table structure for table `document_types`
--

CREATE TABLE `document_types` (
  `id` tinyint(3) UNSIGNED NOT NULL,
  `code` varchar(40) NOT NULL,
  `name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `document_types`
--

INSERT INTO `document_types` (`id`, `code`, `name`) VALUES
(1, 'cv', 'Curriculum Vitae'),
(2, 'degree', 'Degree / Academic Certificate'),
(3, 'transcript', 'Academic Transcript'),
(4, 'experience', 'Work Experience Letter'),
(5, 'id_copy', 'Identification Copy');

-- --------------------------------------------------------

--
-- Table structure for table `email_verification_tokens`
--

CREATE TABLE `email_verification_tokens` (
  `id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `token_hash` char(64) NOT NULL,
  `expires_at` datetime NOT NULL,
  `used_at` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `interviews`
--

CREATE TABLE `interviews` (
  `id` int(10) UNSIGNED NOT NULL,
  `application_id` int(10) UNSIGNED NOT NULL,
  `scheduled_at` datetime NOT NULL,
  `duration_minutes` smallint(5) UNSIGNED NOT NULL DEFAULT 45,
  `location` varchar(150) NOT NULL,
  `mode` enum('in_person','online') NOT NULL DEFAULT 'in_person',
  `status` enum('scheduled','completed','cancelled') NOT NULL DEFAULT 'scheduled',
  `notes` varchar(500) DEFAULT NULL,
  `scheduled_by` int(10) UNSIGNED NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ;

--
-- Dumping data for table `interviews`
--

INSERT INTO `interviews` (`id`, `application_id`, `scheduled_at`, `duration_minutes`, `location`, `mode`, `status`, `notes`, `scheduled_by`, `created_at`) VALUES
(2, 3, '2026-10-24 22:32:00', 120, 'DTU', 'in_person', 'scheduled', NULL, 2, '2026-10-17 19:33:03');

-- --------------------------------------------------------

--
-- Table structure for table `interview_panel_members`
--

CREATE TABLE `interview_panel_members` (
  `interview_id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `score` decimal(5,2) DEFAULT NULL,
  `feedback` text DEFAULT NULL,
  `submitted_at` datetime DEFAULT NULL
) ;

--
-- Dumping data for table `interview_panel_members`
--

INSERT INTO `interview_panel_members` (`interview_id`, `user_id`, `score`, `feedback`, `submitted_at`) VALUES
(2, 3, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `job_vacancies`
--

CREATE TABLE `job_vacancies` (
  `id` int(10) UNSIGNED NOT NULL,
  `reference_no` varchar(40) NOT NULL,
  `title` varchar(150) NOT NULL,
  `department_id` smallint(5) UNSIGNED NOT NULL,
  `category` enum('academic','administrative','technical') NOT NULL,
  `employment_type` enum('full_time','part_time','contract') NOT NULL,
  `description` text NOT NULL,
  `qualifications` text NOT NULL,
  `positions_count` tinyint(3) UNSIGNED NOT NULL DEFAULT 1,
  `location` varchar(120) NOT NULL,
  `status` enum('draft','pending_approval','published','closed','cancelled') NOT NULL DEFAULT 'draft',
  `deadline_at` datetime NOT NULL,
  `created_by` int(10) UNSIGNED NOT NULL,
  `approved_by` int(10) UNSIGNED DEFAULT NULL,
  `published_at` datetime DEFAULT NULL,
  `closed_at` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ;

--
-- Dumping data for table `job_vacancies`
--

INSERT INTO `job_vacancies` (`id`, `reference_no`, `title`, `department_id`, `category`, `employment_type`, `description`, `qualifications`, `positions_count`, `location`, `status`, `deadline_at`, `created_by`, `approved_by`, `published_at`, `closed_at`, `created_at`, `updated_at`) VALUES
(1, 'SAMPLE-2026-001', 'Assistant Lecturer (sample)', 1, 'academic', 'full_time', 'Fictional vacancy used for development.', 'Fictional qualification text.', 2, 'Sample Campus', 'published', '2026-12-31 17:00:00', 2, 1, '2026-10-17 20:22:57', NULL, '2026-10-17 17:22:57', '2026-10-17 17:22:57'),
(2, 'SAMPLE-2026-002', 'Library Assistant (sample)', 4, 'administrative', 'full_time', 'Fictional vacancy used for development.', 'Fictional qualification text.', 1, 'Sample Campus', 'published', '2026-12-15 17:00:00', 2, 1, '2026-10-17 20:22:57', NULL, '2026-10-17 17:22:57', '2026-10-17 17:22:57'),
(3, 'SAMPLE-2026-003', 'IT Technician (sample)', 3, 'technical', 'contract', 'Fictional draft vacancy.', 'Fictional qualification text.', 1, 'Sample Campus', 'draft', '2027-01-15 17:00:00', 2, NULL, NULL, NULL, '2026-10-17 17:22:57', '2026-10-17 17:22:57'),
(4, 'VAC-2026-0004', 'db teacher', 5, 'academic', 'full_time', 'these is my description', 'Example: Python, SQL, Teaching. Shown to applicants and used to help reviewers compare profiles.', 1, 'dtu', 'published', '2027-10-19 21:42:00', 2, 1, '2026-10-17 21:41:24', '2026-10-17 21:42:14', '2026-10-17 18:40:59', '2026-10-17 18:51:42'),
(5, 'VAC-2026-0005', 'cybersecurity', 1, 'academic', 'full_time', 'dhhdhhdhhdhdhhdhhdhhdhh', 'hhwskdnmskjsjmsmmshhhhhh', 3, 'dtu2', 'published', '2026-10-23 09:04:00', 2, 1, '2026-10-18 09:09:06', NULL, '2026-10-18 06:08:21', '2026-10-18 06:09:06');

-- --------------------------------------------------------

--
-- Table structure for table `login_events`
--

CREATE TABLE `login_events` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED DEFAULT NULL,
  `email` varchar(150) DEFAULT NULL,
  `method` enum('password','google') NOT NULL,
  `success` tinyint(1) NOT NULL,
  `failure_reason` varchar(40) DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `login_events`
--

INSERT INTO `login_events` (`id`, `user_id`, `email`, `method`, `success`, `failure_reason`, `ip_address`, `user_agent`, `created_at`) VALUES
(1, 6, 'libanoszemenu@gmail.com', 'google', 1, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-17 18:07:22'),
(2, NULL, 'commite@gmail.com', 'password', 0, 'unknown_email', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-17 18:07:30'),
(3, NULL, 'applicant@g.com', 'password', 0, 'unknown_email', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-17 18:07:36'),
(4, 1, 'admin@example.test', 'password', 1, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-17 18:07:44'),
(5, 7, 'dessalewzemenu@gmail.com', 'google', 1, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-17 18:08:28'),
(6, 6, 'libanoszemenu@gmail.com', 'google', 1, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-17 18:15:05'),
(7, 1, 'admin@example.test', 'password', 1, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-17 18:15:15'),
(8, NULL, 'commite@gmail.com', 'password', 0, 'unknown_email', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-17 18:15:30'),
(9, NULL, 'commite@gmail.com', 'password', 0, 'unknown_email', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-17 18:15:41'),
(10, 3, 'committee1@example.test', 'password', 1, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-17 18:15:54'),
(11, 1, 'admin@example.test', 'password', 1, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-17 18:28:25'),
(12, 7, 'dessalewzemenu@gmail.com', 'google', 0, 'inactive', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-17 18:34:12'),
(13, 6, 'libanoszemenu@gmail.com', 'google', 1, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-17 18:34:37'),
(14, 1, 'admin@example.test', 'password', 1, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-17 18:34:46'),
(15, NULL, 'hr@gmail.com', 'password', 0, 'unknown_email', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-17 18:37:58'),
(16, 2, 'hr@example.test', 'password', 1, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-17 18:38:07'),
(17, 1, 'admin@example.test', 'password', 1, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-17 18:41:12'),
(18, 6, 'libanoszemenu@gmail.com', 'google', 1, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-17 18:42:02'),
(19, NULL, 'hr@gmail.com', 'password', 0, 'unknown_email', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-17 18:47:24'),
(20, 2, 'hr@example.test', 'password', 1, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-17 18:47:50'),
(21, 2, 'hr@example.test', 'password', 1, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-17 18:53:51'),
(22, 2, 'hr@example.test', 'password', 1, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-17 18:55:53'),
(23, 7, 'dessalewzemenu@gmail.com', 'google', 1, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-17 19:00:00'),
(24, 6, 'libanoszemenu@gmail.com', 'google', 1, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-17 19:00:38'),
(25, 6, 'libanoszemenu@gmail.com', 'google', 1, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-17 19:06:13'),
(26, 2, 'hr@example.test', 'password', 1, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-17 19:07:11'),
(27, 6, 'libanoszemenu@gmail.com', 'google', 1, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-17 19:15:47'),
(28, 2, 'hr@example.test', 'password', 1, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-17 19:30:46'),
(29, 6, 'libanoszemenu@gmail.com', 'google', 1, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-17 19:33:34'),
(30, 2, 'hr@example.test', 'password', 1, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-17 19:54:04'),
(31, 2, 'hr@example.test', 'password', 1, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-17 19:55:23'),
(32, 3, 'committee1@example.test', 'password', 1, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-17 20:06:29'),
(33, 1, 'admin@example.test', 'password', 1, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-17 20:10:33'),
(34, 2, 'hr@example.test', 'password', 1, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-18 04:32:40'),
(35, 1, 'admin@example.test', 'password', 1, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-18 04:32:53'),
(36, 7, 'dessalewzemenu@gmail.com', 'password', 0, 'bad_password', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-18 04:34:11'),
(37, 7, 'dessalewzemenu@gmail.com', 'google', 1, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-18 04:34:27'),
(38, 7, 'dessalewzemenu@gmail.com', 'password', 0, 'bad_password', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-18 05:58:16'),
(39, 6, 'libanoszemenu@gmail.com', 'google', 1, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-18 05:58:31'),
(40, 2, 'hr@example.test', 'password', 1, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-18 05:58:52'),
(41, 1, 'admin@example.test', 'password', 1, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-18 06:00:06'),
(42, 2, 'hr@example.test', 'password', 1, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-18 06:00:53'),
(43, 1, 'admin@example.test', 'password', 1, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36 Edg/155.0.0.0', '2026-10-18 06:02:41'),
(44, 2, 'hr@example.test', 'password', 1, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-18 06:02:54'),
(45, NULL, 'libanoszemenuo@gmail.com', 'password', 0, 'unknown_email', '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-18 06:09:40'),
(46, 6, 'libanoszemenu@gmail.com', 'google', 1, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-18 06:10:31'),
(47, 2, 'hr@example.test', 'password', 1, NULL, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', '2026-10-18 06:12:40');

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `application_id` int(10) UNSIGNED DEFAULT NULL,
  `title` varchar(150) NOT NULL,
  `message` varchar(500) NOT NULL,
  `is_read` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`id`, `user_id`, `application_id`, `title`, `message`, `is_read`, `created_at`) VALUES
(2, 6, 3, 'Application received', 'Your application for \"db teacher\" was submitted successfully.', 0, '2026-10-17 19:06:50'),
(3, 6, 3, 'Application status updated', 'Your application is now under review.', 0, '2026-10-17 19:31:38'),
(4, 6, 3, 'Application status updated', 'Your application has passed the initial screening.', 0, '2026-10-17 19:31:42'),
(5, 6, 3, 'Application status updated', 'Good news: you have been shortlisted.', 0, '2026-10-17 19:31:49'),
(6, 6, 3, 'Interview scheduled', 'Your interview is on 2026-10-24 22:32 at DTU (in person).', 0, '2026-10-17 19:33:03'),
(7, 3, 3, 'Interview panel assignment', 'You are on the panel for an interview on 2026-10-24 22:32.', 0, '2026-10-17 19:33:03'),
(8, 6, 4, 'Application received', 'Your application for \"cybersecurity\" was submitted successfully.', 0, '2026-10-18 06:12:23');

-- --------------------------------------------------------

--
-- Table structure for table `profile_education`
--

CREATE TABLE `profile_education` (
  `id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `institution` varchar(150) NOT NULL,
  `degree_level` varchar(80) DEFAULT NULL,
  `field_of_study` varchar(120) DEFAULT NULL,
  `start_year` smallint(5) UNSIGNED DEFAULT NULL,
  `end_year` smallint(5) UNSIGNED DEFAULT NULL,
  `sort_order` tinyint(3) UNSIGNED NOT NULL DEFAULT 0
) ;

--
-- Dumping data for table `profile_education`
--

INSERT INTO `profile_education` (`id`, `user_id`, `institution`, `degree_level`, `field_of_study`, `start_year`, `end_year`, `sort_order`) VALUES
(3, 6, 'dtu', 'Master\'s degree', 'cs', 1995, 2005, 0);

-- --------------------------------------------------------

--
-- Table structure for table `profile_experience`
--

CREATE TABLE `profile_experience` (
  `id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `employer` varchar(150) NOT NULL,
  `job_title` varchar(150) NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date DEFAULT NULL,
  `is_current` tinyint(1) NOT NULL DEFAULT 0,
  `description` text DEFAULT NULL,
  `sort_order` tinyint(3) UNSIGNED NOT NULL DEFAULT 0
) ;

--
-- Dumping data for table `profile_experience`
--

INSERT INTO `profile_experience` (`id`, `user_id`, `employer`, `job_title`, `start_date`, `end_date`, `is_current`, `description`, `sort_order`) VALUES
(3, 6, 'dtu', 'db  teacher', '2026-09-17', '2026-10-13', 0, NULL, 0);

-- --------------------------------------------------------

--
-- Table structure for table `profile_skills`
--

CREATE TABLE `profile_skills` (
  `id` int(10) UNSIGNED NOT NULL,
  `user_id` int(10) UNSIGNED NOT NULL,
  `name` varchar(60) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `profile_skills`
--

INSERT INTO `profile_skills` (`id`, `user_id`, `name`) VALUES
(3, 6, 'developer'),
(6, 6, 'Python'),
(4, 6, 'teacher'),
(5, 6, 'Teaching');

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` tinyint(3) UNSIGNED NOT NULL,
  `code` varchar(30) NOT NULL,
  `name` varchar(80) NOT NULL,
  `description` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `code`, `name`, `description`) VALUES
(1, 'admin', 'System Administrator', 'Manages accounts, roles, configuration and audit logs'),
(2, 'hr_officer', 'HR / Recruitment Officer', 'Manages vacancies, applications, screening, interviews, reports'),
(3, 'department_head', 'Department Head', 'Reviews applicants of the own department, evaluates, shortlists and decides within the department workflow'),
(4, 'applicant', 'Applicant', 'Applies for vacancies and tracks status');

-- --------------------------------------------------------

--
-- Table structure for table `schema_migrations`
--

CREATE TABLE `schema_migrations` (
  `name` varchar(120) NOT NULL,
  `applied_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `schema_migrations`
--

INSERT INTO `schema_migrations` (`name`, `applied_at`) VALUES
('002_inu_upgrade.sql', '2026-10-17 18:00:31');

-- --------------------------------------------------------

--
-- Table structure for table `screening_evaluations`
--

CREATE TABLE `screening_evaluations` (
  `id` int(10) UNSIGNED NOT NULL,
  `application_id` int(10) UNSIGNED NOT NULL,
  `evaluator_id` int(10) UNSIGNED NOT NULL,
  `stage` enum('completeness','screening','department_head') NOT NULL,
  `score` decimal(5,2) DEFAULT NULL,
  `recommendation` enum('proceed','hold','reject') NOT NULL,
  `comments` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ;

--
-- Dumping data for table `screening_evaluations`
--

INSERT INTO `screening_evaluations` (`id`, `application_id`, `evaluator_id`, `stage`, `score`, `recommendation`, `comments`, `created_at`) VALUES
(5, 3, 2, 'screening', 89.00, 'proceed', NULL, '2026-10-17 19:56:37'),
(6, 3, 2, 'screening', 90.00, 'proceed', 'dgdgnsnndnensns', '2026-10-18 05:59:48');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(10) UNSIGNED NOT NULL,
  `role_id` tinyint(3) UNSIGNED NOT NULL,
  `department_id` smallint(5) UNSIGNED DEFAULT NULL,
  `full_name` varchar(120) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `auth_provider` enum('password','google') NOT NULL DEFAULT 'password',
  `google_sub` varchar(40) DEFAULT NULL,
  `email_verified_at` datetime DEFAULT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `last_login_at` datetime DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `role_id`, `department_id`, `full_name`, `email`, `password_hash`, `auth_provider`, `google_sub`, `email_verified_at`, `phone`, `is_active`, `last_login_at`, `created_at`, `updated_at`) VALUES
(1, 1, NULL, 'Sample Admin', 'admin@example.test', '$2a$10$kIDepLtrJxTA2eiEfqgw2OPpg3l79IpMuNtO3YJIvaWu3v5QwlBbi', 'password', NULL, '2026-10-17 21:00:29', NULL, 1, '2026-10-18 09:02:41', '2026-10-17 17:22:57', '2026-10-18 06:02:41'),
(2, 2, NULL, 'Sample HR Officer', 'hr@example.test', '$2a$10$kIDepLtrJxTA2eiEfqgw2OPpg3l79IpMuNtO3YJIvaWu3v5QwlBbi', 'password', NULL, '2026-10-17 21:00:29', NULL, 1, '2026-10-18 09:12:40', '2026-10-17 17:22:57', '2026-10-18 06:12:40'),
(3, 3, NULL, 'Sample Committee One', 'committee1@example.test', '$2a$10$kIDepLtrJxTA2eiEfqgw2OPpg3l79IpMuNtO3YJIvaWu3v5QwlBbi', 'password', NULL, '2026-10-17 21:00:29', NULL, 1, '2026-10-17 23:06:29', '2026-10-17 17:22:57', '2026-10-17 20:06:29'),
(6, 4, NULL, 'Libanos Zemenu', 'libanoszemenu@gmail.com', '$2a$10$C4iS/5LJOWRRxEdzJJcUCelgThJZynLmYR4Rps7SrjxcjkjLKircG', 'google', '105165150550365881281', '2026-10-17 21:07:22', '0988888888', 1, '2026-10-18 09:10:31', '2026-10-17 18:07:22', '2026-10-18 06:10:31'),
(7, 4, NULL, 'Dessalew Zemenu', 'dessalewzemenu@gmail.com', '$2a$10$ISHZvGqK.qh/uwvgVMUYUeJl.3qNcqE/XXTzI.S0zxvrU9i6qSKqG', 'google', '110163535131391349460', '2026-10-17 21:08:28', NULL, 1, '2026-10-18 07:34:27', '2026-10-17 18:08:28', '2026-10-18 04:34:27');

-- --------------------------------------------------------

--
-- Table structure for table `vacancy_required_documents`
--

CREATE TABLE `vacancy_required_documents` (
  `vacancy_id` int(10) UNSIGNED NOT NULL,
  `document_type_id` tinyint(3) UNSIGNED NOT NULL,
  `is_mandatory` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `vacancy_required_documents`
--

INSERT INTO `vacancy_required_documents` (`vacancy_id`, `document_type_id`, `is_mandatory`) VALUES
(1, 1, 1),
(1, 2, 1),
(1, 3, 1),
(2, 1, 1),
(2, 2, 1),
(4, 1, 1),
(4, 2, 1),
(4, 4, 1),
(5, 1, 1),
(5, 2, 1),
(5, 3, 1),
(5, 4, 1),
(5, 5, 1);

-- --------------------------------------------------------

--
-- Table structure for table `vacancy_skills`
--

CREATE TABLE `vacancy_skills` (
  `id` int(10) UNSIGNED NOT NULL,
  `vacancy_id` int(10) UNSIGNED NOT NULL,
  `name` varchar(60) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `vacancy_skills`
--

INSERT INTO `vacancy_skills` (`id`, `vacancy_id`, `name`) VALUES
(1, 4, 'Python'),
(2, 4, 'Teaching'),
(3, 5, 'Python'),
(4, 5, 'SQL'),
(5, 5, 'Teaching.');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `applicant_profiles`
--
ALTER TABLE `applicant_profiles`
  ADD PRIMARY KEY (`user_id`);

--
-- Indexes for table `applications`
--
ALTER TABLE `applications`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_application_no` (`application_no`),
  ADD UNIQUE KEY `uq_one_application_per_vacancy` (`vacancy_id`,`applicant_id`),
  ADD KEY `idx_app_status` (`status`),
  ADD KEY `idx_app_applicant` (`applicant_id`);

--
-- Indexes for table `application_assignments`
--
ALTER TABLE `application_assignments`
  ADD PRIMARY KEY (`application_id`,`reviewer_id`),
  ADD KEY `fk_assign_reviewer` (`reviewer_id`),
  ADD KEY `fk_assign_by` (`assigned_by`);

--
-- Indexes for table `application_documents`
--
ALTER TABLE `application_documents`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_doc_stored_name` (`stored_name`),
  ADD KEY `idx_doc_application` (`application_id`),
  ADD KEY `fk_doc_type` (`document_type_id`);

--
-- Indexes for table `application_status_history`
--
ALTER TABLE `application_status_history`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_hist_application` (`application_id`,`changed_at`),
  ADD KEY `fk_hist_user` (`changed_by`);

--
-- Indexes for table `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_audit_user` (`user_id`,`created_at`),
  ADD KEY `idx_audit_entity` (`entity_type`,`entity_id`);

--
-- Indexes for table `departments`
--
ALTER TABLE `departments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_departments_name` (`name`);

--
-- Indexes for table `document_types`
--
ALTER TABLE `document_types`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_document_types_code` (`code`);

--
-- Indexes for table `email_verification_tokens`
--
ALTER TABLE `email_verification_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_evt_hash` (`token_hash`),
  ADD KEY `idx_evt_user` (`user_id`);

--
-- Indexes for table `interviews`
--
ALTER TABLE `interviews`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_interview_when` (`scheduled_at`,`status`),
  ADD KEY `idx_interview_application` (`application_id`),
  ADD KEY `fk_interview_by` (`scheduled_by`);

--
-- Indexes for table `interview_panel_members`
--
ALTER TABLE `interview_panel_members`
  ADD PRIMARY KEY (`interview_id`,`user_id`),
  ADD KEY `idx_panel_user` (`user_id`,`interview_id`);

--
-- Indexes for table `job_vacancies`
--
ALTER TABLE `job_vacancies`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_vacancy_ref` (`reference_no`),
  ADD KEY `idx_vacancy_status_deadline` (`status`,`deadline_at`),
  ADD KEY `idx_vacancy_department` (`department_id`),
  ADD KEY `idx_vacancy_category` (`category`),
  ADD KEY `fk_vacancy_created_by` (`created_by`),
  ADD KEY `fk_vacancy_approved_by` (`approved_by`);

--
-- Indexes for table `login_events`
--
ALTER TABLE `login_events`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_login_user` (`user_id`,`created_at`),
  ADD KEY `idx_login_when` (`created_at`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_notif_user` (`user_id`,`is_read`,`created_at`),
  ADD KEY `fk_notif_application` (`application_id`);

--
-- Indexes for table `profile_education`
--
ALTER TABLE `profile_education`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_edu_user` (`user_id`);

--
-- Indexes for table `profile_experience`
--
ALTER TABLE `profile_experience`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_exp_user` (`user_id`);

--
-- Indexes for table `profile_skills`
--
ALTER TABLE `profile_skills`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_profile_skill` (`user_id`,`name`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_roles_code` (`code`);

--
-- Indexes for table `schema_migrations`
--
ALTER TABLE `schema_migrations`
  ADD PRIMARY KEY (`name`);

--
-- Indexes for table `screening_evaluations`
--
ALTER TABLE `screening_evaluations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_eval_application` (`application_id`),
  ADD KEY `fk_eval_user` (`evaluator_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_users_email` (`email`),
  ADD UNIQUE KEY `uq_users_google_sub` (`google_sub`),
  ADD KEY `idx_users_role` (`role_id`),
  ADD KEY `idx_users_department` (`department_id`);

--
-- Indexes for table `vacancy_required_documents`
--
ALTER TABLE `vacancy_required_documents`
  ADD PRIMARY KEY (`vacancy_id`,`document_type_id`),
  ADD KEY `fk_vrd_doctype` (`document_type_id`);

--
-- Indexes for table `vacancy_skills`
--
ALTER TABLE `vacancy_skills`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_vacancy_skill` (`vacancy_id`,`name`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `applications`
--
ALTER TABLE `applications`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `application_documents`
--
ALTER TABLE `application_documents`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `application_status_history`
--
ALTER TABLE `application_status_history`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `audit_logs`
--
ALTER TABLE `audit_logs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=77;

--
-- AUTO_INCREMENT for table `departments`
--
ALTER TABLE `departments`
  MODIFY `id` smallint(5) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `document_types`
--
ALTER TABLE `document_types`
  MODIFY `id` tinyint(3) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `email_verification_tokens`
--
ALTER TABLE `email_verification_tokens`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `interviews`
--
ALTER TABLE `interviews`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `job_vacancies`
--
ALTER TABLE `job_vacancies`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `login_events`
--
ALTER TABLE `login_events`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=48;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `profile_education`
--
ALTER TABLE `profile_education`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `profile_experience`
--
ALTER TABLE `profile_experience`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `profile_skills`
--
ALTER TABLE `profile_skills`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` tinyint(3) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `screening_evaluations`
--
ALTER TABLE `screening_evaluations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `vacancy_skills`
--
ALTER TABLE `vacancy_skills`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `applicant_profiles`
--
ALTER TABLE `applicant_profiles`
  ADD CONSTRAINT `fk_profile_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `applications`
--
ALTER TABLE `applications`
  ADD CONSTRAINT `fk_app_applicant` FOREIGN KEY (`applicant_id`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `fk_app_vacancy` FOREIGN KEY (`vacancy_id`) REFERENCES `job_vacancies` (`id`);

--
-- Constraints for table `application_assignments`
--
ALTER TABLE `application_assignments`
  ADD CONSTRAINT `fk_assign_application` FOREIGN KEY (`application_id`) REFERENCES `applications` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_assign_by` FOREIGN KEY (`assigned_by`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `fk_assign_reviewer` FOREIGN KEY (`reviewer_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `application_documents`
--
ALTER TABLE `application_documents`
  ADD CONSTRAINT `fk_doc_application` FOREIGN KEY (`application_id`) REFERENCES `applications` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_doc_type` FOREIGN KEY (`document_type_id`) REFERENCES `document_types` (`id`);

--
-- Constraints for table `application_status_history`
--
ALTER TABLE `application_status_history`
  ADD CONSTRAINT `fk_hist_application` FOREIGN KEY (`application_id`) REFERENCES `applications` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_hist_user` FOREIGN KEY (`changed_by`) REFERENCES `users` (`id`);

--
-- Constraints for table `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD CONSTRAINT `fk_audit_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `email_verification_tokens`
--
ALTER TABLE `email_verification_tokens`
  ADD CONSTRAINT `fk_evt_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `interviews`
--
ALTER TABLE `interviews`
  ADD CONSTRAINT `fk_interview_application` FOREIGN KEY (`application_id`) REFERENCES `applications` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_interview_by` FOREIGN KEY (`scheduled_by`) REFERENCES `users` (`id`);

--
-- Constraints for table `interview_panel_members`
--
ALTER TABLE `interview_panel_members`
  ADD CONSTRAINT `fk_panel_interview` FOREIGN KEY (`interview_id`) REFERENCES `interviews` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_panel_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `job_vacancies`
--
ALTER TABLE `job_vacancies`
  ADD CONSTRAINT `fk_vacancy_approved_by` FOREIGN KEY (`approved_by`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `fk_vacancy_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `fk_vacancy_department` FOREIGN KEY (`department_id`) REFERENCES `departments` (`id`);

--
-- Constraints for table `login_events`
--
ALTER TABLE `login_events`
  ADD CONSTRAINT `fk_login_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `fk_notif_application` FOREIGN KEY (`application_id`) REFERENCES `applications` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_notif_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `profile_education`
--
ALTER TABLE `profile_education`
  ADD CONSTRAINT `fk_edu_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `profile_experience`
--
ALTER TABLE `profile_experience`
  ADD CONSTRAINT `fk_exp_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `profile_skills`
--
ALTER TABLE `profile_skills`
  ADD CONSTRAINT `fk_pskill_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `screening_evaluations`
--
ALTER TABLE `screening_evaluations`
  ADD CONSTRAINT `fk_eval_application` FOREIGN KEY (`application_id`) REFERENCES `applications` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `fk_eval_user` FOREIGN KEY (`evaluator_id`) REFERENCES `users` (`id`);

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `fk_users_department` FOREIGN KEY (`department_id`) REFERENCES `departments` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `fk_users_role` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`);

--
-- Constraints for table `vacancy_required_documents`
--
ALTER TABLE `vacancy_required_documents`
  ADD CONSTRAINT `fk_vrd_doctype` FOREIGN KEY (`document_type_id`) REFERENCES `document_types` (`id`),
  ADD CONSTRAINT `fk_vrd_vacancy` FOREIGN KEY (`vacancy_id`) REFERENCES `job_vacancies` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `vacancy_skills`
--
ALTER TABLE `vacancy_skills`
  ADD CONSTRAINT `fk_vskill_vacancy` FOREIGN KEY (`vacancy_id`) REFERENCES `job_vacancies` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
