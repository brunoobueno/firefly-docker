-- --------------------------------------------------------
-- Servidor:                     127.0.0.1
-- Versão do servidor:           11.8.2-MariaDB-ubu2404 - mariadb.org binary distribution
-- OS do Servidor:               debian-linux-gnu
-- HeidiSQL Versão:              12.11.0.7065
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Copiando estrutura do banco de dados para firefly
CREATE DATABASE IF NOT EXISTS `firefly` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_uca1400_ai_ci */;
USE `firefly`;

-- Copiando estrutura para tabela firefly.2fa_tokens
CREATE TABLE IF NOT EXISTS `2fa_tokens` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(10) unsigned NOT NULL,
  `expires_at` datetime NOT NULL,
  `token` varchar(64) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `2fa_tokens_token_unique` (`token`),
  KEY `2fa_tokens_user_id_foreign` (`user_id`),
  CONSTRAINT `2fa_tokens_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.2fa_tokens: ~0 rows (aproximadamente)

-- Copiando estrutura para tabela firefly.accounts
CREATE TABLE IF NOT EXISTS `accounts` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `user_id` int(10) unsigned NOT NULL,
  `user_group_id` bigint(20) unsigned DEFAULT NULL,
  `account_type_id` int(10) unsigned NOT NULL,
  `name` varchar(1024) NOT NULL,
  `virtual_balance` decimal(32,12) DEFAULT NULL,
  `iban` varchar(255) DEFAULT NULL,
  `active` tinyint(1) NOT NULL DEFAULT 1,
  `encrypted` tinyint(1) NOT NULL DEFAULT 0,
  `order` int(10) unsigned NOT NULL DEFAULT 0,
  `native_virtual_balance` decimal(32,12) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `accounts_user_id_index` (`user_id`),
  KEY `accounts_user_group_id_index` (`user_group_id`),
  KEY `accounts_account_type_id_index` (`account_type_id`),
  CONSTRAINT `accounts_account_type_id_foreign` FOREIGN KEY (`account_type_id`) REFERENCES `account_types` (`id`) ON DELETE CASCADE,
  CONSTRAINT `accounts_to_ugi` FOREIGN KEY (`user_group_id`) REFERENCES `user_groups` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `accounts_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.accounts: ~13 rows (aproximadamente)
REPLACE INTO `accounts` (`id`, `created_at`, `updated_at`, `deleted_at`, `user_id`, `user_group_id`, `account_type_id`, `name`, `virtual_balance`, `iban`, `active`, `encrypted`, `order`, `native_virtual_balance`) VALUES
	(1, '2025-07-21 16:41:04', '2025-07-21 16:58:13', '2025-07-21 16:58:13', 1, 1, 3, 'Sicredi', 0.000000000000, NULL, 1, 0, 1, NULL),
	(2, '2025-07-21 16:41:04', '2025-07-21 16:44:46', '2025-07-21 16:44:46', 1, 1, 3, 'Conta de poupança Sicredi', 0.000000000000, NULL, 1, 0, 2, NULL),
	(3, '2025-07-21 16:41:04', '2025-07-21 16:58:37', '2025-07-21 16:58:37', 1, 1, 3, 'Dinheiro', 0.000000000000, '', 1, 0, 1, NULL),
	(4, '2025-07-21 16:46:05', '2025-07-21 16:58:18', '2025-07-21 16:58:18', 1, 1, 3, 'Banco do Brasil', NULL, NULL, 1, 0, 1, NULL),
	(5, '2025-07-21 16:46:44', '2025-07-21 16:58:22', '2025-07-21 16:58:22', 1, 1, 3, 'Iatú', NULL, NULL, 1, 0, 1, NULL),
	(6, '2025-07-21 16:47:06', '2025-07-21 16:58:27', '2025-07-21 16:58:27', 1, 1, 3, 'Nubank Rose', NULL, NULL, 1, 0, 1, NULL),
	(7, '2025-07-21 16:47:13', '2025-07-21 16:58:33', '2025-07-21 16:58:33', 1, 1, 3, 'Nubank Vagner', NULL, NULL, 1, 0, 1, NULL),
	(8, '2025-07-21 16:49:18', '2025-08-05 20:10:49', NULL, 1, 1, 2, 'Cash account', NULL, NULL, 1, 0, 0, NULL),
	(9, '2025-07-21 16:58:05', '2025-07-22 22:03:31', NULL, 1, 1, 3, 'Alquimia Indústria', NULL, NULL, 1, 0, 1, NULL),
	(10, '2025-07-21 16:58:47', '2025-07-22 22:03:31', NULL, 1, 1, 3, 'CR Clean Loja', NULL, NULL, 1, 0, 2, NULL),
	(11, '2025-07-21 16:59:30', '2025-07-22 22:03:31', NULL, 1, 1, 3, 'JVR Refrigerações', NULL, NULL, 1, 0, 3, NULL),
	(12, '2025-07-22 21:22:23', '2025-07-22 22:03:31', NULL, 1, 1, 3, 'J V DE JESUS ME - 17.003.947/0001-59', NULL, NULL, 1, 0, 4, NULL),
	(13, '2025-07-22 21:43:03', '2025-07-22 21:43:03', NULL, 1, 1, 3, 'Comercial Radiante Loja', NULL, NULL, 1, 0, 5, NULL);

-- Copiando estrutura para tabela firefly.account_balances
CREATE TABLE IF NOT EXISTS `account_balances` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `title` varchar(100) DEFAULT NULL,
  `account_id` int(10) unsigned NOT NULL,
  `transaction_currency_id` int(10) unsigned NOT NULL,
  `date` date DEFAULT NULL,
  `date_tz` varchar(50) DEFAULT NULL,
  `transaction_journal_id` int(10) unsigned DEFAULT NULL,
  `balance` decimal(32,12) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_account_currency` (`account_id`,`transaction_currency_id`,`transaction_journal_id`,`date`,`title`),
  KEY `account_balances_transaction_journal_id_foreign` (`transaction_journal_id`),
  KEY `account_balances_transaction_currency_id_foreign` (`transaction_currency_id`),
  CONSTRAINT `account_balances_account_id_foreign` FOREIGN KEY (`account_id`) REFERENCES `accounts` (`id`) ON DELETE CASCADE,
  CONSTRAINT `account_balances_transaction_currency_id_foreign` FOREIGN KEY (`transaction_currency_id`) REFERENCES `transaction_currencies` (`id`) ON DELETE CASCADE,
  CONSTRAINT `account_balances_transaction_journal_id_foreign` FOREIGN KEY (`transaction_journal_id`) REFERENCES `transaction_journals` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.account_balances: ~23 rows (aproximadamente)
REPLACE INTO `account_balances` (`id`, `created_at`, `updated_at`, `title`, `account_id`, `transaction_currency_id`, `date`, `date_tz`, `transaction_journal_id`, `balance`) VALUES
	(1, '2025-07-22 21:58:27', '2025-07-22 21:58:27', 'running_balance', 9, 13, '2025-08-04', 'America/Sao_Paulo', NULL, -545.200000000000),
	(2, '2025-07-22 21:58:27', '2025-07-22 21:58:27', 'running_balance', 8, 13, '2025-08-04', 'America/Sao_Paulo', NULL, 545.200000000000),
	(3, '2025-07-22 21:58:27', '2025-07-22 21:58:27', 'running_balance', 13, 13, '2025-08-04', 'America/Sao_Paulo', NULL, -2666.670000000000),
	(4, '2025-07-22 21:58:27', '2025-07-22 21:58:27', 'running_balance', 8, 13, '2025-08-04', 'America/Sao_Paulo', NULL, 3211.870000000000),
	(5, '2025-07-22 21:58:27', '2025-07-22 21:58:27', 'running_balance', 9, 13, '2025-08-04', 'America/Sao_Paulo', NULL, -2078.090000000000),
	(6, '2025-07-22 21:58:27', '2025-07-22 21:58:27', 'running_balance', 8, 13, '2025-08-04', 'America/Sao_Paulo', NULL, 4744.760000000000),
	(7, '2025-07-22 21:58:27', '2025-07-22 21:58:27', 'running_balance', 9, 13, '2025-08-04', 'America/Sao_Paulo', NULL, -4242.780000000000),
	(8, '2025-07-22 21:58:27', '2025-07-22 21:58:27', 'running_balance', 8, 13, '2025-08-04', 'America/Sao_Paulo', NULL, 6909.450000000000),
	(9, '2025-07-22 21:58:28', '2025-07-22 21:58:28', 'running_balance', 9, 13, '2025-08-04', 'America/Sao_Paulo', NULL, -7680.280000000000),
	(10, '2025-07-22 21:58:28', '2025-07-22 21:58:28', 'running_balance', 8, 13, '2025-08-04', 'America/Sao_Paulo', NULL, 10346.950000000000),
	(11, '2025-07-22 21:58:28', '2025-07-22 21:58:28', 'running_balance', 9, 13, '2025-08-04', 'America/Sao_Paulo', NULL, -11010.280000000000),
	(12, '2025-07-22 21:58:28', '2025-07-22 21:58:28', 'running_balance', 8, 13, '2025-08-04', 'America/Sao_Paulo', NULL, 13676.950000000000),
	(13, '2025-07-22 21:58:28', '2025-07-22 21:58:28', 'running_balance', 9, 13, '2025-08-04', 'America/Sao_Paulo', NULL, -13410.280000000000),
	(14, '2025-07-22 21:58:28', '2025-07-22 21:58:28', 'running_balance', 8, 13, '2025-08-04', 'America/Sao_Paulo', NULL, 16076.950000000000),
	(15, '2025-07-22 21:58:28', '2025-07-22 21:58:28', 'running_balance', 12, 13, '2025-08-04', 'America/Sao_Paulo', NULL, -221.920000000000),
	(16, '2025-07-22 21:58:28', '2025-07-22 21:58:28', 'running_balance', 8, 13, '2025-08-04', 'America/Sao_Paulo', NULL, 16298.870000000000),
	(17, '2025-07-22 21:58:28', '2025-07-22 21:58:28', 'running_balance', 9, 13, '2025-08-04', 'America/Sao_Paulo', NULL, -19343.620000000000),
	(18, '2025-07-22 21:58:28', '2025-07-22 21:58:28', 'running_balance', 8, 13, '2025-08-04', 'America/Sao_Paulo', NULL, 22232.210000000000),
	(19, '2025-08-04 21:10:22', '2025-08-04 21:10:22', 'running_balance', 9, 13, '2025-08-05', 'America/Sao_Paulo', NULL, -19062.690000000000),
	(20, '2025-08-04 21:10:22', '2025-08-04 21:10:22', 'running_balance', 8, 13, '2025-08-05', 'America/Sao_Paulo', NULL, 29229.580000000000),
	(21, '2025-08-04 21:19:44', '2025-08-04 21:19:44', 'running_balance', 12, 13, '2025-08-06', 'America/Sao_Paulo', NULL, -1476.800000000000),
	(22, '2025-08-04 21:19:44', '2025-08-04 21:19:44', 'running_balance', 8, 13, '2025-08-06', 'America/Sao_Paulo', NULL, 1476.800000000000),
	(23, '2025-08-04 21:36:23', '2025-08-04 21:36:23', 'running_balance', 8, 13, '2025-08-07', 'America/Sao_Paulo', NULL, 7404.150000000000),
	(24, '2025-08-04 21:36:23', '2025-08-04 21:36:23', 'running_balance', 12, 13, '2025-08-07', 'America/Sao_Paulo', NULL, -5800.590000000000);

-- Copiando estrutura para tabela firefly.account_meta
CREATE TABLE IF NOT EXISTS `account_meta` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `account_id` int(10) unsigned NOT NULL,
  `name` varchar(191) NOT NULL,
  `data` text NOT NULL,
  PRIMARY KEY (`id`),
  KEY `account_meta_account_id_index` (`account_id`),
  CONSTRAINT `account_meta_account_id_foreign` FOREIGN KEY (`account_id`) REFERENCES `accounts` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=36 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.account_meta: ~16 rows (aproximadamente)
REPLACE INTO `account_meta` (`id`, `created_at`, `updated_at`, `account_id`, `name`, `data`) VALUES
	(20, '2025-07-21 16:49:18', '2025-07-21 16:49:18', 8, 'currency_id', '"13"'),
	(21, '2025-07-21 16:58:05', '2025-07-21 16:58:05', 9, 'account_role', '"defaultAsset"'),
	(22, '2025-07-21 16:58:05', '2025-07-21 16:58:05', 9, 'currency_id', '"13"'),
	(23, '2025-07-21 16:58:05', '2025-07-21 16:58:05', 9, 'include_net_worth', '"1"'),
	(24, '2025-07-21 16:58:47', '2025-07-21 16:58:47', 10, 'account_role', '"defaultAsset"'),
	(25, '2025-07-21 16:58:47', '2025-07-21 16:58:47', 10, 'currency_id', '"13"'),
	(26, '2025-07-21 16:58:47', '2025-07-21 16:58:47', 10, 'include_net_worth', '"1"'),
	(27, '2025-07-21 16:59:30', '2025-07-21 16:59:30', 11, 'account_role', '"defaultAsset"'),
	(28, '2025-07-21 16:59:30', '2025-07-21 16:59:30', 11, 'currency_id', '"13"'),
	(29, '2025-07-21 16:59:30', '2025-07-21 16:59:30', 11, 'include_net_worth', '"1"'),
	(30, '2025-07-22 21:22:23', '2025-07-22 21:22:23', 12, 'account_role', '"defaultAsset"'),
	(31, '2025-07-22 21:22:23', '2025-07-22 21:22:23', 12, 'currency_id', '"13"'),
	(32, '2025-07-22 21:22:23', '2025-07-22 21:22:23', 12, 'include_net_worth', '"1"'),
	(33, '2025-07-22 21:43:03', '2025-07-22 21:43:03', 13, 'account_role', '"defaultAsset"'),
	(34, '2025-07-22 21:43:03', '2025-07-22 21:43:03', 13, 'currency_id', '"13"'),
	(35, '2025-07-22 21:43:03', '2025-07-22 21:43:03', 13, 'include_net_worth', '"1"');

-- Copiando estrutura para tabela firefly.account_piggy_bank
CREATE TABLE IF NOT EXISTS `account_piggy_bank` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `account_id` int(10) unsigned NOT NULL,
  `piggy_bank_id` int(10) unsigned NOT NULL,
  `current_amount` decimal(32,12) NOT NULL DEFAULT 0.000000000000,
  `native_current_amount` decimal(32,12) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_piggy_save` (`account_id`,`piggy_bank_id`),
  KEY `account_piggy_bank_piggy_bank_id_foreign` (`piggy_bank_id`),
  CONSTRAINT `account_piggy_bank_account_id_foreign` FOREIGN KEY (`account_id`) REFERENCES `accounts` (`id`) ON DELETE CASCADE,
  CONSTRAINT `account_piggy_bank_piggy_bank_id_foreign` FOREIGN KEY (`piggy_bank_id`) REFERENCES `piggy_banks` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.account_piggy_bank: ~0 rows (aproximadamente)

-- Copiando estrutura para tabela firefly.account_types
CREATE TABLE IF NOT EXISTS `account_types` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `type` varchar(50) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `account_types_type_unique` (`type`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.account_types: ~13 rows (aproximadamente)
REPLACE INTO `account_types` (`id`, `created_at`, `updated_at`, `type`) VALUES
	(1, '2025-07-21 16:36:09', '2025-07-21 16:36:09', 'Default account'),
	(2, '2025-07-21 16:36:09', '2025-07-21 16:36:09', 'Cash account'),
	(3, '2025-07-21 16:36:09', '2025-07-21 16:36:09', 'Asset account'),
	(4, '2025-07-21 16:36:09', '2025-07-21 16:36:09', 'Expense account'),
	(5, '2025-07-21 16:36:09', '2025-07-21 16:36:09', 'Revenue account'),
	(6, '2025-07-21 16:36:09', '2025-07-21 16:36:09', 'Initial balance account'),
	(7, '2025-07-21 16:36:09', '2025-07-21 16:36:09', 'Beneficiary account'),
	(8, '2025-07-21 16:36:09', '2025-07-21 16:36:09', 'Import account'),
	(9, '2025-07-21 16:36:09', '2025-07-21 16:36:09', 'Loan'),
	(10, '2025-07-21 16:36:09', '2025-07-21 16:36:09', 'Reconciliation account'),
	(11, '2025-07-21 16:36:09', '2025-07-21 16:36:09', 'Debt'),
	(12, '2025-07-21 16:36:09', '2025-07-21 16:36:09', 'Mortgage'),
	(13, '2025-07-21 16:36:09', '2025-07-21 16:36:09', 'Liability credit account');

-- Copiando estrutura para tabela firefly.attachments
CREATE TABLE IF NOT EXISTS `attachments` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `user_id` int(10) unsigned NOT NULL,
  `user_group_id` bigint(20) unsigned DEFAULT NULL,
  `attachable_id` int(10) unsigned NOT NULL,
  `attachable_type` varchar(255) NOT NULL,
  `md5` varchar(128) NOT NULL,
  `filename` varchar(1024) NOT NULL,
  `title` varchar(1024) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `mime` varchar(1024) NOT NULL,
  `size` int(10) unsigned NOT NULL,
  `uploaded` tinyint(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`id`),
  KEY `attachments_user_id_foreign` (`user_id`),
  KEY `attachments_to_ugi` (`user_group_id`),
  CONSTRAINT `attachments_to_ugi` FOREIGN KEY (`user_group_id`) REFERENCES `user_groups` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `attachments_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.attachments: ~0 rows (aproximadamente)

-- Copiando estrutura para tabela firefly.audit_log_entries
CREATE TABLE IF NOT EXISTS `audit_log_entries` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `auditable_id` int(10) unsigned NOT NULL,
  `auditable_type` varchar(191) NOT NULL,
  `changer_id` int(10) unsigned NOT NULL,
  `changer_type` varchar(191) NOT NULL,
  `action` varchar(255) NOT NULL,
  `before` text DEFAULT NULL,
  `after` text DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.audit_log_entries: ~9 rows (aproximadamente)
REPLACE INTO `audit_log_entries` (`id`, `created_at`, `updated_at`, `deleted_at`, `auditable_id`, `auditable_type`, `changer_id`, `changer_type`, `action`, `before`, `after`) VALUES
	(1, '2025-07-22 21:58:27', '2025-07-22 21:58:27', NULL, 9, 'FireflyIII\\Models\\TransactionJournal', 1, 'FireflyIII\\User', 'update_date', '"2025-07-22T21:44:00-03:00"', '"2025-08-04T00:00:00-03:00"'),
	(2, '2025-07-22 21:58:27', '2025-07-22 21:58:27', NULL, 8, 'FireflyIII\\Models\\TransactionJournal', 1, 'FireflyIII\\User', 'update_date', '"2025-07-22T21:41:00-03:00"', '"2025-08-04T00:00:00-03:00"'),
	(3, '2025-07-22 21:58:27', '2025-07-22 21:58:27', NULL, 7, 'FireflyIII\\Models\\TransactionJournal', 1, 'FireflyIII\\User', 'update_date', '"2025-07-22T21:37:00-03:00"', '"2025-08-04T00:00:00-03:00"'),
	(4, '2025-07-22 21:58:27', '2025-07-22 21:58:27', NULL, 6, 'FireflyIII\\Models\\TransactionJournal', 1, 'FireflyIII\\User', 'update_date', '"2025-07-22T21:34:00-03:00"', '"2025-08-04T00:00:00-03:00"'),
	(5, '2025-07-22 21:58:28', '2025-07-22 21:58:28', NULL, 5, 'FireflyIII\\Models\\TransactionJournal', 1, 'FireflyIII\\User', 'update_date', '"2025-07-22T21:32:00-03:00"', '"2025-08-04T00:00:00-03:00"'),
	(6, '2025-07-22 21:58:28', '2025-07-22 21:58:28', NULL, 4, 'FireflyIII\\Models\\TransactionJournal', 1, 'FireflyIII\\User', 'update_date', '"2025-07-22T21:29:00-03:00"', '"2025-08-04T00:00:00-03:00"'),
	(7, '2025-07-22 21:58:28', '2025-08-04 21:10:22', '2025-08-04 21:10:22', 3, 'FireflyIII\\Models\\TransactionJournal', 1, 'FireflyIII\\User', 'update_date', '"2025-07-22T21:24:00-03:00"', '"2025-08-04T00:00:00-03:00"'),
	(8, '2025-07-22 21:58:28', '2025-07-22 21:58:28', NULL, 2, 'FireflyIII\\Models\\TransactionJournal', 1, 'FireflyIII\\User', 'update_date', '"2025-07-22T21:16:00-03:00"', '"2025-08-04T00:00:00-03:00"'),
	(9, '2025-07-22 21:58:28', '2025-07-22 21:58:28', NULL, 1, 'FireflyIII\\Models\\TransactionJournal', 1, 'FireflyIII\\User', 'update_date', '"2025-07-21T16:53:00-03:00"', '"2025-08-04T00:00:00-03:00"');

-- Copiando estrutura para tabela firefly.auto_budgets
CREATE TABLE IF NOT EXISTS `auto_budgets` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `budget_id` int(10) unsigned NOT NULL,
  `transaction_currency_id` int(10) unsigned NOT NULL,
  `auto_budget_type` tinyint(3) unsigned NOT NULL DEFAULT 1,
  `amount` decimal(32,12) NOT NULL,
  `period` varchar(50) NOT NULL,
  `native_amount` decimal(32,12) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `auto_budgets_transaction_currency_id_foreign` (`transaction_currency_id`),
  KEY `auto_budgets_budget_id_foreign` (`budget_id`),
  CONSTRAINT `auto_budgets_budget_id_foreign` FOREIGN KEY (`budget_id`) REFERENCES `budgets` (`id`) ON DELETE CASCADE,
  CONSTRAINT `auto_budgets_transaction_currency_id_foreign` FOREIGN KEY (`transaction_currency_id`) REFERENCES `transaction_currencies` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.auto_budgets: ~0 rows (aproximadamente)

-- Copiando estrutura para tabela firefly.available_budgets
CREATE TABLE IF NOT EXISTS `available_budgets` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `user_id` int(10) unsigned NOT NULL,
  `user_group_id` bigint(20) unsigned DEFAULT NULL,
  `transaction_currency_id` int(10) unsigned NOT NULL,
  `amount` decimal(32,12) NOT NULL,
  `start_date` date NOT NULL,
  `start_date_tz` varchar(50) DEFAULT NULL,
  `end_date` date NOT NULL,
  `end_date_tz` varchar(50) DEFAULT NULL,
  `native_amount` decimal(32,12) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `available_budgets_transaction_currency_id_foreign` (`transaction_currency_id`),
  KEY `available_budgets_user_id_foreign` (`user_id`),
  KEY `available_budgets_to_ugi` (`user_group_id`),
  CONSTRAINT `available_budgets_to_ugi` FOREIGN KEY (`user_group_id`) REFERENCES `user_groups` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `available_budgets_transaction_currency_id_foreign` FOREIGN KEY (`transaction_currency_id`) REFERENCES `transaction_currencies` (`id`) ON DELETE CASCADE,
  CONSTRAINT `available_budgets_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.available_budgets: ~0 rows (aproximadamente)

-- Copiando estrutura para tabela firefly.bills
CREATE TABLE IF NOT EXISTS `bills` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `user_id` int(10) unsigned NOT NULL,
  `user_group_id` bigint(20) unsigned DEFAULT NULL,
  `transaction_currency_id` int(10) unsigned DEFAULT NULL,
  `name` varchar(1024) NOT NULL,
  `match` varchar(1024) NOT NULL,
  `amount_min` decimal(32,12) NOT NULL,
  `amount_max` decimal(32,12) NOT NULL,
  `date` date NOT NULL,
  `date_tz` varchar(50) DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `end_date_tz` varchar(50) DEFAULT NULL,
  `extension_date` date DEFAULT NULL,
  `extension_date_tz` varchar(50) DEFAULT NULL,
  `repeat_freq` varchar(30) NOT NULL,
  `skip` smallint(5) unsigned NOT NULL DEFAULT 0,
  `automatch` tinyint(1) NOT NULL DEFAULT 1,
  `active` tinyint(1) NOT NULL DEFAULT 1,
  `name_encrypted` tinyint(1) NOT NULL DEFAULT 0,
  `match_encrypted` tinyint(1) NOT NULL DEFAULT 0,
  `order` int(10) unsigned NOT NULL DEFAULT 0,
  `native_amount_min` decimal(32,12) DEFAULT NULL,
  `native_amount_max` decimal(32,12) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `bills_user_id_foreign` (`user_id`),
  KEY `bills_transaction_currency_id_foreign` (`transaction_currency_id`),
  KEY `bills_to_ugi` (`user_group_id`),
  CONSTRAINT `bills_to_ugi` FOREIGN KEY (`user_group_id`) REFERENCES `user_groups` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `bills_transaction_currency_id_foreign` FOREIGN KEY (`transaction_currency_id`) REFERENCES `transaction_currencies` (`id`) ON DELETE SET NULL,
  CONSTRAINT `bills_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.bills: ~0 rows (aproximadamente)

-- Copiando estrutura para tabela firefly.budgets
CREATE TABLE IF NOT EXISTS `budgets` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `user_id` int(10) unsigned NOT NULL,
  `user_group_id` bigint(20) unsigned DEFAULT NULL,
  `name` varchar(1024) NOT NULL,
  `active` tinyint(1) NOT NULL DEFAULT 1,
  `encrypted` tinyint(1) NOT NULL DEFAULT 0,
  `order` mediumint(8) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `budgets_user_id_index` (`user_id`),
  KEY `budgets_user_group_id_index` (`user_group_id`),
  CONSTRAINT `budgets_to_ugi` FOREIGN KEY (`user_group_id`) REFERENCES `user_groups` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `budgets_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.budgets: ~0 rows (aproximadamente)

-- Copiando estrutura para tabela firefly.budget_limits
CREATE TABLE IF NOT EXISTS `budget_limits` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `budget_id` int(10) unsigned NOT NULL,
  `transaction_currency_id` int(10) unsigned DEFAULT NULL,
  `start_date` date NOT NULL,
  `start_date_tz` varchar(50) DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `end_date_tz` varchar(50) DEFAULT NULL,
  `amount` decimal(32,12) NOT NULL,
  `period` varchar(12) DEFAULT NULL,
  `generated` tinyint(1) NOT NULL DEFAULT 0,
  `native_amount` decimal(32,12) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `budget_limits_budget_id_foreign` (`budget_id`),
  KEY `budget_limits_transaction_currency_id_foreign` (`transaction_currency_id`),
  CONSTRAINT `budget_limits_budget_id_foreign` FOREIGN KEY (`budget_id`) REFERENCES `budgets` (`id`) ON DELETE CASCADE,
  CONSTRAINT `budget_limits_transaction_currency_id_foreign` FOREIGN KEY (`transaction_currency_id`) REFERENCES `transaction_currencies` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.budget_limits: ~0 rows (aproximadamente)

-- Copiando estrutura para tabela firefly.budget_transaction
CREATE TABLE IF NOT EXISTS `budget_transaction` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `budget_id` int(10) unsigned NOT NULL,
  `transaction_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `budget_transaction_budget_id_foreign` (`budget_id`),
  KEY `budget_transaction_transaction_id_foreign` (`transaction_id`),
  CONSTRAINT `budget_transaction_budget_id_foreign` FOREIGN KEY (`budget_id`) REFERENCES `budgets` (`id`) ON DELETE CASCADE,
  CONSTRAINT `budget_transaction_transaction_id_foreign` FOREIGN KEY (`transaction_id`) REFERENCES `transactions` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.budget_transaction: ~0 rows (aproximadamente)

-- Copiando estrutura para tabela firefly.budget_transaction_journal
CREATE TABLE IF NOT EXISTS `budget_transaction_journal` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `budget_id` int(10) unsigned NOT NULL,
  `budget_limit_id` int(10) unsigned DEFAULT NULL,
  `transaction_journal_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `budget_transaction_journal_budget_id_foreign` (`budget_id`),
  KEY `budget_transaction_journal_transaction_journal_id_foreign` (`transaction_journal_id`),
  KEY `budget_id_foreign` (`budget_limit_id`),
  CONSTRAINT `budget_id_foreign` FOREIGN KEY (`budget_limit_id`) REFERENCES `budget_limits` (`id`) ON DELETE SET NULL,
  CONSTRAINT `budget_transaction_journal_budget_id_foreign` FOREIGN KEY (`budget_id`) REFERENCES `budgets` (`id`) ON DELETE CASCADE,
  CONSTRAINT `budget_transaction_journal_transaction_journal_id_foreign` FOREIGN KEY (`transaction_journal_id`) REFERENCES `transaction_journals` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.budget_transaction_journal: ~0 rows (aproximadamente)

-- Copiando estrutura para tabela firefly.categories
CREATE TABLE IF NOT EXISTS `categories` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `user_id` int(10) unsigned NOT NULL,
  `user_group_id` bigint(20) unsigned DEFAULT NULL,
  `name` varchar(1024) NOT NULL,
  `encrypted` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `categories_user_id_index` (`user_id`),
  KEY `categories_user_group_id_index` (`user_group_id`),
  CONSTRAINT `categories_to_ugi` FOREIGN KEY (`user_group_id`) REFERENCES `user_groups` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `categories_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.categories: ~2 rows (aproximadamente)
REPLACE INTO `categories` (`id`, `created_at`, `updated_at`, `deleted_at`, `user_id`, `user_group_id`, `name`, `encrypted`) VALUES
	(1, '2025-07-21 16:48:22', '2025-07-21 16:48:22', NULL, 1, 1, 'Boletos', 0),
	(2, '2025-07-21 16:48:31', '2025-07-21 16:48:31', NULL, 1, 1, 'Pró-Labore', 0),
	(3, '2025-07-22 21:26:16', '2025-07-22 21:26:16', NULL, 1, 1, 'CHEQUE', 0);

-- Copiando estrutura para tabela firefly.category_transaction
CREATE TABLE IF NOT EXISTS `category_transaction` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `category_id` int(10) unsigned NOT NULL,
  `transaction_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `category_transaction_category_id_foreign` (`category_id`),
  KEY `category_transaction_transaction_id_foreign` (`transaction_id`),
  CONSTRAINT `category_transaction_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE,
  CONSTRAINT `category_transaction_transaction_id_foreign` FOREIGN KEY (`transaction_id`) REFERENCES `transactions` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.category_transaction: ~0 rows (aproximadamente)

-- Copiando estrutura para tabela firefly.category_transaction_journal
CREATE TABLE IF NOT EXISTS `category_transaction_journal` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `category_id` int(10) unsigned NOT NULL,
  `transaction_journal_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `category_transaction_journal_category_id_foreign` (`category_id`),
  KEY `category_transaction_journal_transaction_journal_id_index` (`transaction_journal_id`),
  CONSTRAINT `category_transaction_journal_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE CASCADE,
  CONSTRAINT `category_transaction_journal_transaction_journal_id_foreign` FOREIGN KEY (`transaction_journal_id`) REFERENCES `transaction_journals` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.category_transaction_journal: ~18 rows (aproximadamente)
REPLACE INTO `category_transaction_journal` (`id`, `category_id`, `transaction_journal_id`) VALUES
	(1, 1, 1),
	(2, 1, 2),
	(4, 1, 4),
	(5, 1, 5),
	(6, 1, 6),
	(7, 1, 7),
	(8, 1, 8),
	(9, 1, 9),
	(10, 3, 10),
	(11, 3, 11),
	(12, 3, 12),
	(13, 3, 13),
	(14, 3, 16),
	(15, 3, 14),
	(16, 1, 17),
	(17, 1, 18),
	(18, 1, 19),
	(19, 1, 20),
	(20, 1, 21);

-- Copiando estrutura para tabela firefly.configuration
CREATE TABLE IF NOT EXISTS `configuration` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `name` varchar(50) NOT NULL,
  `data` text NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=50 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.configuration: ~45 rows (aproximadamente)
REPLACE INTO `configuration` (`id`, `created_at`, `updated_at`, `deleted_at`, `name`, `data`) VALUES
	(1, '2025-07-21 16:36:09', '2025-07-21 16:36:10', NULL, 'db_version', '26'),
	(2, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, 'is_decrypted_accounts', 'true'),
	(3, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, 'is_decrypted_attachments', 'true'),
	(4, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, 'is_decrypted_bills', 'true'),
	(5, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, 'is_decrypted_budgets', 'true'),
	(6, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, 'is_decrypted_categories', 'true'),
	(7, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, 'is_decrypted_piggy_banks', 'true'),
	(8, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, 'is_decrypted_preferences', 'true'),
	(9, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, 'is_decrypted_tags', 'true'),
	(10, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, 'is_decrypted_transaction_journals', 'true'),
	(11, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, 'is_decrypted_transactions', 'true'),
	(12, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, 'is_decrypted_journal_links', 'true'),
	(13, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, '480_transaction_identifier', 'true'),
	(14, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, '480_migrated_to_groups', 'true'),
	(15, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, '480_account_currencies', 'true'),
	(16, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, '480_transfer_currencies', 'true'),
	(17, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, '480_other_currencies', 'true'),
	(18, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, '480_migrate_notes', 'true'),
	(19, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, '480_migrate_attachments', 'true'),
	(20, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, '480_bills_to_rules', 'true'),
	(21, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, '480_bl_currency', 'true'),
	(22, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, '480_cc_liabilities', 'true'),
	(23, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, '480_back_to_journals', 'true'),
	(24, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, '480_rename_account_meta', 'true'),
	(25, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, '481_migrate_recurrence_meta', 'true'),
	(26, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, '500_migrate_tag_locations', 'true'),
	(27, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, '560_upgrade_liabilities', 'true'),
	(28, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, '600_upgrade_liabilities', 'true'),
	(29, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, '550_budget_limit_periods', 'true'),
	(30, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, '610_migrate_rule_actions', 'true'),
	(31, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, '610_correct_balances', 'false'),
	(32, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, '610_upgrade_currency_prefs', 'true'),
	(33, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, '620_make_multi_piggies', 'true'),
	(34, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, '620_native_amounts', 'true'),
	(35, '2025-07-21 16:36:10', '2025-07-21 16:36:10', NULL, 'oauth_private_key', '"eyJpdiI6Ijd1U1dvRm1NNXVaSVNIL2lONW9SRFE9PSIsInZhbHVlIjoiTU5SdEgwZWprcU43azQ0UnV1V1F3Zk8zdjEvQ1llMTdXOGtmbWNtUGZGNFoveEZ3TkI5ajh3N2FYSjhHTjIxNjZYUmdIV1E2NnQzK1FTZDR5WnpzSEJ1RVgxUjQwUjBNZ1dSMzQ1dXU0dWlGV2pzTVpxMmk5WEtJRGJzMkVlOExmdmlDaE9UY3hINzZhOEVCNEcyNDNGRTdXZ01wU3Y1UGdLVkc1aElIb1J2KzFHRTBkQmcrVDIvbFZKSkNjVFVZYVJ4Mk9CaytHa3o5NFVQanZiUUxHZGxWL1RzZDJCc3lOOWlhUHRzTVpMeHlaNDdERHlRNVdvTVZSaWhBSDVyeS9hZUk5NzJYWVlnSkFMV1doVm96c005VlJPTW1qTVoyMTB3OU9qd2ZtejFVSzZrb0FsdmEvV2VqK0EyZWRONHlPeUlJZ2lpblk1SVNDSzdwYnpDTWpuamg5RTIzekp5ZXVCQnJkY01lcmJ3NXhHQVhPanBVdmhwMFVmUXhnbXBnckJWR2xNMmJKZ3JVbEdEOTh5WVBRTkdDNTZJeW5SRndCcjRVaW9vTFQxL1ZWU00vUEUxU29mck9WSjdGK3F2VGxka2FMbWw5MU5JWUlJUTN5OHU5S1FCM1hXWHVHVjRiZEpYaTNXS2NPeFBKN3kxNmJxN1o2YjYySnVCQ0xYVHpvMkVtUWVuenJ5VGdNV3ZDVS9LWWtpTXhNaDBsS0hyWFNWUjcrSldwaDZuaURUbytMZXlZQjNkbkFxWTBpSVhvUmc5MC9mUnlxYXJrRkxUOXlJOENrVFQ5ZmZLSEhRdWF5T20vaG4zVzB6S3JwR0NTbEdtUm01YUJ6WmRCNGgyajdLakdVaTRhMFhJRitRS2tyUHZLUFZzQVdLc1JIV2U3TzFOemQ5MjJCQzBmdXRaa2ZpREt6Z2c0TmlPNUZoWmhhMVhvZS9KcmtSdE4rVCtZSURFVVlGaDQ5NXRGMVRCQ0l5QTd3alBVVHVwTDVuVVV1YzNlbm5nNklDZzZCeS81QkRQeTAyeHpLRDdxQ1lkU3VyT2VpUk4wWkhwS1R4bWpmMk4ra2l3dXVlbzNMYmtZVGRWWXV1UU4waTZ5eXk3MWQ3UFpwc0Naem1JNkd6UUtrZjRPV3prK0MyeGE5VmtWbDMzdFhTWHJrcFFnSHdLMmN5bUVxeC9VSjJJVTlDQ2RwaW94MHNGaUtDODdCUTVDa08zYjc1ZEZlQS8vSU9RaGsyajdNUDBFcVYrbVdoekVDZk56dzNsZ0ZVRXpYSXp0ZWI3d25GZ3poV2pOQlMyZWQxRnNKQmJXb280TWxlVERIVlJZaHB4UVlzZWMrUkUzYlFKaDNHRklVK0lCV0hRbTFZblN5c3lSLzQ5VW92cU0yYXppOE5TZmxtN1FVUmV2SGU3M1N0UGVBdjI3ek9WUjZtdEt0WlpRcFdNbGppS0J5Ni9ybDkwQ2UzODdLUHNxbU96ditvSTBiUGxXazl1bWFDTURDWDA4Ly84T1FuY01UM3BUTGFKTXNIa1pXWVJFc2FFRFprNkthdDROdExBUUFqK2N5bXJabTgwb1p5bU9IeTErd2ljUDhHWjBzN0VBbEwrRkRSbzZCQk9EQU5OcW1uUVZYOC93ZFY2c3FyR3NQUmVUOEVnaytaRTFFaFdzSDl1TU5hbGJtTUVGdHBoekp2bmlVcWJIb1lwUnM5WUpNNW93RnBEbElxblQ0b1FjMmVPa3EyRGJsTlFCMjlGeFFCWTM4R081c3c2N1YreWkwYlBSSXBWSlljcmdWRzh1NUhBbE14WVZFWmJ0VEMwUWdIV0M1enlFa2tHODFwMUE5MU8xRmMwL2ZGTEtMaVhSR3JGYVhGaExNTlU5SlJiTlIzVHdmYUwxYUxWcExjTkhGZ1VNTTNSQkh1dzg0ZlZkaHJZeHhtRmRDMlk3MEdyRUtjTWhYblNZdlNhOUJyTlNjRFdoMkxIdm04QXNDVkVHbk9STlN3TW1weE10dVdPL1ZvalNXZnBQVTRDNW12cUJQdC9FUkZ5SXY5TU85UHZnVU8rNG5qYnF3dFcvb050cTF1Y1lvb3JFdEhvQXlhSnQ0RGd6Y21KWHNqU1g1VXdFTXRtdmRiQjI1T0FETW5weGJsaWQxRklod3BZUG9UWDhFSm13OGFyL3Y5dktvaTVUS3FNTFUxRS9MUE5YSDJWbDkxL1daaTRvTFpLZ0xTNlpKREZiSHpKSTZuUHNnRVFOdzFmNjczUW9pOUtIVVZrOTR5bnh1VjNjOFBHblRQaDRXMytLd0RKVlRrTmk0TU85bkpXOXA1NHRGd0IzbEdaOGxqMElIV3ZVSFFmZU5xRyt5MTBzbjdZT21hLzJLQTdJQi9rSkM1c082dTJDMzdGbHFjOG1SbTJsUmFnamVQN3l3UFlUVmZpK1V6K0Q1Vi9ZMHRaS0hQdVM3YnQ5K0gyL3NxSWJ2QVc4MEtTdlFWOGVqUlFoeW5tanZpSWY2dkJaQ2RVMmF5RG9vVENyT1ZsditJOGVvbFk1VTJqUm9mVDlTb2Z1YVFRcVpRTWZFRllzTWdtWlZmU1JpWDBpcmQ4bzZFbFBsbWZyOGUreHZwekpvc21WeVcxZXpNR2RSWmVrZ1lEOE12NDl2ZjkvZms5QzI4Z2pRRlc1dDR2b0VkOWxmQlBENnpkYkZnU2FCT0IvTDFpVEozUDU1NElyV1NFUTBGRkc1ZE4xVmE2eThEMUhxWVBQd0NrS2VLeW8yWElheUpEWHNBNk4ydVlmdFlnbmtQVkFjdW80ZG5mVm5jclNHUjdFeTJnVjFvcEsyanV0OXJYSXFSWW14ZmNRdlg3RkJURFUyaUkxWUVrRDFVWFBQd0V4ZDRNMEJzaE55UGFxRXYxdmF6WmxpbDhwZHVnbmJlZnBwcjVCakZ1bCtVNFdHemxjdmFncWc4T1ZyR0NvWGE5K2NUN25taS9XWXhmV0NoSEd0RW9JbTVDVExqdnNLNC9pUUhZRXcvQVlQMUR5cUJSRkpzSExydGZGVVVDb2c2Nnl0dWJlUVBBME1sTXFncm42N3dBZ0kxM1pmTXJ0MmdMRnJKWmNPalhjK1hwYndvdVpUeG52RlNha0VDbUtMcC9pdDl4ZlQrRkN4V2JCa0xSK1QrOWZHTUllZUVJVFI3Vkk3T3ZDMFNoaEE4ZkN2Qk8rMkxoaUN2RzQ4cGVVSDBmMU0vWllxR2xsTTZtZ1VHOFR2YTN5a1ZGV1ZCRkJMbWJJbHJvcTZPZis1ZDBaazFBNWRMZkdvbkgrYk1GOXRiUEFsN0lXclgyUlI3VDNINVBLZGczbG0ydjV2VkZiVy9HQzJ1SUFDK0FMQUVIY0ZMUC91eFdTZTFQcVJUWFJBVWk3d0lXWXJqUWo2WWMrUlNkNEUyMk85Q2VYckZwaTJSdWdRWFUvK1JPUllJaVRPVlFqVXg0c3lVa2ZWTEh3cDd5ODhtRi9RdWhmTzZhWm9aOW0yNTdWazVEbEtFL0tpTzh1L0h4dGJ3VG82RkxiZzBjV0lsREl4OGRvWnpkMW9uRjUyUkZwakhUNmJHWmZTWHZFeTFqSmVmRjIrV1RMcXIxNGZXQ3pDL2hVc0VYT2pUOUtxTGlPd3Vady94UGQyeVBkNXltaVBLZ3AzQ01HUVdNWjRoMXlJTk1BeUJES0p5bzAzVEE2eUM0MHNtN3BQZSt3UTlEYWlFQUhFQ2VwNVcrb1FjTUZaTi8wangrZkhlNncrS1JiWlovUWRBUy9OTmxRc2dtUjFzb1ZwcmVtOElnL0V0K3R6a0t5VnRqQWlGNERUOVNiSHpMV1BCVzNvdTNJWXA5czdJbWRkeVh5WDZKTWhXS2ZpQm84Y3p6Z2N2aVpVeDNGR3oyeE9pN1JKd1lEY1g3eVJJc3ZqMVh0Y2k0OG9CQVFWeExhcWtzTlhMWXlpallUSS9vSFU1c0VNTStiZkxDNm01ZEthN3M5VVRPQmVoTUtOMmZ3RmhIN1pPdHFmcnAxOTAraHBNVmJOa1o3Yk8zWjNUK1hHblhWZkZuVkVERW9nK21hZnVzTEV0RXBOaGRtVS94SWdXV1djdHQ0aFZIc3UxODJic3NzZVRPL2FaNElXb3hPcklhMXViTkJXMTIwWHJmQXExVHVXS2YrZ2dqRHRSMm1mNU85QXNLZUtHdlprNTloc05xUlV5bzIvaE1EWHdGTTdBVWxLVlNBWUszcEtaUnlTaEtWaEx1UWVkeGVQcDZWb0dYTzlwd1I5MHFlT2RiZkNINXFRV0krK1U4MmlGVFkvYmdsRFREdEtJNUxpNXBDajZGVVNUcmVjcVJ3cURCUTNDT0NRdktBSG8rc0pzYVB3NTlJV0I5RHhTZWtTVitwc0JMWUdLWlQzZXZSUkJXOG9mRi81MHVoWlN4Z3piS05oalVuRkhBdFZxM3NZRmVrQkJmR2NZd3FrS3plbDh5YlkvSEVFNENVa0NZUTYxYzlIMVdzRTFEOTZuclE3U0FPdDFhcFNCRkI0dTFrcHVkREdremdjQXQ3MDB1QTk1MHBCenc4QUpMVkRNVzlrcWhvcFZFQ2xmeWtlbU5JcG04eVRPVFp0WnpSanBLRXhLa1poc0FuT2NWNVlBeWRyanl2M1NsdVE3UjJhNjIyNUNEdzhLRUJPb2hlSUprdVlxY094eWlneldTWENyNzdYUG1sM2syd1NydjBPMk9QVGFkZGtqVENXWDZBUU5nYVYyd3IvYnkxTjJ6Umh5TVgvRFYxYXNzU1FUMGVDWVFNTnUxQ1IrMzBJcHh1a2tFVGFYWDFpRTRqWVdRVHYrN2x4N20ybUZJMnFrRkVvMDByQnNTQXRzblBpcjBkYnNQd2RFS0xxakwrcXp6d3ZCdVk1SC9obnkvTnBINzRSMGN0RjhnMGc0Q1dWQStjOTZkTTdpMG5Sa2dkUVB6SWlZK2tudlRtUEhoa1VqYkpRMGZFNW1XNlEwM0JxSVVLaFFrLy84WmN4cVJlSy9xM0JOK3RDTkpmMUtvckJxcjdUK3krcGNkMmhnOVYyQmN6bzNrcnBxeVRvNmpubjdZczliZXJhd2szcVFtQUxpK2xOZUtWOUxyNlpQQkJLamF5eVBpMC9VSHRCWGJxdFgyWG1vdU4xNUVZZHpzeDdzYncrRHFXckpJbGRyY0VlRUM0elduSWR6NE1JN0c2NmRDSlExUnhGWVdGZVdUMnBhYkNhVTY1NmkrWjU5NnU3V0FJelNJei9EMjVyRmZWbWNUYmg4YnpwMHNDWkVWVDV1YkI2dlZ5ZHN6dCtSOGRJZ2N2eUw2VURoZ25qMjZ4MThGRm8wbHVaV2NrRFJPZ1V1Rkt4TW5OVlJlS3pjSzR4cFBmOWtXTVFHOTFxai9PeVFKMnVFcytmOWVIdDNLdGxBZFpnNTFSSmpXai9qM1JDUWFSZ0x2WjBnOWZPNlFZOVNsSGV1Tm1rcXJJdVhzcHg3U1g4cEEwMkY0MFNYNDk1cHJDbzhVWXBnMHAyVTFsbkRINXR1VjVJMHhEZUE3bnNqcUlESzAreVUzKzhPSGcvRUR3MVpKamFGMGQ4RTNYdFl2eHdvbENmNnc5L0tSNlJ4clVsMEVqL1F5MVVsSFJQRDFKRThVRWNJNk9QY244bm82Y0dNVEJIRW5YOXBLKzkvZWQ0ampFd1VnVVBic0hwakNnUUQybTVxaVQzL1NNRVpRYVp3ZUxLVG8vd0Y2NWNoS01HTE9waFhSejZQdUZlTXVSN0dCMVZZZHRFMHdSWEFOamRmYjk0aS9DYlFZVkRub1JSb2ZWN3VKZkxPL29GSW8wS0RZQ2pzblBHZW9kS092cFBEa1B3YXgwR05FSjR2aHhtcUVGbEVCbk9hUWRLV1gvelBDQ2NyVW1rSGoyUHJtbDJOVkZ0M1QrRi9MdXA5eWJoNUxzVkNFdGczeFVTWFB5ZUlOOVNZYz0iLCJtYWMiOiI5MzJmNTdlYjVmMTEwYmM1OGExZjY4NGE5MDNjOTk4Yzg3ZjA4MGIxNzgwNmNmNTIyZmNjMjQ5OTgxNWE0MmFjIiwidGFnIjoiIn0="'),
	(36, '2025-07-21 16:36:10', '2025-07-21 16:36:10', NULL, 'oauth_public_key', '"eyJpdiI6IlRCWmJveGlhSlh3ZEVCdFpqbjV5aVE9PSIsInZhbHVlIjoiSEZWWHRkZ0NOcFVXNnhTSTd5OURBVzh4bVBleWUwL0VpekZtaU5RN3BKYUJHZ3pTbVFvamc4K1M0dmk1VGwwY09kNXhHbHJsUC9kTmVKWUx1eXhQeWRnT2ZXUVB5aitGMnUxdFgwU0x6WlpzVFNOQUpreHZFdUIvVzhXU0tmT3ZNc0RQZUdOLzFhZ1h2bXRHUkNTc0ZtYUtXYmRLNFZUdXpKQUNock1rVlZBdzdoeFlJYU5tVlg3Y0hhSnNJVEtOcFZLMEVLMWpEWW94VnJCaXk0TzlvQkdNalBacmVrOEZvVVFySTRaSnYreHRhVzAzcmdiNnBBYzhtL1JyaGpwTnNSWXVRc2NQVDU0dFJJYzNuT3prZG1CQ2w1bkE2bDNIL3l5aGkrYlJ3WXVQK2hyM0JoelZjVDZRbkVOQjAwL1hOak41SXdRaDlGWU1SMHlQNFBPRnpNalZPT01jbUdEU2VneGg3SEpJWWdBTUdDeTdNRkNYa1JMRWF2eFV6WmZKODVSekNlRDh6eVJpUExWbFdoMUZkTncxbWU3TzJJOXlTK2M1TktuN1pIRXFiSFhQYXlyNTNmMlRVVDUxVkNOdjlYNFR2TmJSRm1KbDVKN2pVempielVUN1U1cGtzcW1CeTBaWFpVSFdiUUdrQmhOTUdqZG9ObnRyczAzK2NLcWFaNjhrK0tXNU81YklhM3NYckRyQzlCT1JQN2plQTFCM2FhMmZhdEhhYzhhWXk1cGtJMldiMjRSblluWm1XL1pKQ3AxWU5mZWw3ZWJqbUJ4VkZhZ0ZWRVY0ek9VNHdEVWZxMzFROVBzVXZNQ2tUYTVWcWVyZ1IrWlJrSzM2MFNMRHJ3RENBYWNVdnUvMUlKSXpDN20xTUFCOVhXVSttbTd6NU9SWHdHcTJTTVNlaCtWVUptZHZWbTViZURHcnNoN2pEcWgxc2dJZjBBcnBzODFOS0xGZmVqQVZhTmJlV2tMdkdzNSs1ejZRbjFpdFpNS0dpalBaL2MyOHo3WkVXT0xBOXRXSTBsaG44VktYSi9jMEhsQVhKV3NWYUNpcnAxYjRIajJjd2ZCd1c1Uy9kYmt1a21LaGNWVC9wMDFKbktHdkV3ZWlzeHE1VlBwVnVjWXNKQTNIQUdHeGlsMmNPTFNTT3J0ZC9TRXZzblByc05aOWdEQ1V3d1JxSUhNT01hc3laeEJPbzJ4bEs0aGx2OXhzd2djN0pFTGJoVHRPSnJnaGxZR2x1dUhrSDZzUnlQSGt2MmJBdU5SL05OUnIyMTNIbUlOSG1vVjdKTWhVbXhJSUtKWnQ2QkgweGQ5cXlLOGtXK3h1K1ppY2hlQUtBKzBXRy9LazlCc0cwNU85ZU5HMXdaVHNieXVSZTNueHcwWFhtU2MwWnNHT0pkb3JGdzdBeHFseGoxQWxqNlNvK1FpK3VSNHprSUhLdVB6MzUrVld4bE9VV1hpSzlwZ09XTE80ZVIzSDN3PT0iLCJtYWMiOiJjZWRhZDVlZDY1ODE1ZTMxZDk1ODU1YTdlMDk0N2Q2MGM5YjkyMWU1ZGNiMjJiMTcxOWRkZTA2ZDRkZGFjMjVhIiwidGFnIjoiIn0="'),
	(37, '2025-07-21 16:36:10', '2025-07-21 16:36:10', NULL, 'utc', 'false'),
	(38, '2025-07-21 16:36:10', '2025-07-21 16:36:10', NULL, 'ff3_version', '"6.2.21"'),
	(39, '2025-07-21 16:36:12', '2025-07-21 16:36:12', NULL, 'installation_id', '"63f31f5d-97f9-4e9b-b1aa-37606c38c2c7"'),
	(40, '2025-07-21 16:36:22', '2025-07-21 16:36:22', NULL, 'is_demo_site', 'false'),
	(41, '2025-07-21 16:36:22', '2025-07-21 16:36:22', NULL, 'single_user_mode', 'true'),
	(42, '2025-07-21 16:39:11', '2025-07-21 16:39:11', NULL, 'notification_user_new_reg', 'true'),
	(43, '2025-07-21 16:39:12', '2025-07-21 16:39:12', NULL, 'notification_admin_new_reg', 'true'),
	(44, '2025-07-21 16:39:12', '2025-07-21 16:39:12', NULL, 'slack_webhook_url', '""'),
	(45, '2025-07-21 16:39:12', '2025-07-21 16:39:12', NULL, 'pushover_app_token', '""'),
	(46, '2025-07-21 16:39:12', '2025-07-21 16:39:12', NULL, 'pushover_user_token', '""'),
	(47, '2025-07-21 16:41:04', '2025-07-21 16:41:04', NULL, 'permission_update_check', '-1'),
	(48, '2025-07-21 16:41:04', '2025-07-21 16:41:04', NULL, 'last_update_warning', '1753126864'),
	(49, '2025-07-22 22:03:16', '2025-07-22 22:03:16', NULL, 'last_rt_job', '0');

-- Copiando estrutura para tabela firefly.currency_exchange_rates
CREATE TABLE IF NOT EXISTS `currency_exchange_rates` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `user_id` int(10) unsigned NOT NULL,
  `user_group_id` bigint(20) unsigned DEFAULT NULL,
  `from_currency_id` int(10) unsigned NOT NULL,
  `to_currency_id` int(10) unsigned NOT NULL,
  `date` date NOT NULL,
  `date_tz` varchar(50) DEFAULT NULL,
  `rate` decimal(32,12) NOT NULL,
  `user_rate` decimal(32,12) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `currency_exchange_rates_user_id_foreign` (`user_id`),
  KEY `currency_exchange_rates_from_currency_id_foreign` (`from_currency_id`),
  KEY `currency_exchange_rates_to_currency_id_foreign` (`to_currency_id`),
  KEY `cer_to_ugi` (`user_group_id`),
  CONSTRAINT `cer_to_ugi` FOREIGN KEY (`user_group_id`) REFERENCES `user_groups` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `currency_exchange_rates_from_currency_id_foreign` FOREIGN KEY (`from_currency_id`) REFERENCES `transaction_currencies` (`id`) ON DELETE CASCADE,
  CONSTRAINT `currency_exchange_rates_to_currency_id_foreign` FOREIGN KEY (`to_currency_id`) REFERENCES `transaction_currencies` (`id`) ON DELETE CASCADE,
  CONSTRAINT `currency_exchange_rates_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.currency_exchange_rates: ~30 rows (aproximadamente)
REPLACE INTO `currency_exchange_rates` (`id`, `created_at`, `updated_at`, `deleted_at`, `user_id`, `user_group_id`, `from_currency_id`, `to_currency_id`, `date`, `date_tz`, `rate`, `user_rate`) VALUES
	(1, '2025-07-21 16:39:12', '2025-07-22 20:55:10', NULL, 1, 1, 1, 1, '2025-04-15', 'America/Sao_Paulo', 1.000000000000, NULL),
	(2, '2025-07-21 16:39:12', '2025-07-22 20:55:10', NULL, 1, 1, 1, 2, '2025-04-15', 'America/Sao_Paulo', 410.797980000000, NULL),
	(3, '2025-07-21 16:39:12', '2025-07-22 20:55:10', NULL, 1, 1, 1, 3, '2025-04-15', 'America/Sao_Paulo', 0.860032610000, NULL),
	(4, '2025-07-21 16:39:12', '2025-07-22 20:55:10', NULL, 1, 1, 1, 4, '2025-04-15', 'America/Sao_Paulo', 46.867455000000, NULL),
	(5, '2025-07-21 16:39:12', '2025-07-22 20:55:10', NULL, 1, 1, 1, 5, '2025-04-15', 'America/Sao_Paulo', 4.280209800000, NULL),
	(6, '2025-07-21 16:39:12', '2025-07-22 20:55:10', NULL, 1, 1, 1, 6, '2025-04-15', 'America/Sao_Paulo', 43.180054000000, NULL),
	(7, '2025-07-21 16:39:12', '2025-07-22 20:55:10', NULL, 1, 1, 1, 7, '2025-04-15', 'America/Sao_Paulo', 7.459100000000, NULL),
	(8, '2025-07-21 16:39:12', '2025-07-22 20:55:10', NULL, 1, 1, 1, 11, '2025-04-15', 'America/Sao_Paulo', 7.464833600000, NULL),
	(9, '2025-07-21 16:39:12', '2025-07-22 20:55:10', NULL, 1, 1, 1, 12, '2025-04-15', 'America/Sao_Paulo', 1.134904400000, NULL),
	(10, '2025-07-21 16:39:12', '2025-07-22 20:55:10', NULL, 1, 1, 1, 13, '2025-04-15', 'America/Sao_Paulo', 6.645851800000, NULL),
	(11, '2025-07-21 16:39:12', '2025-07-22 20:55:10', NULL, 1, 1, 1, 14, '2025-04-15', 'America/Sao_Paulo', 1.575105000000, NULL),
	(12, '2025-07-21 16:39:12', '2025-07-22 20:55:10', NULL, 1, 1, 1, 15, '2025-04-15', 'America/Sao_Paulo', 22.805278000000, NULL),
	(13, '2025-07-21 16:39:12', '2025-07-22 20:55:10', NULL, 1, 1, 1, 16, '2025-04-15', 'America/Sao_Paulo', 19070.382000000000, NULL),
	(14, '2025-07-21 16:39:12', '2025-07-22 20:55:10', NULL, 1, 1, 1, 17, '2025-04-15', 'America/Sao_Paulo', 1.787202000000, NULL),
	(15, '2025-07-21 16:39:12', '2025-07-22 20:55:10', NULL, 1, 1, 1, 18, '2025-04-15', 'America/Sao_Paulo', 1.919107800000, NULL),
	(16, '2025-07-21 16:39:12', '2025-07-22 20:55:10', NULL, 1, 1, 1, 19, '2025-04-15', 'America/Sao_Paulo', 57.874172000000, NULL),
	(17, '2025-07-21 16:39:12', '2025-07-22 20:55:10', NULL, 1, 1, 1, 20, '2025-04-15', 'America/Sao_Paulo', 10.549438000000, NULL),
	(18, '2025-07-21 16:39:12', '2025-07-22 20:55:10', NULL, 1, 1, 1, 21, '2025-04-15', 'America/Sao_Paulo', 21.444356000000, NULL),
	(19, '2025-07-21 16:39:12', '2025-07-22 20:55:10', NULL, 1, 1, 1, 22, '2025-04-15', 'America/Sao_Paulo', 162.471950000000, NULL),
	(20, '2025-07-21 16:39:12', '2025-07-22 20:55:10', NULL, 1, 1, 1, 23, '2025-04-15', 'America/Sao_Paulo', 8.284997700000, NULL),
	(21, '2025-07-21 16:39:12', '2025-07-22 20:55:10', NULL, 1, 1, 1, 24, '2025-04-15', 'America/Sao_Paulo', 93.344230000000, NULL),
	(22, '2025-07-21 16:39:12', '2025-07-22 20:55:10', NULL, 1, 1, 1, 25, '2025-04-15', 'America/Sao_Paulo', 97.572815000000, NULL),
	(23, '2025-07-21 16:39:12', '2025-07-22 20:55:10', NULL, 1, 1, 1, 26, '2025-04-15', 'America/Sao_Paulo', 4.180178600000, NULL),
	(24, '2025-07-21 16:39:12', '2025-07-22 20:55:10', NULL, 1, 1, 1, 27, '2025-04-15', 'America/Sao_Paulo', 0.926831260000, NULL),
	(25, '2025-07-21 16:39:12', '2025-07-22 20:55:10', NULL, 1, 1, 1, 28, '2025-04-15', 'America/Sao_Paulo', 7.534500000000, NULL),
	(26, '2025-07-21 16:39:12', '2025-07-22 20:55:10', NULL, 1, 1, 1, 8, '2025-04-15', 'America/Sao_Paulo', 145.105320000000, NULL),
	(27, '2025-07-21 16:39:12', '2025-07-22 20:55:10', NULL, 1, 1, 1, 9, '2025-04-15', 'America/Sao_Paulo', 11.980824000000, NULL),
	(28, '2025-07-21 16:39:12', '2025-07-22 20:55:10', NULL, 1, 1, 1, 10, '2025-04-15', 'America/Sao_Paulo', 11.088090000000, NULL),
	(29, '2025-07-21 16:39:12', '2025-07-22 20:55:10', NULL, 1, 1, 1, 29, '2025-04-15', 'America/Sao_Paulo', 8.804632200000, NULL),
	(30, '2025-07-21 16:39:12', '2025-07-22 20:55:10', NULL, 1, 1, 1, 30, '2025-04-15', 'America/Sao_Paulo', 25.092213000000, NULL);

-- Copiando estrutura para tabela firefly.failed_jobs
CREATE TABLE IF NOT EXISTS `failed_jobs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(191) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.failed_jobs: ~0 rows (aproximadamente)

-- Copiando estrutura para tabela firefly.group_journals
CREATE TABLE IF NOT EXISTS `group_journals` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `transaction_group_id` int(10) unsigned NOT NULL,
  `transaction_journal_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_in_group` (`transaction_group_id`,`transaction_journal_id`),
  KEY `group_journals_transaction_journal_id_foreign` (`transaction_journal_id`),
  CONSTRAINT `group_journals_transaction_group_id_foreign` FOREIGN KEY (`transaction_group_id`) REFERENCES `transaction_groups` (`id`) ON DELETE CASCADE,
  CONSTRAINT `group_journals_transaction_journal_id_foreign` FOREIGN KEY (`transaction_journal_id`) REFERENCES `transaction_journals` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.group_journals: ~0 rows (aproximadamente)

-- Copiando estrutura para tabela firefly.group_memberships
CREATE TABLE IF NOT EXISTS `group_memberships` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `user_id` int(10) unsigned NOT NULL,
  `user_group_id` bigint(20) unsigned NOT NULL,
  `user_role_id` bigint(20) unsigned NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `group_memberships_user_id_user_group_id_user_role_id_unique` (`user_id`,`user_group_id`,`user_role_id`),
  KEY `group_memberships_user_group_id_foreign` (`user_group_id`),
  KEY `group_memberships_user_role_id_foreign` (`user_role_id`),
  CONSTRAINT `group_memberships_user_group_id_foreign` FOREIGN KEY (`user_group_id`) REFERENCES `user_groups` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `group_memberships_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `group_memberships_user_role_id_foreign` FOREIGN KEY (`user_role_id`) REFERENCES `user_roles` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.group_memberships: ~0 rows (aproximadamente)
REPLACE INTO `group_memberships` (`id`, `created_at`, `updated_at`, `deleted_at`, `user_id`, `user_group_id`, `user_role_id`) VALUES
	(1, '2025-07-21 16:39:12', '2025-07-21 16:39:12', NULL, 1, 1, 21);

-- Copiando estrutura para tabela firefly.invited_users
CREATE TABLE IF NOT EXISTS `invited_users` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `user_id` int(10) unsigned NOT NULL,
  `email` varchar(255) NOT NULL,
  `invite_code` varchar(64) NOT NULL,
  `expires` datetime NOT NULL,
  `expires_tz` varchar(50) DEFAULT NULL,
  `redeemed` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `invited_users_user_id_foreign` (`user_id`),
  CONSTRAINT `invited_users_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.invited_users: ~0 rows (aproximadamente)

-- Copiando estrutura para tabela firefly.jobs
CREATE TABLE IF NOT EXISTS `jobs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(191) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) unsigned NOT NULL,
  `reserved_at` int(10) unsigned DEFAULT NULL,
  `available_at` int(10) unsigned NOT NULL,
  `created_at` int(10) unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.jobs: ~0 rows (aproximadamente)

-- Copiando estrutura para tabela firefly.journal_links
CREATE TABLE IF NOT EXISTS `journal_links` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `link_type_id` int(10) unsigned NOT NULL,
  `source_id` int(10) unsigned NOT NULL,
  `destination_id` int(10) unsigned NOT NULL,
  `comment` text DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `journal_links_link_type_id_source_id_destination_id_unique` (`link_type_id`,`source_id`,`destination_id`),
  KEY `journal_links_source_id_foreign` (`source_id`),
  KEY `journal_links_destination_id_foreign` (`destination_id`),
  CONSTRAINT `journal_links_destination_id_foreign` FOREIGN KEY (`destination_id`) REFERENCES `transaction_journals` (`id`) ON DELETE CASCADE,
  CONSTRAINT `journal_links_link_type_id_foreign` FOREIGN KEY (`link_type_id`) REFERENCES `link_types` (`id`) ON DELETE CASCADE,
  CONSTRAINT `journal_links_source_id_foreign` FOREIGN KEY (`source_id`) REFERENCES `transaction_journals` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.journal_links: ~0 rows (aproximadamente)

-- Copiando estrutura para tabela firefly.journal_meta
CREATE TABLE IF NOT EXISTS `journal_meta` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `transaction_journal_id` int(10) unsigned NOT NULL,
  `name` varchar(255) NOT NULL,
  `data` text NOT NULL,
  `hash` varchar(64) NOT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `journal_meta_transaction_journal_id_index` (`transaction_journal_id`),
  KEY `journal_meta_data_index` (`data`(768)),
  KEY `journal_meta_name_index` (`name`),
  CONSTRAINT `journal_meta_transaction_journal_id_foreign` FOREIGN KEY (`transaction_journal_id`) REFERENCES `transaction_journals` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=84 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.journal_meta: ~82 rows (aproximadamente)
REPLACE INTO `journal_meta` (`id`, `created_at`, `updated_at`, `transaction_journal_id`, `name`, `data`, `hash`, `deleted_at`) VALUES
	(1, '2025-07-21 17:00:03', '2025-08-04 21:07:28', 1, 'due_date', '"2025-08-02T00:00:00-03:00"', '30bc0eaa2907912bf9250524a3d71774b31caa97fb6f048b84e53304947f9511', NULL),
	(2, '2025-07-21 17:00:03', '2025-07-21 17:00:03', 1, 'import_hash_v2', '"9916d80ab7e6f7e1884a0de029b605808bcebc255a5d1f296e8ec4fb5f9b27b8"', '411e7dc929507898988fa456298b39a8958f5183d3a8aa36ccadda078c6d811f', NULL),
	(3, '2025-07-21 17:00:03', '2025-07-21 17:00:03', 1, 'original_source', '"ff3-v6.2.21"', '6dabcd2c70af14e5fa057c76b24f646f70c4472dc7f62e002d017fb9f8dba703', NULL),
	(4, '2025-07-22 21:22:30', '2025-07-22 21:23:52', 2, 'due_date', '"2025-08-03T00:00:00-03:00"', '4929305595cb168e15eaa88db032bed6abd859048886b7240e4dcfb9076dd703', NULL),
	(5, '2025-07-22 21:22:30', '2025-07-22 21:22:30', 2, 'import_hash_v2', '"635516794c07ab4b53d1424d651c11140a5ed1dcffefc83ec2dab77c66457448"', '46f98fdab42223ad4fc85b12bdac1ec52ea1bbe5ddf1c1f68e8cb7fbd903a17c', NULL),
	(6, '2025-07-22 21:22:30', '2025-07-22 21:22:30', 2, 'original_source', '"ff3-v6.2.21"', '6dabcd2c70af14e5fa057c76b24f646f70c4472dc7f62e002d017fb9f8dba703', NULL),
	(7, '2025-07-22 21:23:52', '2025-07-22 21:23:52', 2, 'due_date_tz', '"-03:00"', '1a3fd16eff7dde2fda519308ab23698f82fa0c86e9cf9cb8b7f40e41c35d598b', NULL),
	(8, '2025-07-22 21:26:16', '2025-08-04 21:10:22', 3, 'import_hash_v2', '"359105d66ba2e7704ad537f08436cad8b075413f6c0c118391434e3c4daacea5"', 'c6a974839db2567f2db735ee536b3e86416b753e80e828bc2a59cea69d8d525c', '2025-08-04 21:10:22'),
	(9, '2025-07-22 21:26:16', '2025-08-04 21:10:22', 3, 'original_source', '"ff3-v6.2.21"', '6dabcd2c70af14e5fa057c76b24f646f70c4472dc7f62e002d017fb9f8dba703', '2025-08-04 21:10:22'),
	(10, '2025-07-22 21:27:15', '2025-08-04 21:10:22', 3, 'due_date', '"2025-08-02T00:00:00-03:00"', '30bc0eaa2907912bf9250524a3d71774b31caa97fb6f048b84e53304947f9511', '2025-08-04 21:10:22'),
	(11, '2025-07-22 21:27:15', '2025-08-04 21:10:22', 3, 'due_date_tz', '"America\\/Sao_Paulo"', '7e79cceac0804b43bcd005e65671a87a7b584b741a0ad630c0d80f4601b72d7c', '2025-08-04 21:10:22'),
	(12, '2025-07-22 21:32:02', '2025-07-22 21:32:02', 4, 'due_date', '"2025-08-04 00:00:00"', '830552cf0547eaeb1333fc9d780d0b3cd91c2c0ff72189d68fd99766373fb4e0', NULL),
	(13, '2025-07-22 21:32:02', '2025-07-22 21:32:02', 4, 'import_hash_v2', '"e18aca4eaa7980b9d4b5658433f31c4a7b2053b893f7eb6e6ed87a29d6d2d92a"', '33e31d8b8258965a046cb6b02aa9f8f399ef445c90a1007749ffead687b726ef', NULL),
	(14, '2025-07-22 21:32:02', '2025-07-22 21:32:02', 4, 'original_source', '"ff3-v6.2.21"', '6dabcd2c70af14e5fa057c76b24f646f70c4472dc7f62e002d017fb9f8dba703', NULL),
	(15, '2025-07-22 21:34:45', '2025-07-22 21:34:45', 5, 'due_date', '"2025-08-04 00:00:00"', '830552cf0547eaeb1333fc9d780d0b3cd91c2c0ff72189d68fd99766373fb4e0', NULL),
	(16, '2025-07-22 21:34:45', '2025-07-22 21:34:45', 5, 'import_hash_v2', '"637fd7eb1f0d319d3f0da87c3f637cca741aa505dd7938393c3bd0e41ea8edce"', '4bcb220933574c8198cff13dc7fc6a9d6eebe20f3ba6011ce4ec6a5b15e352ad', NULL),
	(17, '2025-07-22 21:34:45', '2025-07-22 21:34:45', 5, 'original_source', '"ff3-v6.2.21"', '6dabcd2c70af14e5fa057c76b24f646f70c4472dc7f62e002d017fb9f8dba703', NULL),
	(18, '2025-07-22 21:37:45', '2025-07-22 21:37:45', 6, 'due_date', '"2025-08-04 00:00:00"', '830552cf0547eaeb1333fc9d780d0b3cd91c2c0ff72189d68fd99766373fb4e0', NULL),
	(19, '2025-07-22 21:37:45', '2025-07-22 21:37:45', 6, 'import_hash_v2', '"518f2b908eb05fe0be4593ba68e3c8d373568c90d532a0d94a94e7bf7f447c8d"', '99d3b202069eeea7ae547ea6504408cb4daca62c74e8a34af0c681eba75273c5', NULL),
	(20, '2025-07-22 21:37:45', '2025-07-22 21:37:45', 6, 'original_source', '"ff3-v6.2.21"', '6dabcd2c70af14e5fa057c76b24f646f70c4472dc7f62e002d017fb9f8dba703', NULL),
	(21, '2025-07-22 21:39:55', '2025-07-22 21:39:55', 7, 'due_date', '"2025-08-04 00:00:00"', '830552cf0547eaeb1333fc9d780d0b3cd91c2c0ff72189d68fd99766373fb4e0', NULL),
	(22, '2025-07-22 21:39:55', '2025-07-22 21:39:55', 7, 'import_hash_v2', '"a875608af5a36fa5168969df6652c5959a353520352fea251aa7812e24ae3889"', '72fd0fc2da432efc0d1258d857eec9afc67b1d733bde5d11fb03c619a2ae0d18', NULL),
	(23, '2025-07-22 21:39:55', '2025-07-22 21:39:55', 7, 'original_source', '"ff3-v6.2.21"', '6dabcd2c70af14e5fa057c76b24f646f70c4472dc7f62e002d017fb9f8dba703', NULL),
	(24, '2025-07-22 21:44:41', '2025-07-22 21:44:41', 8, 'due_date', '"2025-08-04 00:00:00"', '830552cf0547eaeb1333fc9d780d0b3cd91c2c0ff72189d68fd99766373fb4e0', NULL),
	(25, '2025-07-22 21:44:41', '2025-07-22 21:44:41', 8, 'import_hash_v2', '"91a2a8904cdb45d682001626b666dca43fb1e4864ee456341d0a3f65ba2f2ec6"', 'ddb666b18e7dfef10b1bc7588f0180e1cde30ff0afbb639761e495cd1ed702f1', NULL),
	(26, '2025-07-22 21:44:41', '2025-07-22 21:44:41', 8, 'original_source', '"ff3-v6.2.21"', '6dabcd2c70af14e5fa057c76b24f646f70c4472dc7f62e002d017fb9f8dba703', NULL),
	(27, '2025-07-22 21:46:45', '2025-07-22 21:46:45', 9, 'due_date', '"2025-08-04 00:00:00"', '830552cf0547eaeb1333fc9d780d0b3cd91c2c0ff72189d68fd99766373fb4e0', NULL),
	(28, '2025-07-22 21:46:45', '2025-07-22 21:46:45', 9, 'import_hash_v2', '"87e960cb5009637afd3b90fede4f710c4117dddad45002ed0691fc188d991a3a"', '534ef6a4d88223bbf22b0156f35b555d1863e5a186d1f0d6757985f780b95cfe', NULL),
	(29, '2025-07-22 21:46:45', '2025-07-22 21:46:45', 9, 'original_source', '"ff3-v6.2.21"', '6dabcd2c70af14e5fa057c76b24f646f70c4472dc7f62e002d017fb9f8dba703', NULL),
	(30, '2025-07-22 22:11:07', '2025-07-22 22:11:07', 10, 'due_date', '"2025-08-04 00:00:00"', '830552cf0547eaeb1333fc9d780d0b3cd91c2c0ff72189d68fd99766373fb4e0', NULL),
	(31, '2025-07-22 22:11:07', '2025-07-22 22:11:07', 10, 'import_hash_v2', '"d29dc26d005dd8225e161592bf947caef3658ddd5bbebb7ecccf21c0811c9346"', 'ba634d9352d02fe537d48cf3a876b60d490de551a60ea6a2777093ce7b4b0d82', NULL),
	(32, '2025-07-22 22:11:07', '2025-07-22 22:11:07', 10, 'original_source', '"ff3-v6.2.21"', '6dabcd2c70af14e5fa057c76b24f646f70c4472dc7f62e002d017fb9f8dba703', NULL),
	(33, '2025-07-22 22:14:59', '2025-08-04 20:54:12', 11, 'due_date', '"2025-08-04T00:00:00-03:00"', '53d2f459cf9966862563bec48372bd7944c9266921c36efaaf3f89c1478e17de', NULL),
	(34, '2025-07-22 22:14:59', '2025-07-22 22:14:59', 11, 'import_hash_v2', '"ff4908c12f3aa1edd686f2f69c57b28e7fce907c3ca8bf8183e000eccc686d65"', '80d468d457864c4b6273133262ded87c7d41287d7409bc1d4e833f6fa747ef3f', NULL),
	(35, '2025-07-22 22:14:59', '2025-07-22 22:14:59', 11, 'original_source', '"ff3-v6.2.21"', '6dabcd2c70af14e5fa057c76b24f646f70c4472dc7f62e002d017fb9f8dba703', NULL),
	(36, '2025-08-04 20:50:18', '2025-08-04 20:50:18', 12, 'due_date', '"2025-08-05 00:00:00"', '1682e03183b9c901e60e56371fcdaafda3b815a7fc4ecda5c01019162e57db57', NULL),
	(37, '2025-08-04 20:50:18', '2025-08-04 20:50:18', 12, 'import_hash_v2', '"9c9688c55c3b2c0b8076c824f63da2c98605c5c1e615b8b44d3951268e99256a"', 'f3cd85cddcb0b8e530ac231170c9d9942e6ed3f24dfd384101f8055ba1b1edf9', NULL),
	(38, '2025-08-04 20:50:18', '2025-08-04 20:50:18', 12, 'original_source', '"ff3-v6.2.21"', '6dabcd2c70af14e5fa057c76b24f646f70c4472dc7f62e002d017fb9f8dba703', NULL),
	(39, '2025-08-04 20:52:36', '2025-08-04 20:52:36', 13, 'due_date', '"2025-08-05 00:00:00"', '1682e03183b9c901e60e56371fcdaafda3b815a7fc4ecda5c01019162e57db57', NULL),
	(40, '2025-08-04 20:52:36', '2025-08-04 20:52:36', 13, 'import_hash_v2', '"e47fc0badf8587912d0bb7be3c22d197ebc28a806c6c94ab8b3e4586796a1cfb"', '5024b463df9bff12a62459c4b79028fb4aed328b901a04d4880e4fbec85e8762', NULL),
	(41, '2025-08-04 20:52:36', '2025-08-04 20:52:36', 13, 'original_source', '"ff3-v6.2.21"', '6dabcd2c70af14e5fa057c76b24f646f70c4472dc7f62e002d017fb9f8dba703', NULL),
	(42, '2025-08-04 20:54:12', '2025-08-04 20:54:12', 11, 'due_date_tz', '"-03:00"', '1a3fd16eff7dde2fda519308ab23698f82fa0c86e9cf9cb8b7f40e41c35d598b', NULL),
	(43, '2025-08-04 20:54:12', '2025-08-04 20:54:12', 11, 'payment_date', '"2025-08-04T00:00:00-03:00"', '53d2f459cf9966862563bec48372bd7944c9266921c36efaaf3f89c1478e17de', NULL),
	(44, '2025-08-04 20:54:12', '2025-08-04 20:54:36', 11, 'payment_date_tz', '"-03:00"', '1a3fd16eff7dde2fda519308ab23698f82fa0c86e9cf9cb8b7f40e41c35d598b', NULL),
	(45, '2025-08-04 21:02:02', '2025-08-04 21:20:31', 14, 'due_date', '"2025-08-02T00:00:00-03:00"', '30bc0eaa2907912bf9250524a3d71774b31caa97fb6f048b84e53304947f9511', NULL),
	(46, '2025-08-04 21:02:02', '2025-08-04 21:02:02', 14, 'import_hash_v2', '"a1c61f85d55db8e01921eed7d4fcaa2d1fa064cb1498202457b71a51e77c83d7"', 'e576b9ccd733ecc91f11bd5f81a3f08ba7a1eb626167d15cc6c7b4d922f5ba4d', NULL),
	(47, '2025-08-04 21:02:02', '2025-08-04 21:02:02', 14, 'original_source', '"ff3-v6.2.21"', '6dabcd2c70af14e5fa057c76b24f646f70c4472dc7f62e002d017fb9f8dba703', NULL),
	(48, '2025-08-04 21:07:28', '2025-08-04 21:07:28', 1, 'due_date_tz', '"-03:00"', '1a3fd16eff7dde2fda519308ab23698f82fa0c86e9cf9cb8b7f40e41c35d598b', NULL),
	(49, '2025-08-04 21:07:28', '2025-08-04 21:07:28', 1, 'payment_date', '"2025-08-04T00:00:00-03:00"', '53d2f459cf9966862563bec48372bd7944c9266921c36efaaf3f89c1478e17de', NULL),
	(50, '2025-08-04 21:07:28', '2025-08-04 21:08:34', 1, 'payment_date_tz', '"-03:00"', '1a3fd16eff7dde2fda519308ab23698f82fa0c86e9cf9cb8b7f40e41c35d598b', NULL),
	(51, '2025-08-04 21:09:44', '2025-08-04 21:09:44', 2, 'payment_date', '"2025-08-04T00:00:00-03:00"', '53d2f459cf9966862563bec48372bd7944c9266921c36efaaf3f89c1478e17de', NULL),
	(52, '2025-08-04 21:09:44', '2025-08-04 21:09:44', 2, 'payment_date_tz', '"America\\/Sao_Paulo"', '7e79cceac0804b43bcd005e65671a87a7b584b741a0ad630c0d80f4601b72d7c', NULL),
	(53, '2025-08-04 21:15:24', '2025-08-04 21:20:57', 15, 'due_date', '"2025-08-05T00:00:00-03:00"', '0034ffdcb3f1d09a0c2d9c4c7472bc33add93e624f73e6c3e52a5698a6fd0722', NULL),
	(54, '2025-08-04 21:15:24', '2025-08-04 21:15:24', 15, 'import_hash_v2', '"e199c30d6847aed99c442b5dd85a272fdc5299be69bb92893af7dde94e2cd92c"', 'b1ac0a9d06dd9cb0ec914ea744244411399799da50cee79a89430e302b63d943', NULL),
	(55, '2025-08-04 21:15:24', '2025-08-04 21:15:24', 15, 'original_source', '"ff3-v6.2.21"', '6dabcd2c70af14e5fa057c76b24f646f70c4472dc7f62e002d017fb9f8dba703', NULL),
	(56, '2025-08-04 21:19:07', '2025-08-04 21:19:44', 16, 'due_date', '"2025-08-06T00:00:00-03:00"', '3700577d800ea92b02c7f49be28aed6d4dd93700a06dd30fa07a8829ce1d54cd', NULL),
	(57, '2025-08-04 21:19:07', '2025-08-04 21:19:07', 16, 'import_hash_v2', '"8b32779ab609ea39f639f656859ec54a5fabe6670f25fd8c93c1fe0d6b6e5431"', '9a5c95678c0e47a81717321821d2001965e24fa34326e2f14d6e131d230ac20b', NULL),
	(58, '2025-08-04 21:19:07', '2025-08-04 21:19:07', 16, 'original_source', '"ff3-v6.2.21"', '6dabcd2c70af14e5fa057c76b24f646f70c4472dc7f62e002d017fb9f8dba703', NULL),
	(59, '2025-08-04 21:19:44', '2025-08-04 21:19:44', 16, 'due_date_tz', '"-03:00"', '1a3fd16eff7dde2fda519308ab23698f82fa0c86e9cf9cb8b7f40e41c35d598b', NULL),
	(60, '2025-08-04 21:20:31', '2025-08-04 21:20:31', 14, 'due_date_tz', '"-03:00"', '1a3fd16eff7dde2fda519308ab23698f82fa0c86e9cf9cb8b7f40e41c35d598b', NULL),
	(61, '2025-08-04 21:20:57', '2025-08-04 21:20:57', 15, 'due_date_tz', '"-03:00"', '1a3fd16eff7dde2fda519308ab23698f82fa0c86e9cf9cb8b7f40e41c35d598b', NULL),
	(62, '2025-08-04 21:23:17', '2025-08-04 21:26:44', 17, 'book_date', '"2025-08-04T00:00:00-03:00"', '53d2f459cf9966862563bec48372bd7944c9266921c36efaaf3f89c1478e17de', NULL),
	(63, '2025-08-04 21:23:17', '2025-08-04 21:26:44', 17, 'due_date', '"2025-08-06T00:00:00-03:00"', '3700577d800ea92b02c7f49be28aed6d4dd93700a06dd30fa07a8829ce1d54cd', NULL),
	(64, '2025-08-04 21:23:17', '2025-08-04 21:23:17', 17, 'import_hash_v2', '"190bb2a33676c838668ceed0399f0e70c90b2f4beba42881e01430b6a09c9715"', 'b1654ed306bab5f2710da46fc0cb15eeeac7f0de31596099b0dc1a844b9a93c3', NULL),
	(65, '2025-08-04 21:23:17', '2025-08-04 21:23:17', 17, 'original_source', '"ff3-v6.2.21"', '6dabcd2c70af14e5fa057c76b24f646f70c4472dc7f62e002d017fb9f8dba703', NULL),
	(66, '2025-08-04 21:26:13', '2025-08-04 21:26:13', 18, 'book_date', '"2025-08-04 00:00:00"', '830552cf0547eaeb1333fc9d780d0b3cd91c2c0ff72189d68fd99766373fb4e0', NULL),
	(67, '2025-08-04 21:26:13', '2025-08-04 21:26:13', 18, 'import_hash_v2', '"c73455d507c00393f8554b0b414c8b4cdfb7642f5122ac6f3c9029c8afa43683"', 'd04e9307899df85aacc331c11cf600b39675972e55e6625d644791eb5edbe4c0', NULL),
	(68, '2025-08-04 21:26:13', '2025-08-04 21:26:13', 18, 'original_source', '"ff3-v6.2.21"', '6dabcd2c70af14e5fa057c76b24f646f70c4472dc7f62e002d017fb9f8dba703', NULL),
	(69, '2025-08-04 21:26:44', '2025-08-04 21:26:44', 17, 'book_date_tz', '"-03:00"', '1a3fd16eff7dde2fda519308ab23698f82fa0c86e9cf9cb8b7f40e41c35d598b', NULL),
	(70, '2025-08-04 21:26:44', '2025-08-04 21:26:44', 17, 'due_date_tz', '"-03:00"', '1a3fd16eff7dde2fda519308ab23698f82fa0c86e9cf9cb8b7f40e41c35d598b', NULL),
	(71, '2025-08-04 21:28:45', '2025-08-04 21:28:45', 19, 'due_date', '"2025-08-07 00:00:00"', 'a5c3196a0ededbafc8e4399519422cf8884cbcb0148f82328c7f5565803df2e0', NULL),
	(72, '2025-08-04 21:28:45', '2025-08-04 21:28:45', 19, 'import_hash_v2', '"bcc7b5e976b257da8b8bb5177400a93c3bb2b4863e2c544c9e7f4232a8e2f081"', 'f6a8fac8f67aaffd26e8731b39c57c304963bdf2545ad44d409b89108f949f79', NULL),
	(73, '2025-08-04 21:28:45', '2025-08-04 21:28:45', 19, 'original_source', '"ff3-v6.2.21"', '6dabcd2c70af14e5fa057c76b24f646f70c4472dc7f62e002d017fb9f8dba703', NULL),
	(74, '2025-08-04 21:30:52', '2025-08-04 21:30:52', 20, 'due_date', '"2025-08-07 00:00:00"', 'a5c3196a0ededbafc8e4399519422cf8884cbcb0148f82328c7f5565803df2e0', NULL),
	(75, '2025-08-04 21:30:52', '2025-08-04 21:30:52', 20, 'import_hash_v2', '"9b546a1dfb9b2976a5b5c0c14768b37380e914531dca0c5a017021055ab2607e"', '458920d61c7fdb76f6e823a5fa6d9769d03181b71beab5819ec83b4ba5ec4631', NULL),
	(76, '2025-08-04 21:30:52', '2025-08-04 21:30:52', 20, 'original_source', '"ff3-v6.2.21"', '6dabcd2c70af14e5fa057c76b24f646f70c4472dc7f62e002d017fb9f8dba703', NULL),
	(77, '2025-08-04 21:33:10', '2025-08-04 21:33:10', 21, 'due_date', '"2025-08-07 00:00:00"', 'a5c3196a0ededbafc8e4399519422cf8884cbcb0148f82328c7f5565803df2e0', NULL),
	(78, '2025-08-04 21:33:10', '2025-08-04 21:33:10', 21, 'import_hash_v2', '"3b2f590f24eb44de87d7b578f182fcec83238538840c67e12f394f09b16ab990"', 'f4964f1ac2e802a98d3f75ce8e25416bd0358f9235e12282c0cd16a15c22dc6a', NULL),
	(79, '2025-08-04 21:33:10', '2025-08-04 21:33:10', 21, 'original_source', '"ff3-v6.2.21"', '6dabcd2c70af14e5fa057c76b24f646f70c4472dc7f62e002d017fb9f8dba703', NULL),
	(80, '2025-08-04 21:35:36', '2025-08-04 21:36:22', 22, 'due_date', '"2025-08-07T00:00:00-03:00"', 'fb5dfcaafa1c26a96fe2ff0d7d995600e2999ce6bb0b34e0a14b582e3ce1922a', NULL),
	(81, '2025-08-04 21:35:36', '2025-08-04 21:35:36', 22, 'import_hash_v2', '"8c8d382d4ce169ad487a5fd1a727aa518f3f0d1cbb91a9d6355d62556ca910e6"', '38beba1b1c21e06324f06d9d800aa9886bd0a4880b5423a822ba36255992d1d3', NULL),
	(82, '2025-08-04 21:35:36', '2025-08-04 21:35:36', 22, 'original_source', '"ff3-v6.2.21"', '6dabcd2c70af14e5fa057c76b24f646f70c4472dc7f62e002d017fb9f8dba703', NULL),
	(83, '2025-08-04 21:36:22', '2025-08-04 21:36:22', 22, 'due_date_tz', '"-03:00"', '1a3fd16eff7dde2fda519308ab23698f82fa0c86e9cf9cb8b7f40e41c35d598b', NULL);

-- Copiando estrutura para tabela firefly.link_types
CREATE TABLE IF NOT EXISTS `link_types` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `name` varchar(191) NOT NULL,
  `outward` varchar(191) NOT NULL,
  `inward` varchar(191) NOT NULL,
  `editable` tinyint(1) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `link_types_name_outward_inward_unique` (`name`,`outward`,`inward`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.link_types: ~4 rows (aproximadamente)
REPLACE INTO `link_types` (`id`, `created_at`, `updated_at`, `deleted_at`, `name`, `outward`, `inward`, `editable`) VALUES
	(1, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, 'Related', 'relates to', 'relates to', 0),
	(2, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, 'Refund', '(partially) refunds', 'is (partially) refunded by', 0),
	(3, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, 'Paid', '(partially) pays for', 'is (partially) paid for by', 0),
	(4, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, 'Reimbursement', '(partially) reimburses', 'is (partially) reimbursed by', 0);

-- Copiando estrutura para tabela firefly.locations
CREATE TABLE IF NOT EXISTS `locations` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `locatable_id` int(10) unsigned NOT NULL,
  `locatable_type` varchar(255) NOT NULL,
  `latitude` decimal(12,8) DEFAULT NULL,
  `longitude` decimal(12,8) DEFAULT NULL,
  `zoom_level` smallint(5) unsigned DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.locations: ~0 rows (aproximadamente)

-- Copiando estrutura para tabela firefly.migrations
CREATE TABLE IF NOT EXISTS `migrations` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(191) NOT NULL,
  `batch` int(11) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=58 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.migrations: ~55 rows (aproximadamente)
REPLACE INTO `migrations` (`id`, `migration`, `batch`) VALUES
	(1, '2016_06_16_000000_create_support_tables', 1),
	(2, '2016_06_16_000001_create_users_table', 1),
	(3, '2016_06_16_000002_create_main_tables', 1),
	(4, '2016_08_25_091522_changes_for_3101', 1),
	(5, '2016_09_12_121359_fix_nullables', 1),
	(6, '2016_10_09_150037_expand_transactions_table', 1),
	(7, '2016_10_22_075804_changes_for_v410', 1),
	(8, '2016_11_24_210552_changes_for_v420', 1),
	(9, '2016_12_22_150431_changes_for_v430', 1),
	(10, '2016_12_28_203205_changes_for_v431', 1),
	(11, '2017_04_13_163623_changes_for_v440', 1),
	(12, '2017_06_02_105232_changes_for_v450', 1),
	(13, '2017_08_20_062014_changes_for_v470', 1),
	(14, '2017_11_04_170844_changes_for_v470a', 1),
	(15, '2018_01_01_000001_create_oauth_auth_codes_table', 1),
	(16, '2018_01_01_000002_create_oauth_access_tokens_table', 1),
	(17, '2018_01_01_000003_create_oauth_refresh_tokens_table', 1),
	(18, '2018_01_01_000004_create_oauth_clients_table', 1),
	(19, '2018_01_01_000005_create_oauth_personal_access_clients_table', 1),
	(20, '2018_03_19_141348_changes_for_v472', 1),
	(21, '2018_04_07_210913_changes_for_v473', 1),
	(22, '2018_04_29_174524_changes_for_v474', 1),
	(23, '2018_06_08_200526_changes_for_v475', 1),
	(24, '2018_09_05_195147_changes_for_v477', 1),
	(25, '2018_11_06_172532_changes_for_v479', 1),
	(26, '2019_01_28_193833_changes_for_v4710', 1),
	(27, '2019_02_05_055516_changes_for_v4711', 1),
	(28, '2019_02_11_170529_changes_for_v4712', 1),
	(29, '2019_03_11_223700_fix_ldap_configuration', 1),
	(30, '2019_03_22_183214_changes_for_v480', 1),
	(31, '2019_11_30_000000_create_2fa_token_table', 1),
	(32, '2019_12_28_191351_make_locations_table', 1),
	(33, '2020_03_13_201950_changes_for_v520', 1),
	(34, '2020_06_07_063612_changes_for_v530', 1),
	(35, '2020_06_30_202620_changes_for_v530a', 1),
	(36, '2020_07_24_162820_changes_for_v540', 1),
	(37, '2020_11_12_070604_changes_for_v550', 1),
	(38, '2021_03_12_061213_changes_for_v550b2', 1),
	(39, '2021_05_09_064644_add_ldap_columns_to_users_table', 1),
	(40, '2021_05_13_053836_extend_currency_info', 1),
	(41, '2021_07_05_193044_drop_tele_table', 1),
	(42, '2021_08_28_073733_user_groups', 1),
	(43, '2021_12_27_000001_create_local_personal_access_tokens_table', 1),
	(44, '2022_08_21_104626_add_user_groups', 1),
	(45, '2022_09_18_123911_create_notifications_table', 1),
	(46, '2022_10_01_074908_invited_users', 1),
	(47, '2022_10_01_210238_audit_log_entries', 1),
	(48, '2023_08_11_192521_upgrade_og_table', 1),
	(49, '2023_10_21_113213_add_currency_pivot_tables', 1),
	(50, '2024_03_03_174645_add_indices', 1),
	(51, '2024_04_01_174351_expand_preferences_table', 1),
	(52, '2024_05_12_060551_create_account_balance_table', 1),
	(53, '2024_07_28_145631_add_running_balance', 1),
	(54, '2024_11_05_062108_add_date_tz_columns', 1),
	(55, '2024_11_30_075826_multi_piggy', 1),
	(56, '2024_12_19_061003_add_native_amount_column', 1),
	(57, '2025_07_10_065736_rename_tag_mode', 1);

-- Copiando estrutura para tabela firefly.notes
CREATE TABLE IF NOT EXISTS `notes` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `noteable_id` int(10) unsigned NOT NULL,
  `noteable_type` varchar(191) NOT NULL,
  `title` varchar(191) DEFAULT NULL,
  `text` text DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.notes: ~0 rows (aproximadamente)

-- Copiando estrutura para tabela firefly.notifications
CREATE TABLE IF NOT EXISTS `notifications` (
  `id` char(36) NOT NULL,
  `type` varchar(191) NOT NULL,
  `notifiable_type` varchar(191) NOT NULL,
  `notifiable_id` bigint(20) unsigned NOT NULL,
  `data` text NOT NULL,
  `read_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `notifications_notifiable_type_notifiable_id_index` (`notifiable_type`,`notifiable_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.notifications: ~0 rows (aproximadamente)

-- Copiando estrutura para tabela firefly.oauth_access_tokens
CREATE TABLE IF NOT EXISTS `oauth_access_tokens` (
  `id` varchar(100) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `client_id` int(11) NOT NULL,
  `name` varchar(191) DEFAULT NULL,
  `scopes` text DEFAULT NULL,
  `revoked` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `expires_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `oauth_access_tokens_user_id_index` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.oauth_access_tokens: ~0 rows (aproximadamente)

-- Copiando estrutura para tabela firefly.oauth_auth_codes
CREATE TABLE IF NOT EXISTS `oauth_auth_codes` (
  `id` varchar(100) NOT NULL,
  `user_id` int(11) NOT NULL,
  `client_id` int(11) NOT NULL,
  `scopes` text DEFAULT NULL,
  `revoked` tinyint(1) NOT NULL,
  `expires_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.oauth_auth_codes: ~0 rows (aproximadamente)

-- Copiando estrutura para tabela firefly.oauth_clients
CREATE TABLE IF NOT EXISTS `oauth_clients` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(11) DEFAULT NULL,
  `name` varchar(191) NOT NULL,
  `secret` varchar(100) DEFAULT NULL,
  `redirect` text NOT NULL,
  `personal_access_client` tinyint(1) NOT NULL,
  `password_client` tinyint(1) NOT NULL,
  `revoked` tinyint(1) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `provider` varchar(191) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `oauth_clients_user_id_index` (`user_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.oauth_clients: ~0 rows (aproximadamente)
REPLACE INTO `oauth_clients` (`id`, `user_id`, `name`, `secret`, `redirect`, `personal_access_client`, `password_client`, `revoked`, `created_at`, `updated_at`, `provider`) VALUES
	(1, NULL, 'Firefly III Personal Access Grant Client', 'tGLIbTqJqbQwVpNFjsaS4YxAeJTjU2r79SsJNFu2', 'http://localhost', 1, 0, 0, '2025-07-21 16:44:26', '2025-07-21 16:44:26', NULL);

-- Copiando estrutura para tabela firefly.oauth_personal_access_clients
CREATE TABLE IF NOT EXISTS `oauth_personal_access_clients` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `client_id` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `oauth_personal_access_clients_client_id_index` (`client_id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.oauth_personal_access_clients: ~0 rows (aproximadamente)
REPLACE INTO `oauth_personal_access_clients` (`id`, `client_id`, `created_at`, `updated_at`) VALUES
	(1, 1, '2025-07-21 16:44:26', '2025-07-21 16:44:26');

-- Copiando estrutura para tabela firefly.oauth_refresh_tokens
CREATE TABLE IF NOT EXISTS `oauth_refresh_tokens` (
  `id` varchar(100) NOT NULL,
  `access_token_id` varchar(100) NOT NULL,
  `revoked` tinyint(1) NOT NULL,
  `expires_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `oauth_refresh_tokens_access_token_id_index` (`access_token_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.oauth_refresh_tokens: ~0 rows (aproximadamente)

-- Copiando estrutura para tabela firefly.object_groupables
CREATE TABLE IF NOT EXISTS `object_groupables` (
  `object_group_id` int(11) NOT NULL,
  `object_groupable_id` int(10) unsigned NOT NULL,
  `object_groupable_type` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.object_groupables: ~0 rows (aproximadamente)

-- Copiando estrutura para tabela firefly.object_groups
CREATE TABLE IF NOT EXISTS `object_groups` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(10) unsigned NOT NULL,
  `user_group_id` bigint(20) unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `title` varchar(255) NOT NULL,
  `order` mediumint(8) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `object_groups_user_id_foreign` (`user_id`),
  KEY `object_groups_to_ugi` (`user_group_id`),
  CONSTRAINT `object_groups_to_ugi` FOREIGN KEY (`user_group_id`) REFERENCES `user_groups` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `object_groups_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.object_groups: ~0 rows (aproximadamente)

-- Copiando estrutura para tabela firefly.password_resets
CREATE TABLE IF NOT EXISTS `password_resets` (
  `email` varchar(191) NOT NULL,
  `token` varchar(191) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  KEY `password_resets_email_index` (`email`),
  KEY `password_resets_token_index` (`token`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.password_resets: ~0 rows (aproximadamente)

-- Copiando estrutura para tabela firefly.permissions
CREATE TABLE IF NOT EXISTS `permissions` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `name` varchar(191) NOT NULL,
  `display_name` varchar(191) DEFAULT NULL,
  `description` varchar(191) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `permissions_name_unique` (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.permissions: ~0 rows (aproximadamente)

-- Copiando estrutura para tabela firefly.permission_role
CREATE TABLE IF NOT EXISTS `permission_role` (
  `permission_id` int(10) unsigned NOT NULL,
  `role_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`permission_id`,`role_id`),
  KEY `permission_role_role_id_foreign` (`role_id`),
  CONSTRAINT `permission_role_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `permission_role_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.permission_role: ~0 rows (aproximadamente)

-- Copiando estrutura para tabela firefly.personal_access_tokens
CREATE TABLE IF NOT EXISTS `personal_access_tokens` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `tokenable_type` varchar(191) NOT NULL,
  `tokenable_id` bigint(20) unsigned NOT NULL,
  `name` varchar(191) NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.personal_access_tokens: ~0 rows (aproximadamente)

-- Copiando estrutura para tabela firefly.piggy_banks
CREATE TABLE IF NOT EXISTS `piggy_banks` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `account_id` int(10) unsigned DEFAULT NULL,
  `transaction_currency_id` int(10) unsigned DEFAULT NULL,
  `name` varchar(1024) NOT NULL,
  `target_amount` decimal(32,12) NOT NULL,
  `start_date` date DEFAULT NULL,
  `start_date_tz` varchar(50) DEFAULT NULL,
  `target_date` date DEFAULT NULL,
  `target_date_tz` varchar(50) DEFAULT NULL,
  `order` int(10) unsigned NOT NULL DEFAULT 0,
  `active` tinyint(1) NOT NULL DEFAULT 0,
  `encrypted` tinyint(1) NOT NULL DEFAULT 1,
  `native_target_amount` decimal(32,12) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `unique_currency` (`transaction_currency_id`),
  KEY `piggy_banks_account_id_foreign` (`account_id`),
  CONSTRAINT `piggy_banks_account_id_foreign` FOREIGN KEY (`account_id`) REFERENCES `accounts` (`id`) ON DELETE SET NULL,
  CONSTRAINT `unique_currency` FOREIGN KEY (`transaction_currency_id`) REFERENCES `transaction_currencies` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.piggy_banks: ~0 rows (aproximadamente)

-- Copiando estrutura para tabela firefly.piggy_bank_events
CREATE TABLE IF NOT EXISTS `piggy_bank_events` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `piggy_bank_id` int(10) unsigned NOT NULL,
  `transaction_journal_id` int(10) unsigned DEFAULT NULL,
  `date` date NOT NULL,
  `date_tz` varchar(50) DEFAULT NULL,
  `amount` decimal(32,12) NOT NULL,
  `native_amount` decimal(32,12) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `piggy_bank_events_piggy_bank_id_foreign` (`piggy_bank_id`),
  KEY `piggy_bank_events_transaction_journal_id_foreign` (`transaction_journal_id`),
  CONSTRAINT `piggy_bank_events_piggy_bank_id_foreign` FOREIGN KEY (`piggy_bank_id`) REFERENCES `piggy_banks` (`id`) ON DELETE CASCADE,
  CONSTRAINT `piggy_bank_events_transaction_journal_id_foreign` FOREIGN KEY (`transaction_journal_id`) REFERENCES `transaction_journals` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.piggy_bank_events: ~0 rows (aproximadamente)

-- Copiando estrutura para tabela firefly.piggy_bank_repetitions
CREATE TABLE IF NOT EXISTS `piggy_bank_repetitions` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `piggy_bank_id` int(10) unsigned NOT NULL,
  `start_date` date DEFAULT NULL,
  `start_date_tz` varchar(50) DEFAULT NULL,
  `target_date` date DEFAULT NULL,
  `target_date_tz` varchar(50) DEFAULT NULL,
  `current_amount` decimal(32,12) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `piggy_bank_repetitions_piggy_bank_id_foreign` (`piggy_bank_id`),
  CONSTRAINT `piggy_bank_repetitions_piggy_bank_id_foreign` FOREIGN KEY (`piggy_bank_id`) REFERENCES `piggy_banks` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.piggy_bank_repetitions: ~0 rows (aproximadamente)

-- Copiando estrutura para tabela firefly.preferences
CREATE TABLE IF NOT EXISTS `preferences` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `user_id` int(10) unsigned NOT NULL,
  `user_group_id` bigint(20) unsigned DEFAULT NULL,
  `name` varchar(1024) NOT NULL,
  `data` text DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `preferences_user_id_foreign` (`user_id`),
  KEY `preferences_to_ugi` (`user_group_id`),
  CONSTRAINT `preferences_to_ugi` FOREIGN KEY (`user_group_id`) REFERENCES `user_groups` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `preferences_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=47 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.preferences: ~46 rows (aproximadamente)
REPLACE INTO `preferences` (`id`, `created_at`, `updated_at`, `user_id`, `user_group_id`, `name`, `data`) VALUES
	(1, '2025-07-21 16:39:12', '2025-07-22 20:55:10', 1, 1, 'viewRange', '"1M"'),
	(2, '2025-07-21 16:39:12', '2025-07-22 20:55:10', 1, 1, 'language', '"pt_BR"'),
	(3, '2025-07-21 16:39:12', '2025-07-22 20:55:10', 1, 1, 'locale', '"pt_BR"'),
	(4, '2025-07-21 16:39:12', '2025-08-04 21:36:23', 1, 1, 'lastActivity', '"0.10694500 1754354183"'),
	(5, '2025-07-21 16:39:12', '2025-07-22 20:55:10', 1, 1, 'list-length', '10'),
	(6, '2025-07-21 16:39:12', '2025-07-22 20:55:10', 1, 1, 'darkMode', '"browser"'),
	(7, '2025-07-21 16:39:12', '2025-07-22 20:55:10', 1, 1, 'convert_to_native', 'false'),
	(8, '2025-07-21 16:41:04', '2025-07-22 21:43:03', 1, 1, 'frontpageAccounts', '[9,10,11,12,13]'),
	(9, '2025-07-21 16:41:04', '2025-07-22 20:55:10', 1, 1, 'transaction_journal_optional_fields', '{"interest_date":true,"book_date":true,"process_date":false,"due_date":true,"payment_date":true,"invoice_date":false,"internal_reference":false,"notes":true,"attachments":true,"external_url":false,"location":true,"links":false}'),
	(10, '2025-07-21 16:41:04', '2025-07-22 20:55:10', 1, 1, 'shown_demo_index', 'true'),
	(11, '2025-07-21 16:41:05', '2025-07-22 20:55:10', 1, 1, 'listPageSize', '50'),
	(12, '2025-07-21 16:41:38', '2025-07-22 20:55:10', 1, 1, 'shown_demo_preferences_index', 'true'),
	(13, '2025-07-21 16:41:38', '2025-07-22 20:55:10', 1, 1, 'customFiscalYear', 'false'),
	(14, '2025-07-21 16:41:38', '2025-07-22 20:55:10', 1, 1, 'fiscalYearStart', '"01-01"'),
	(15, '2025-07-21 16:41:38', '2025-07-22 20:55:10', 1, 1, 'slack_webhook_url', '"eyJpdiI6InlSMk9wNzdBSENWUVFtQ0FoQjByZkE9PSIsInZhbHVlIjoibTZYR1ZTV3B0YndCMkNqRE1SYzllZz09IiwibWFjIjoiMDIyZWZiNDNhMjIzMDkzYjAxYzUxYzAyYmE5NTNlZjhlMDhhYWQ2MjkxMzYyMTFkNTljMWI0ZDU2M2JiMTRlMiIsInRhZyI6IiJ9"'),
	(16, '2025-07-21 16:41:38', '2025-07-22 20:55:10', 1, 1, 'pushover_app_token', '"eyJpdiI6IlJKL3pQbWh1eXRiR1BPc1c3enFObFE9PSIsInZhbHVlIjoiZlFvS01mVkc2SitnYWVveFA1bjdtdz09IiwibWFjIjoiNDQxMTA4OWVkZGY0Yzk4ZmJmZmYxMDUzNTU1ZTRkMmYxNzg0ZDU0NTkxNmQyZmE1NzIzNjU1NDMzYzMwNTM0ZCIsInRhZyI6IiJ9"'),
	(17, '2025-07-21 16:41:38', '2025-07-22 20:55:10', 1, 1, 'pushover_user_token', '"eyJpdiI6ImtIQlVnWmVXS0FxSjRCVW10N0NXQWc9PSIsInZhbHVlIjoiWGlpcDdMTmIvbzV3SkFkTFhVU3lwZz09IiwibWFjIjoiMjhkY2ZjNmY2YzQ5NzA0NjkyMjU0MGM3YTJmOGFkMDMxOWQ1MzNhODdjMTUyYjE4NDVmZGJjYzZjMjA1N2Y0OCIsInRhZyI6IiJ9"'),
	(18, '2025-07-21 16:41:38', '2025-07-22 20:55:10', 1, 1, 'ntfy_server', '"eyJpdiI6IkdKMi9qdGtKSzRrT0JrZ3lyTFVBb1E9PSIsInZhbHVlIjoianN5YW1PTVVFdDdsbjJZUHJvMUptR1pvRnQvYThSM29aZjRMQ0NuZ1NZMD0iLCJtYWMiOiI1ZDllNzYyY2M1YjZlM2M1MTk4NTIzYzgxMGJlNmEwNzhlNzFjOTBhZGJlYjA1MDRmOTg5M2VjMGE0NjIwOWUwIiwidGFnIjoiIn0="'),
	(19, '2025-07-21 16:41:38', '2025-07-22 20:55:10', 1, 1, 'ntfy_topic', '"eyJpdiI6ImlzL2xjZldVOU1jcm91a2RYS0VuYXc9PSIsInZhbHVlIjoiNGN0d0RzN3FzbHE1L0FVMldPbmo5dz09IiwibWFjIjoiNjkzNjk3MmI2NzI0M2YxMzZhNjA0ZmEwMjRjNmJjNmY3MTM0N2NjMzMyZTkyYThmZTI4ZTRhNzExZjZhY2U4MiIsInRhZyI6IiJ9"'),
	(20, '2025-07-21 16:41:38', '2025-07-22 20:55:10', 1, 1, 'ntfy_auth', 'false'),
	(21, '2025-07-21 16:41:38', '2025-07-22 20:55:10', 1, 1, 'ntfy_user', '"eyJpdiI6InJ3ZVF3MkxzNUNaU3ZKMGhZY3VYWUE9PSIsInZhbHVlIjoiaXhyTVZIRmtpZmd4NUprSmZnNFZPb2hhcld5MUk5amswbE5FMjU2Wm1QOD0iLCJtYWMiOiI0NzhmMGZjMWU1ZDE3N2Q3MTczMDNhZTRjZjg5YzRlOTJhN2ZmN2M2Njk1NDE0MTUzYTgwZjYxMDkwZWMwMWVkIiwidGFnIjoiIn0="'),
	(22, '2025-07-21 16:41:38', '2025-07-22 20:55:10', 1, 1, 'ntfy_pass', '"eyJpdiI6IjZqdXdPWnJ0SFA5aE9HYU1IbUwwd1E9PSIsInZhbHVlIjoiVGlHMGZqendnK1dOZ0d5NnAvL0xOM2FqUE1ORjNLOUxsallsUGhBNkR2QT0iLCJtYWMiOiIzZDViOGM4YzQ0YTE5MTEwYzZiMDllZDI1MzM4OWYwMzgwMDI0NWQyMzZjZTk4Y2I2ZDUyMmI0OWJlMWM0NjMxIiwidGFnIjoiIn0="'),
	(23, '2025-07-21 16:41:38', '2025-07-22 20:55:10', 1, 1, 'notification_bill_reminder', 'true'),
	(24, '2025-07-21 16:41:38', '2025-07-22 20:55:10', 1, 1, 'notification_transaction_creation', 'true'),
	(25, '2025-07-21 16:41:38', '2025-07-22 20:55:10', 1, 1, 'notification_rule_action_failures', 'true'),
	(26, '2025-07-21 16:41:38', '2025-07-22 20:55:10', 1, 1, 'notification_new_access_token', 'true'),
	(27, '2025-07-21 16:41:38', '2025-07-22 20:55:10', 1, 1, 'notification_user_login', 'true'),
	(28, '2025-07-21 16:41:38', '2025-07-22 20:55:10', 1, 1, 'notification_login_failure', 'true'),
	(29, '2025-07-21 16:41:38', '2025-07-22 20:55:10', 1, 1, 'notification_new_password', 'false'),
	(30, '2025-07-21 16:41:38', '2025-07-22 20:55:10', 1, 1, 'notification_enabled_mfa', 'false'),
	(31, '2025-07-21 16:41:38', '2025-07-22 20:55:10', 1, 1, 'notification_disabled_mfa', 'false'),
	(32, '2025-07-21 16:41:38', '2025-07-22 20:55:10', 1, 1, 'notification_few_left_mfa', 'false'),
	(33, '2025-07-21 16:41:38', '2025-07-22 20:55:10', 1, 1, 'notification_no_left_mfa', 'false'),
	(34, '2025-07-21 16:41:38', '2025-07-22 20:55:10', 1, 1, 'notification_many_failed_mfa', 'false'),
	(35, '2025-07-21 16:41:38', '2025-07-22 20:55:10', 1, 1, 'notification_new_backup_codes', 'false'),
	(36, '2025-07-21 16:44:26', '2025-07-22 20:55:10', 1, 1, 'mfa_recovery', '[]'),
	(37, '2025-07-21 16:44:26', '2025-07-22 20:55:10', 1, 1, 'access_token', '"47d6a146f9b5db2c7da2ce2b690ef19b"'),
	(38, '2025-07-21 16:45:08', '2025-07-22 20:55:10', 1, 1, 'shown_demo_accounts_create_asset', 'true'),
	(39, '2025-07-21 16:49:18', '2025-07-22 20:55:10', 1, 1, 'shown_demo_transactions_create_withdrawal', 'true'),
	(40, '2025-07-21 16:53:19', '2025-07-22 21:54:08', 1, 1, 'login_ip_history', '[{"ip":"172.18.0.1","time":"2025-07-22 21:54:08","notified":true}]'),
	(41, '2025-07-22 21:04:14', '2025-07-23 14:09:36', 1, 1, 'shown_demo_budgets_index', 'false'),
	(42, '2025-07-22 21:04:36', '2025-07-23 14:09:36', 1, 1, 'shown_demo_reports_index', 'true'),
	(43, '2025-07-22 21:59:30', '2025-07-23 14:09:36', 1, 1, 'shown_demo_reports_report_category', 'true'),
	(44, '2025-07-22 22:01:07', '2025-07-23 14:09:36', 1, 1, 'shown_demo_transactions_create_deposit', 'true'),
	(45, '2025-07-22 22:02:47', '2025-07-23 14:09:36', 1, 1, 'shown_demo_piggy-banks_index', 'false'),
	(46, '2025-07-22 22:03:13', '2025-07-23 14:09:36', 1, 1, 'shown_demo_rules_index', 'false');

-- Copiando estrutura para tabela firefly.recurrences
CREATE TABLE IF NOT EXISTS `recurrences` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `user_id` int(10) unsigned NOT NULL,
  `user_group_id` bigint(20) unsigned DEFAULT NULL,
  `transaction_type_id` int(10) unsigned NOT NULL,
  `title` varchar(1024) NOT NULL,
  `description` text NOT NULL,
  `first_date` date NOT NULL,
  `first_date_tz` varchar(50) DEFAULT NULL,
  `repeat_until` date DEFAULT NULL,
  `repeat_until_tz` varchar(50) DEFAULT NULL,
  `latest_date` date DEFAULT NULL,
  `latest_date_tz` varchar(50) DEFAULT NULL,
  `repetitions` smallint(5) unsigned NOT NULL,
  `apply_rules` tinyint(1) NOT NULL DEFAULT 1,
  `active` tinyint(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`id`),
  KEY `recurrences_user_id_foreign` (`user_id`),
  KEY `recurrences_transaction_type_id_foreign` (`transaction_type_id`),
  KEY `recurrences_to_ugi` (`user_group_id`),
  CONSTRAINT `recurrences_to_ugi` FOREIGN KEY (`user_group_id`) REFERENCES `user_groups` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `recurrences_transaction_type_id_foreign` FOREIGN KEY (`transaction_type_id`) REFERENCES `transaction_types` (`id`) ON DELETE CASCADE,
  CONSTRAINT `recurrences_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.recurrences: ~0 rows (aproximadamente)

-- Copiando estrutura para tabela firefly.recurrences_meta
CREATE TABLE IF NOT EXISTS `recurrences_meta` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `recurrence_id` int(10) unsigned NOT NULL,
  `name` varchar(50) NOT NULL,
  `value` text NOT NULL,
  PRIMARY KEY (`id`),
  KEY `recurrences_meta_recurrence_id_foreign` (`recurrence_id`),
  CONSTRAINT `recurrences_meta_recurrence_id_foreign` FOREIGN KEY (`recurrence_id`) REFERENCES `recurrences` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.recurrences_meta: ~0 rows (aproximadamente)

-- Copiando estrutura para tabela firefly.recurrences_repetitions
CREATE TABLE IF NOT EXISTS `recurrences_repetitions` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `recurrence_id` int(10) unsigned NOT NULL,
  `repetition_type` varchar(50) NOT NULL,
  `repetition_moment` varchar(50) NOT NULL,
  `repetition_skip` smallint(5) unsigned NOT NULL,
  `weekend` smallint(5) unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `recurrences_repetitions_recurrence_id_foreign` (`recurrence_id`),
  CONSTRAINT `recurrences_repetitions_recurrence_id_foreign` FOREIGN KEY (`recurrence_id`) REFERENCES `recurrences` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.recurrences_repetitions: ~0 rows (aproximadamente)

-- Copiando estrutura para tabela firefly.recurrences_transactions
CREATE TABLE IF NOT EXISTS `recurrences_transactions` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `recurrence_id` int(10) unsigned NOT NULL,
  `transaction_currency_id` int(10) unsigned NOT NULL,
  `transaction_type_id` int(10) unsigned DEFAULT NULL,
  `foreign_currency_id` int(10) unsigned DEFAULT NULL,
  `source_id` int(10) unsigned NOT NULL,
  `destination_id` int(10) unsigned NOT NULL,
  `amount` decimal(32,12) NOT NULL,
  `foreign_amount` decimal(32,12) DEFAULT NULL,
  `description` varchar(1024) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `recurrences_transactions_recurrence_id_foreign` (`recurrence_id`),
  KEY `recurrences_transactions_transaction_currency_id_foreign` (`transaction_currency_id`),
  KEY `recurrences_transactions_foreign_currency_id_foreign` (`foreign_currency_id`),
  KEY `recurrences_transactions_source_id_foreign` (`source_id`),
  KEY `recurrences_transactions_destination_id_foreign` (`destination_id`),
  KEY `type_foreign` (`transaction_type_id`),
  CONSTRAINT `recurrences_transactions_destination_id_foreign` FOREIGN KEY (`destination_id`) REFERENCES `accounts` (`id`) ON DELETE CASCADE,
  CONSTRAINT `recurrences_transactions_foreign_currency_id_foreign` FOREIGN KEY (`foreign_currency_id`) REFERENCES `transaction_currencies` (`id`) ON DELETE SET NULL,
  CONSTRAINT `recurrences_transactions_recurrence_id_foreign` FOREIGN KEY (`recurrence_id`) REFERENCES `recurrences` (`id`) ON DELETE CASCADE,
  CONSTRAINT `recurrences_transactions_source_id_foreign` FOREIGN KEY (`source_id`) REFERENCES `accounts` (`id`) ON DELETE CASCADE,
  CONSTRAINT `recurrences_transactions_transaction_currency_id_foreign` FOREIGN KEY (`transaction_currency_id`) REFERENCES `transaction_currencies` (`id`) ON DELETE CASCADE,
  CONSTRAINT `type_foreign` FOREIGN KEY (`transaction_type_id`) REFERENCES `transaction_types` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.recurrences_transactions: ~0 rows (aproximadamente)

-- Copiando estrutura para tabela firefly.roles
CREATE TABLE IF NOT EXISTS `roles` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `name` varchar(191) NOT NULL,
  `display_name` varchar(191) DEFAULT NULL,
  `description` varchar(191) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `roles_name_unique` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.roles: ~2 rows (aproximadamente)
REPLACE INTO `roles` (`id`, `created_at`, `updated_at`, `name`, `display_name`, `description`) VALUES
	(1, '2025-07-21 16:36:09', '2025-07-21 16:36:09', 'owner', 'Site Owner', 'User runs this instance of FF3'),
	(2, '2025-07-21 16:36:09', '2025-07-21 16:36:09', 'demo', 'Demo User', 'User is a demo user');

-- Copiando estrutura para tabela firefly.role_user
CREATE TABLE IF NOT EXISTS `role_user` (
  `user_id` int(10) unsigned NOT NULL,
  `role_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`user_id`,`role_id`),
  KEY `role_user_role_id_foreign` (`role_id`),
  CONSTRAINT `role_user_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `role_user_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.role_user: ~1 rows (aproximadamente)
REPLACE INTO `role_user` (`user_id`, `role_id`) VALUES
	(1, 1);

-- Copiando estrutura para tabela firefly.rt_meta
CREATE TABLE IF NOT EXISTS `rt_meta` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `rt_id` int(10) unsigned NOT NULL,
  `name` varchar(50) NOT NULL,
  `value` text NOT NULL,
  PRIMARY KEY (`id`),
  KEY `rt_meta_rt_id_foreign` (`rt_id`),
  CONSTRAINT `rt_meta_rt_id_foreign` FOREIGN KEY (`rt_id`) REFERENCES `recurrences_transactions` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.rt_meta: ~0 rows (aproximadamente)

-- Copiando estrutura para tabela firefly.rules
CREATE TABLE IF NOT EXISTS `rules` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `user_id` int(10) unsigned NOT NULL,
  `user_group_id` bigint(20) unsigned DEFAULT NULL,
  `rule_group_id` int(10) unsigned NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `order` int(10) unsigned NOT NULL DEFAULT 0,
  `active` tinyint(1) NOT NULL DEFAULT 1,
  `stop_processing` tinyint(1) NOT NULL DEFAULT 0,
  `strict` tinyint(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`id`),
  KEY `rules_user_id_foreign` (`user_id`),
  KEY `rules_rule_group_id_foreign` (`rule_group_id`),
  KEY `rules_to_ugi` (`user_group_id`),
  CONSTRAINT `rules_rule_group_id_foreign` FOREIGN KEY (`rule_group_id`) REFERENCES `rule_groups` (`id`) ON DELETE CASCADE,
  CONSTRAINT `rules_to_ugi` FOREIGN KEY (`user_group_id`) REFERENCES `user_groups` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `rules_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.rules: ~0 rows (aproximadamente)

-- Copiando estrutura para tabela firefly.rule_actions
CREATE TABLE IF NOT EXISTS `rule_actions` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `rule_id` int(10) unsigned NOT NULL,
  `action_type` varchar(50) NOT NULL,
  `action_value` varchar(255) NOT NULL,
  `order` int(10) unsigned NOT NULL DEFAULT 0,
  `active` tinyint(1) NOT NULL DEFAULT 1,
  `stop_processing` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `rule_actions_rule_id_foreign` (`rule_id`),
  CONSTRAINT `rule_actions_rule_id_foreign` FOREIGN KEY (`rule_id`) REFERENCES `rules` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.rule_actions: ~0 rows (aproximadamente)

-- Copiando estrutura para tabela firefly.rule_groups
CREATE TABLE IF NOT EXISTS `rule_groups` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `user_id` int(10) unsigned NOT NULL,
  `user_group_id` bigint(20) unsigned DEFAULT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `order` int(10) unsigned NOT NULL DEFAULT 0,
  `active` tinyint(1) NOT NULL DEFAULT 1,
  `stop_processing` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `rule_groups_user_id_foreign` (`user_id`),
  KEY `rule_groups_to_ugi` (`user_group_id`),
  CONSTRAINT `rule_groups_to_ugi` FOREIGN KEY (`user_group_id`) REFERENCES `user_groups` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `rule_groups_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.rule_groups: ~0 rows (aproximadamente)
REPLACE INTO `rule_groups` (`id`, `created_at`, `updated_at`, `deleted_at`, `user_id`, `user_group_id`, `title`, `description`, `order`, `active`, `stop_processing`) VALUES
	(1, '2025-07-22 22:03:13', '2025-07-22 22:03:13', NULL, 1, 1, 'Regras padrão', 'Todas as suas regras, não estão em um grupo específico.', 1, 1, 0);

-- Copiando estrutura para tabela firefly.rule_triggers
CREATE TABLE IF NOT EXISTS `rule_triggers` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `rule_id` int(10) unsigned NOT NULL,
  `trigger_type` varchar(50) NOT NULL,
  `trigger_value` varchar(255) NOT NULL,
  `order` int(10) unsigned NOT NULL DEFAULT 0,
  `active` tinyint(1) NOT NULL DEFAULT 1,
  `stop_processing` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `rule_triggers_rule_id_foreign` (`rule_id`),
  CONSTRAINT `rule_triggers_rule_id_foreign` FOREIGN KEY (`rule_id`) REFERENCES `rules` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.rule_triggers: ~0 rows (aproximadamente)

-- Copiando estrutura para tabela firefly.sessions
CREATE TABLE IF NOT EXISTS `sessions` (
  `id` varchar(191) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` text NOT NULL,
  `last_activity` int(11) NOT NULL,
  UNIQUE KEY `sessions_id_unique` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.sessions: ~0 rows (aproximadamente)

-- Copiando estrutura para tabela firefly.tags
CREATE TABLE IF NOT EXISTS `tags` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `user_id` int(10) unsigned NOT NULL,
  `user_group_id` bigint(20) unsigned DEFAULT NULL,
  `tag` varchar(1024) NOT NULL,
  `tag_mode` varchar(1024) NOT NULL,
  `date` date DEFAULT NULL,
  `date_tz` varchar(50) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `latitude` decimal(12,8) DEFAULT NULL,
  `longitude` decimal(12,8) DEFAULT NULL,
  `zoomLevel` smallint(5) unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `tags_user_id_foreign` (`user_id`),
  KEY `tags_to_ugi` (`user_group_id`),
  CONSTRAINT `tags_to_ugi` FOREIGN KEY (`user_group_id`) REFERENCES `user_groups` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `tags_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.tags: ~13 rows (aproximadamente)
REPLACE INTO `tags` (`id`, `created_at`, `updated_at`, `deleted_at`, `user_id`, `user_group_id`, `tag`, `tag_mode`, `date`, `date_tz`, `description`, `latitude`, `longitude`, `zoomLevel`) VALUES
	(1, '2025-07-21 17:00:03', '2025-07-22 20:55:10', NULL, 1, 1, 'Alquimia Industria', 'nothing', NULL, 'America/Sao_Paulo', NULL, NULL, NULL, NULL),
	(2, '2025-07-22 21:22:30', '2025-07-23 14:09:36', NULL, 1, 1, '2/3', 'nothing', NULL, 'America/Sao_Paulo', NULL, NULL, NULL, NULL),
	(3, '2025-07-22 21:27:15', '2025-07-23 14:09:36', NULL, 1, 1, '3/5', 'nothing', NULL, 'America/Sao_Paulo', NULL, NULL, NULL, NULL),
	(4, '2025-07-22 21:32:02', '2025-07-23 14:09:36', NULL, 1, 1, '4/4', 'nothing', NULL, 'America/Sao_Paulo', NULL, NULL, NULL, NULL),
	(5, '2025-07-22 21:34:45', '2025-07-23 14:09:36', NULL, 1, 1, '2/4', 'nothing', NULL, 'America/Sao_Paulo', NULL, NULL, NULL, NULL),
	(6, '2025-07-22 21:37:45', '2025-07-23 14:09:36', NULL, 1, 1, '1/4', 'nothing', NULL, 'America/Sao_Paulo', NULL, NULL, NULL, NULL),
	(7, '2025-07-22 21:44:41', '2025-07-23 14:09:36', NULL, 1, 1, '1/2', 'nothing', NULL, 'America/Sao_Paulo', NULL, NULL, NULL, NULL),
	(8, '2025-07-22 21:46:45', '2025-07-23 14:09:36', NULL, 1, 1, '1/1', 'nothing', NULL, 'America/Sao_Paulo', NULL, NULL, NULL, NULL),
	(9, '2025-07-22 22:11:07', '2025-07-23 14:09:36', NULL, 1, 1, '3/3', 'nothing', NULL, 'America/Sao_Paulo', NULL, NULL, NULL, NULL),
	(10, '2025-07-22 22:14:59', '2025-07-23 14:09:36', NULL, 1, 1, '3/4', 'nothing', NULL, 'America/Sao_Paulo', NULL, NULL, NULL, NULL),
	(11, '2025-08-04 20:52:36', '2025-08-05 19:21:54', NULL, 1, 1, '2/2', 'nothing', NULL, 'America/Sao_Paulo', NULL, NULL, NULL, NULL),
	(12, '2025-08-04 21:19:07', '2025-08-05 19:21:54', NULL, 1, 1, '11/16', 'nothing', NULL, 'America/Sao_Paulo', NULL, NULL, NULL, NULL),
	(13, '2025-08-04 21:35:36', '2025-08-05 19:21:54', NULL, 1, 1, '30/42', 'nothing', NULL, 'America/Sao_Paulo', NULL, NULL, NULL, NULL);

-- Copiando estrutura para tabela firefly.tag_transaction_journal
CREATE TABLE IF NOT EXISTS `tag_transaction_journal` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `tag_id` int(10) unsigned NOT NULL,
  `transaction_journal_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `tag_transaction_journal_tag_id_transaction_journal_id_unique` (`tag_id`,`transaction_journal_id`),
  KEY `tag_transaction_journal_transaction_journal_id_foreign` (`transaction_journal_id`),
  CONSTRAINT `tag_transaction_journal_tag_id_foreign` FOREIGN KEY (`tag_id`) REFERENCES `tags` (`id`) ON DELETE CASCADE,
  CONSTRAINT `tag_transaction_journal_transaction_journal_id_foreign` FOREIGN KEY (`transaction_journal_id`) REFERENCES `transaction_journals` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.tag_transaction_journal: ~19 rows (aproximadamente)
REPLACE INTO `tag_transaction_journal` (`id`, `tag_id`, `transaction_journal_id`) VALUES
	(2, 2, 2),
	(4, 4, 4),
	(5, 5, 5),
	(6, 6, 6),
	(7, 5, 7),
	(8, 7, 8),
	(9, 8, 9),
	(10, 9, 10),
	(11, 10, 11),
	(12, 9, 12),
	(13, 11, 13),
	(14, 3, 14),
	(15, 9, 1),
	(16, 12, 16),
	(17, 5, 17),
	(18, 2, 18),
	(19, 2, 19),
	(20, 5, 20),
	(21, 8, 21),
	(22, 13, 22);

-- Copiando estrutura para tabela firefly.transactions
CREATE TABLE IF NOT EXISTS `transactions` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `reconciled` tinyint(1) NOT NULL DEFAULT 0,
  `account_id` int(10) unsigned NOT NULL,
  `transaction_journal_id` int(10) unsigned NOT NULL,
  `description` varchar(1024) DEFAULT NULL,
  `transaction_currency_id` int(10) unsigned DEFAULT NULL,
  `amount` decimal(32,12) NOT NULL,
  `balance_before` decimal(32,12) DEFAULT NULL,
  `balance_after` decimal(32,12) DEFAULT NULL,
  `balance_dirty` tinyint(1) NOT NULL DEFAULT 1,
  `foreign_amount` decimal(32,12) DEFAULT NULL,
  `foreign_currency_id` int(10) unsigned DEFAULT NULL,
  `identifier` smallint(5) unsigned NOT NULL DEFAULT 0,
  `native_amount` decimal(32,12) DEFAULT NULL,
  `native_foreign_amount` decimal(32,12) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `transactions_account_id_index` (`account_id`),
  KEY `transactions_transaction_journal_id_index` (`transaction_journal_id`),
  KEY `transactions_transaction_currency_id_index` (`transaction_currency_id`),
  KEY `transactions_foreign_currency_id_index` (`foreign_currency_id`),
  CONSTRAINT `transactions_account_id_foreign` FOREIGN KEY (`account_id`) REFERENCES `accounts` (`id`) ON DELETE CASCADE,
  CONSTRAINT `transactions_foreign_currency_id_foreign` FOREIGN KEY (`foreign_currency_id`) REFERENCES `transaction_currencies` (`id`) ON DELETE SET NULL,
  CONSTRAINT `transactions_transaction_currency_id_foreign` FOREIGN KEY (`transaction_currency_id`) REFERENCES `transaction_currencies` (`id`) ON DELETE SET NULL,
  CONSTRAINT `transactions_transaction_journal_id_foreign` FOREIGN KEY (`transaction_journal_id`) REFERENCES `transaction_journals` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=45 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.transactions: ~43 rows (aproximadamente)
REPLACE INTO `transactions` (`id`, `created_at`, `updated_at`, `deleted_at`, `reconciled`, `account_id`, `transaction_journal_id`, `description`, `transaction_currency_id`, `amount`, `balance_before`, `balance_after`, `balance_dirty`, `foreign_amount`, `foreign_currency_id`, `identifier`, `native_amount`, `native_foreign_amount`) VALUES
	(1, '2025-07-21 17:00:03', '2025-08-04 21:10:22', NULL, 0, 9, 1, NULL, 13, -5933.340000000000, 0.000000000000, -5933.340000000000, 0, NULL, NULL, 0, NULL, NULL),
	(2, '2025-07-21 17:00:03', '2025-08-04 21:10:22', NULL, 0, 8, 1, NULL, 13, 5933.340000000000, 0.000000000000, 5933.340000000000, 0, NULL, NULL, 0, NULL, NULL),
	(3, '2025-07-22 21:22:30', '2025-08-04 21:09:44', NULL, 0, 12, 2, NULL, 13, -221.920000000000, 0.000000000000, -221.920000000000, 1, NULL, NULL, 0, NULL, NULL),
	(4, '2025-07-22 21:22:30', '2025-08-04 21:10:22', NULL, 0, 8, 2, NULL, 13, 221.920000000000, 5933.340000000000, 6155.260000000000, 0, NULL, NULL, 0, NULL, NULL),
	(5, '2025-07-22 21:26:16', '2025-08-04 21:10:22', '2025-08-04 21:10:22', 0, 9, 3, NULL, 13, -2400.000000000000, -5933.340000000000, -8333.340000000000, 0, NULL, NULL, 0, NULL, NULL),
	(6, '2025-07-22 21:26:16', '2025-08-04 21:10:22', '2025-08-04 21:10:22', 0, 8, 3, NULL, 13, 2400.000000000000, 6155.260000000000, 8555.260000000000, 0, NULL, NULL, 0, NULL, NULL),
	(7, '2025-07-22 21:32:02', '2025-08-04 21:10:22', NULL, 0, 9, 4, NULL, 13, -3330.000000000000, -5933.340000000000, -9263.340000000000, 0, NULL, NULL, 0, NULL, NULL),
	(8, '2025-07-22 21:32:02', '2025-08-04 21:10:22', NULL, 0, 8, 4, NULL, 13, 3330.000000000000, 6155.260000000000, 9485.260000000000, 0, NULL, NULL, 0, NULL, NULL),
	(9, '2025-07-22 21:34:45', '2025-08-04 21:10:22', NULL, 0, 9, 5, NULL, 13, -3437.500000000000, -9263.340000000000, -12700.840000000000, 0, NULL, NULL, 0, NULL, NULL),
	(10, '2025-07-22 21:34:45', '2025-08-04 21:10:22', NULL, 0, 8, 5, NULL, 13, 3437.500000000000, 9485.260000000000, 12922.760000000000, 0, NULL, NULL, 0, NULL, NULL),
	(11, '2025-07-22 21:37:45', '2025-08-04 21:10:22', NULL, 0, 9, 6, NULL, 13, -2164.690000000000, -12700.840000000000, -14865.530000000000, 0, NULL, NULL, 0, NULL, NULL),
	(12, '2025-07-22 21:37:45', '2025-08-04 21:10:22', NULL, 0, 8, 6, NULL, 13, 2164.690000000000, 12922.760000000000, 15087.450000000000, 0, NULL, NULL, 0, NULL, NULL),
	(13, '2025-07-22 21:39:55', '2025-08-04 21:10:22', NULL, 0, 9, 7, NULL, 13, -1532.890000000000, -14865.530000000000, -16398.420000000000, 0, NULL, NULL, 0, NULL, NULL),
	(14, '2025-07-22 21:39:55', '2025-08-04 21:10:22', NULL, 0, 8, 7, NULL, 13, 1532.890000000000, 15087.450000000000, 16620.340000000000, 0, NULL, NULL, 0, NULL, NULL),
	(15, '2025-07-22 21:44:41', '2025-07-22 21:58:27', NULL, 0, 13, 8, NULL, 13, -2666.670000000000, 0.000000000000, -2666.670000000000, 0, NULL, NULL, 0, NULL, NULL),
	(16, '2025-07-22 21:44:41', '2025-08-04 21:10:22', NULL, 0, 8, 8, NULL, 13, 2666.670000000000, 16620.340000000000, 19287.010000000000, 0, NULL, NULL, 0, NULL, NULL),
	(17, '2025-07-22 21:46:45', '2025-08-04 21:10:22', NULL, 0, 9, 9, NULL, 13, -545.200000000000, -16398.420000000000, -16943.620000000000, 0, NULL, NULL, 0, NULL, NULL),
	(18, '2025-07-22 21:46:45', '2025-08-04 21:10:22', NULL, 0, 8, 9, NULL, 13, 545.200000000000, 19287.010000000000, 19832.210000000000, 0, NULL, NULL, 0, NULL, NULL),
	(19, '2025-07-22 22:11:07', '2025-07-22 22:11:07', NULL, 0, 12, 10, NULL, 13, -1558.750000000000, NULL, NULL, 1, NULL, NULL, 0, NULL, NULL),
	(20, '2025-07-22 22:11:07', '2025-08-04 21:10:22', NULL, 0, 8, 10, NULL, 13, 1558.750000000000, 19832.210000000000, 21390.960000000000, 0, NULL, NULL, 0, NULL, NULL),
	(21, '2025-07-22 22:14:59', '2025-08-04 20:54:36', NULL, 0, 12, 11, NULL, 13, -4242.750000000000, NULL, NULL, 1, NULL, NULL, 0, NULL, NULL),
	(22, '2025-07-22 22:14:59', '2025-08-04 21:10:22', NULL, 0, 8, 11, NULL, 13, 4242.750000000000, 21390.960000000000, 25633.710000000000, 0, NULL, NULL, 0, NULL, NULL),
	(23, '2025-08-04 20:50:17', '2025-08-04 20:50:17', NULL, 0, 12, 12, NULL, 13, -1476.800000000000, NULL, NULL, 1, NULL, NULL, 0, NULL, NULL),
	(24, '2025-08-04 20:50:17', '2025-08-04 21:10:22', NULL, 0, 8, 12, NULL, 13, 1476.800000000000, 25633.710000000000, 27110.510000000000, 0, NULL, NULL, 0, NULL, NULL),
	(25, '2025-08-04 20:52:36', '2025-08-04 21:10:22', NULL, 0, 9, 13, NULL, 13, -2119.070000000000, -16943.620000000000, -19062.690000000000, 0, NULL, NULL, 0, NULL, NULL),
	(26, '2025-08-04 20:52:36', '2025-08-04 21:10:22', NULL, 0, 8, 13, NULL, 13, 2119.070000000000, 27110.510000000000, 29229.580000000000, 0, NULL, NULL, 0, NULL, NULL),
	(27, '2025-08-04 21:02:02', '2025-08-04 21:20:31', NULL, 0, 12, 14, NULL, 13, -2400.000000000000, NULL, NULL, 1, NULL, NULL, 0, NULL, NULL),
	(28, '2025-08-04 21:02:02', '2025-08-04 21:20:31', NULL, 0, 8, 14, NULL, 13, 2400.000000000000, NULL, NULL, 1, NULL, NULL, 0, NULL, NULL),
	(29, '2025-08-04 21:15:24', '2025-08-04 21:20:57', NULL, 0, 12, 15, NULL, 13, -200.000000000000, NULL, NULL, 1, NULL, NULL, 0, NULL, NULL),
	(30, '2025-08-04 21:15:24', '2025-08-04 21:20:57', NULL, 0, 8, 15, NULL, 13, 200.000000000000, NULL, NULL, 1, NULL, NULL, 0, NULL, NULL),
	(31, '2025-08-04 21:19:07', '2025-08-04 21:19:44', NULL, 0, 12, 16, NULL, 13, -1476.800000000000, 0.000000000000, -1476.800000000000, 0, NULL, NULL, 0, NULL, NULL),
	(32, '2025-08-04 21:19:07', '2025-08-04 21:19:44', NULL, 0, 8, 16, NULL, 13, 1476.800000000000, 0.000000000000, 1476.800000000000, 0, NULL, NULL, 0, NULL, NULL),
	(33, '2025-08-04 21:23:17', '2025-08-04 21:26:44', NULL, 0, 9, 17, NULL, 13, -2363.000000000000, NULL, NULL, 1, NULL, NULL, 0, NULL, NULL),
	(34, '2025-08-04 21:23:17', '2025-08-04 21:26:44', NULL, 0, 8, 17, NULL, 13, 2363.000000000000, NULL, NULL, 1, NULL, NULL, 0, NULL, NULL),
	(35, '2025-08-04 21:26:13', '2025-08-04 21:26:13', NULL, 0, 9, 18, NULL, 13, -5933.330000000000, NULL, NULL, 1, NULL, NULL, 0, NULL, NULL),
	(36, '2025-08-04 21:26:13', '2025-08-04 21:26:13', NULL, 0, 8, 18, NULL, 13, 5933.330000000000, NULL, NULL, 1, NULL, NULL, 0, NULL, NULL),
	(37, '2025-08-04 21:28:45', '2025-08-04 21:28:45', NULL, 0, 9, 19, NULL, 13, -5933.330000000000, NULL, NULL, 1, NULL, NULL, 0, NULL, NULL),
	(38, '2025-08-04 21:28:45', '2025-08-04 21:28:45', NULL, 0, 8, 19, NULL, 13, 5933.330000000000, NULL, NULL, 1, NULL, NULL, 0, NULL, NULL),
	(39, '2025-08-04 21:30:52', '2025-08-04 21:30:52', NULL, 0, 9, 20, NULL, 13, -2742.190000000000, NULL, NULL, 1, NULL, NULL, 0, NULL, NULL),
	(40, '2025-08-04 21:30:52', '2025-08-04 21:36:23', NULL, 0, 8, 20, NULL, 13, 2742.190000000000, 0.000000000000, 2742.190000000000, 0, NULL, NULL, 0, NULL, NULL),
	(41, '2025-08-04 21:33:10', '2025-08-04 21:33:10', NULL, 0, 13, 21, NULL, 13, -338.170000000000, NULL, NULL, 1, NULL, NULL, 0, NULL, NULL),
	(42, '2025-08-04 21:33:10', '2025-08-04 21:36:23', NULL, 0, 8, 21, NULL, 13, 338.170000000000, 2742.190000000000, 3080.360000000000, 0, NULL, NULL, 0, NULL, NULL),
	(43, '2025-08-04 21:35:36', '2025-08-04 21:36:23', NULL, 0, 12, 22, NULL, 13, -4323.790000000000, -1476.800000000000, -5800.590000000000, 0, NULL, NULL, 0, NULL, NULL),
	(44, '2025-08-04 21:35:36', '2025-08-04 21:36:23', NULL, 0, 8, 22, NULL, 13, 4323.790000000000, 3080.360000000000, 7404.150000000000, 0, NULL, NULL, 0, NULL, NULL);

-- Copiando estrutura para tabela firefly.transaction_currencies
CREATE TABLE IF NOT EXISTS `transaction_currencies` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `enabled` tinyint(1) NOT NULL DEFAULT 0,
  `code` varchar(51) NOT NULL,
  `name` varchar(255) NOT NULL,
  `symbol` varchar(51) NOT NULL,
  `decimal_places` smallint(5) unsigned NOT NULL DEFAULT 2,
  PRIMARY KEY (`id`),
  UNIQUE KEY `transaction_currencies_code_unique` (`code`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.transaction_currencies: ~30 rows (aproximadamente)
REPLACE INTO `transaction_currencies` (`id`, `created_at`, `updated_at`, `deleted_at`, `enabled`, `code`, `name`, `symbol`, `decimal_places`) VALUES
	(1, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, 1, 'EUR', 'Euro', '€', 2),
	(2, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, 0, 'HUF', 'Hungarian forint', 'Ft', 2),
	(3, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, 0, 'GBP', 'British Pound', '£', 2),
	(4, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, 0, 'UAH', 'Ukrainian hryvnia', '₴', 2),
	(5, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, 0, 'PLN', 'Polish złoty', 'zł', 2),
	(6, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, 0, 'TRY', 'Turkish lira', '₺', 2),
	(7, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, 0, 'DKK', 'Dansk krone', 'kr.', 2),
	(8, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, 0, 'ISK', 'Íslensk króna', 'kr.', 2),
	(9, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, 0, 'NOK', 'Norsk krone', 'kr.', 2),
	(10, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, 0, 'SEK', 'Svensk krona', 'kr.', 2),
	(11, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, 0, 'RON', 'Romanian leu', 'lei', 2),
	(12, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, 0, 'USD', 'US Dollar', '$', 2),
	(13, '2025-07-21 16:36:09', '2025-07-21 16:41:04', NULL, 1, 'BRL', 'Brazilian real', 'R$', 2),
	(14, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, 0, 'CAD', 'Canadian dollar', 'C$', 2),
	(15, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, 0, 'MXN', 'Mexican peso', 'MX$', 2),
	(16, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, 0, 'IDR', 'Indonesian rupiah', 'Rp', 2),
	(17, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, 0, 'AUD', 'Australian dollar', 'A$', 2),
	(18, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, 0, 'NZD', 'New Zealand dollar', 'NZ$', 2),
	(19, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, 0, 'EGP', 'Egyptian pound', 'E£', 2),
	(20, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, 0, 'MAD', 'Moroccan dirham', 'DH', 2),
	(21, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, 0, 'ZAR', 'South African rand', 'R', 2),
	(22, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, 0, 'JPY', 'Japanese yen', '¥', 0),
	(23, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, 0, 'CNY', 'Chinese yuan', '¥', 2),
	(24, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, 0, 'RUB', 'Russian ruble', '₽', 2),
	(25, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, 0, 'INR', 'Indian rupee', '₹', 2),
	(26, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, 0, 'ILS', 'Israeli new shekel', '₪', 2),
	(27, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, 0, 'CHF', 'Swiss franc', 'CHF', 2),
	(28, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, 0, 'HRK', 'Croatian kuna', 'kn', 2),
	(29, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, 0, 'HKD', 'Hong Kong dollar', 'HK$', 2),
	(30, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, 0, 'CZK', 'Czech koruna', 'Kč', 2);

-- Copiando estrutura para tabela firefly.transaction_currency_user
CREATE TABLE IF NOT EXISTS `transaction_currency_user` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `user_id` int(10) unsigned NOT NULL,
  `transaction_currency_id` int(10) unsigned NOT NULL,
  `user_default` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_combo` (`user_id`,`transaction_currency_id`),
  KEY `transaction_currency_user_transaction_currency_id_foreign` (`transaction_currency_id`),
  CONSTRAINT `transaction_currency_user_transaction_currency_id_foreign` FOREIGN KEY (`transaction_currency_id`) REFERENCES `transaction_currencies` (`id`) ON DELETE CASCADE,
  CONSTRAINT `transaction_currency_user_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.transaction_currency_user: ~0 rows (aproximadamente)

-- Copiando estrutura para tabela firefly.transaction_currency_user_group
CREATE TABLE IF NOT EXISTS `transaction_currency_user_group` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `user_group_id` bigint(20) unsigned NOT NULL,
  `transaction_currency_id` int(10) unsigned NOT NULL,
  `group_default` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_combo_ug` (`user_group_id`,`transaction_currency_id`),
  KEY `transaction_currency_user_group_transaction_currency_id_foreign` (`transaction_currency_id`),
  CONSTRAINT `transaction_currency_user_group_transaction_currency_id_foreign` FOREIGN KEY (`transaction_currency_id`) REFERENCES `transaction_currencies` (`id`) ON DELETE CASCADE,
  CONSTRAINT `transaction_currency_user_group_user_group_id_foreign` FOREIGN KEY (`user_group_id`) REFERENCES `user_groups` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.transaction_currency_user_group: ~2 rows (aproximadamente)
REPLACE INTO `transaction_currency_user_group` (`id`, `created_at`, `updated_at`, `user_group_id`, `transaction_currency_id`, `group_default`) VALUES
	(1, '2025-07-21 16:39:12', '2025-07-21 16:41:04', 1, 1, 0),
	(3, '2025-07-21 16:41:04', '2025-07-21 16:41:04', 1, 13, 1);

-- Copiando estrutura para tabela firefly.transaction_groups
CREATE TABLE IF NOT EXISTS `transaction_groups` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `user_id` int(10) unsigned NOT NULL,
  `user_group_id` bigint(20) unsigned DEFAULT NULL,
  `title` varchar(1024) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `transaction_groups_user_id_index` (`user_id`),
  KEY `transaction_groups_user_group_id_index` (`user_group_id`),
  CONSTRAINT `transaction_groups_to_ugi` FOREIGN KEY (`user_group_id`) REFERENCES `user_groups` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `transaction_groups_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.transaction_groups: ~22 rows (aproximadamente)
REPLACE INTO `transaction_groups` (`id`, `created_at`, `updated_at`, `deleted_at`, `user_id`, `user_group_id`, `title`) VALUES
	(1, '2025-07-21 17:00:03', '2025-08-04 21:08:34', NULL, 1, 1, NULL),
	(2, '2025-07-22 21:22:30', '2025-08-04 21:09:44', NULL, 1, 1, NULL),
	(3, '2025-07-22 21:26:16', '2025-08-04 21:10:22', '2025-08-04 21:10:22', 1, 1, NULL),
	(4, '2025-07-22 21:32:02', '2025-07-22 21:32:02', NULL, 1, 1, NULL),
	(5, '2025-07-22 21:34:45', '2025-07-22 21:34:45', NULL, 1, 1, NULL),
	(6, '2025-07-22 21:37:45', '2025-07-22 21:37:45', NULL, 1, 1, NULL),
	(7, '2025-07-22 21:39:55', '2025-07-22 21:39:55', NULL, 1, 1, NULL),
	(8, '2025-07-22 21:44:41', '2025-07-22 21:44:41', NULL, 1, 1, NULL),
	(9, '2025-07-22 21:46:45', '2025-07-22 21:46:45', NULL, 1, 1, NULL),
	(10, '2025-07-22 22:11:07', '2025-07-22 22:11:07', NULL, 1, 1, NULL),
	(11, '2025-07-22 22:14:59', '2025-08-04 20:54:36', NULL, 1, 1, NULL),
	(12, '2025-08-04 20:50:18', '2025-08-04 20:50:18', NULL, 1, 1, NULL),
	(13, '2025-08-04 20:52:36', '2025-08-04 20:52:36', NULL, 1, 1, NULL),
	(14, '2025-08-04 21:02:02', '2025-08-04 21:20:31', NULL, 1, 1, NULL),
	(15, '2025-08-04 21:15:24', '2025-08-04 21:20:57', NULL, 1, 1, NULL),
	(16, '2025-08-04 21:19:07', '2025-08-04 21:19:44', NULL, 1, 1, NULL),
	(17, '2025-08-04 21:23:17', '2025-08-04 21:26:44', NULL, 1, 1, NULL),
	(18, '2025-08-04 21:26:13', '2025-08-04 21:26:13', NULL, 1, 1, NULL),
	(19, '2025-08-04 21:28:45', '2025-08-04 21:28:45', NULL, 1, 1, NULL),
	(20, '2025-08-04 21:30:52', '2025-08-04 21:30:52', NULL, 1, 1, NULL),
	(21, '2025-08-04 21:33:10', '2025-08-04 21:33:10', NULL, 1, 1, NULL),
	(22, '2025-08-04 21:35:36', '2025-08-04 21:36:23', NULL, 1, 1, NULL);

-- Copiando estrutura para tabela firefly.transaction_journals
CREATE TABLE IF NOT EXISTS `transaction_journals` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `user_id` int(10) unsigned NOT NULL,
  `user_group_id` bigint(20) unsigned DEFAULT NULL,
  `transaction_type_id` int(10) unsigned NOT NULL,
  `transaction_group_id` int(10) unsigned DEFAULT NULL,
  `bill_id` int(10) unsigned DEFAULT NULL,
  `transaction_currency_id` int(10) unsigned DEFAULT NULL,
  `description` varchar(1024) NOT NULL,
  `date` datetime NOT NULL,
  `date_tz` varchar(50) DEFAULT NULL,
  `interest_date` date DEFAULT NULL,
  `book_date` date DEFAULT NULL,
  `process_date` date DEFAULT NULL,
  `order` int(10) unsigned NOT NULL DEFAULT 0,
  `tag_count` int(10) unsigned NOT NULL,
  `encrypted` tinyint(1) NOT NULL DEFAULT 1,
  `completed` tinyint(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`id`),
  KEY `transaction_journals_user_id_index` (`user_id`),
  KEY `transaction_journals_user_group_id_index` (`user_group_id`),
  KEY `transaction_journals_date_index` (`date`),
  KEY `transaction_journals_transaction_group_id_index` (`transaction_group_id`),
  KEY `transaction_journals_transaction_type_id_index` (`transaction_type_id`),
  KEY `transaction_journals_transaction_currency_id_index` (`transaction_currency_id`),
  KEY `transaction_journals_bill_id_index` (`bill_id`),
  CONSTRAINT `transaction_journals_bill_id_foreign` FOREIGN KEY (`bill_id`) REFERENCES `bills` (`id`) ON DELETE SET NULL,
  CONSTRAINT `transaction_journals_to_ugi` FOREIGN KEY (`user_group_id`) REFERENCES `user_groups` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `transaction_journals_transaction_currency_id_foreign` FOREIGN KEY (`transaction_currency_id`) REFERENCES `transaction_currencies` (`id`) ON DELETE CASCADE,
  CONSTRAINT `transaction_journals_transaction_group_id_foreign` FOREIGN KEY (`transaction_group_id`) REFERENCES `transaction_groups` (`id`) ON DELETE CASCADE,
  CONSTRAINT `transaction_journals_transaction_type_id_foreign` FOREIGN KEY (`transaction_type_id`) REFERENCES `transaction_types` (`id`) ON DELETE CASCADE,
  CONSTRAINT `transaction_journals_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.transaction_journals: ~22 rows (aproximadamente)
REPLACE INTO `transaction_journals` (`id`, `created_at`, `updated_at`, `deleted_at`, `user_id`, `user_group_id`, `transaction_type_id`, `transaction_group_id`, `bill_id`, `transaction_currency_id`, `description`, `date`, `date_tz`, `interest_date`, `book_date`, `process_date`, `order`, `tag_count`, `encrypted`, `completed`) VALUES
	(1, '2025-07-21 17:00:03', '2025-08-04 21:08:34', NULL, 1, 1, 1, 1, NULL, 13, 'BOLETO ENTREPOSTO SÃO JOSÉ LTDA - 046.996.587/0001-31', '2025-08-04 00:00:00', 'America/Sao_Paulo', NULL, NULL, NULL, 0, 0, 1, 1),
	(2, '2025-07-22 21:22:30', '2025-08-04 21:09:44', NULL, 1, 1, 1, 2, NULL, 13, 'BOLETO SDB COMERCIO DE ALIMENTOS LTDA - 09.477.652/0116-35', '2025-08-04 00:00:00', 'America/Sao_Paulo', NULL, NULL, NULL, 0, 0, 1, 1),
	(3, '2025-07-22 21:26:16', '2025-08-04 21:10:22', '2025-08-04 21:10:22', 1, 1, 1, 3, NULL, 13, 'CHEQUE SERGIO DAS CAIXAS 000909', '2025-08-04 00:00:00', 'America/Sao_Paulo', NULL, NULL, NULL, 0, 0, 1, 1),
	(4, '2025-07-22 21:32:02', '2025-07-22 21:58:28', NULL, 1, 1, 1, 4, NULL, 13, 'BOLETO SABER QUIMICA LTDA - 10.351.268/0002-02', '2025-08-04 00:00:00', 'America/Sao_Paulo', NULL, NULL, NULL, 0, 0, 1, 1),
	(5, '2025-07-22 21:34:45', '2025-07-22 21:58:28', NULL, 1, 1, 1, 5, NULL, 13, 'BOLETO ELEVEN DISTRIBUIDORA DE EMBALAGENS LTDA - 58.095.510/0001-70', '2025-08-04 00:00:00', 'America/Sao_Paulo', NULL, NULL, NULL, 0, 0, 1, 1),
	(6, '2025-07-22 21:37:45', '2025-07-22 21:58:27', NULL, 1, 1, 1, 6, NULL, 13, 'BOLETO NOVO SOPRO INDUSTRIA E COM DE EMBALAGENS PLASTICAS EIRELI EPP - 11.244.447/0001-22', '2025-08-04 00:00:00', 'America/Sao_Paulo', NULL, NULL, NULL, 0, 0, 1, 1),
	(7, '2025-07-22 21:39:55', '2025-07-22 21:58:27', NULL, 1, 1, 1, 7, NULL, 13, 'BOLETO RNX FIDC MULTISSETORIAL LP - 12.813.212/0001-77', '2025-08-04 00:00:00', 'America/Sao_Paulo', NULL, NULL, NULL, 0, 0, 1, 1),
	(8, '2025-07-22 21:44:41', '2025-07-22 21:58:27', NULL, 1, 1, 1, 8, NULL, 13, 'BOLETO VONIX EVC INDUSTRIAL LTDA - 07.316.197/0001-11', '2025-08-04 00:00:00', 'America/Sao_Paulo', NULL, NULL, NULL, 0, 0, 1, 1),
	(9, '2025-07-22 21:46:45', '2025-07-22 21:58:27', NULL, 1, 1, 1, 9, NULL, 13, 'BOLETO RODONOVA TRANSPORTE E LOGISTICA LTDA - 43.861.118/0002-06', '2025-08-04 00:00:00', 'America/Sao_Paulo', NULL, NULL, NULL, 0, 0, 1, 1),
	(10, '2025-07-22 22:11:07', '2025-07-22 22:11:07', NULL, 1, 1, 1, 10, NULL, 13, 'CHEQUE CAMPINEIRA - 000897 - SICREDI', '2025-08-04 22:08:00', 'America/Sao_Paulo', NULL, NULL, NULL, 0, 0, 1, 1),
	(11, '2025-07-22 22:14:59', '2025-08-04 20:54:36', NULL, 1, 1, 1, 11, NULL, 13, 'CHEQUE FOX ESSENCIAS - SICREDI', '2025-08-04 22:12:00', 'America/Sao_Paulo', NULL, NULL, NULL, 0, 0, 1, 1),
	(12, '2025-08-04 20:50:17', '2025-08-04 20:50:18', NULL, 1, 1, 1, 12, NULL, 13, 'CHEQUE RAFAELA PAPEL - 000916 - SICREDI', '2025-08-05 20:36:00', 'America/Sao_Paulo', NULL, NULL, NULL, 0, 0, 1, 1),
	(13, '2025-08-04 20:52:36', '2025-08-04 20:52:36', NULL, 1, 1, 1, 13, NULL, 13, 'CHEQUE BETA PLAST - 000002 - SICREDI', '2025-08-05 20:50:00', 'America/Sao_Paulo', NULL, NULL, NULL, 0, 0, 1, 1),
	(14, '2025-08-04 21:02:01', '2025-08-04 21:20:31', NULL, 1, 1, 1, 14, NULL, 13, 'CHEQUE CAIXAS SERGIO - 000909 -SICREDI', '2025-08-02 20:59:00', 'America/Sao_Paulo', NULL, NULL, NULL, 0, 0, 1, 1),
	(15, '2025-08-04 21:15:24', '2025-08-04 21:20:56', NULL, 1, 1, 1, 15, NULL, 13, 'CARTÃO ATACADÃO VAGNER', '2025-08-05 21:12:00', 'America/Sao_Paulo', NULL, NULL, NULL, 0, 0, 1, 1),
	(16, '2025-08-04 21:19:07', '2025-08-04 21:19:44', NULL, 1, 1, 1, 16, NULL, 13, 'CHEQUE CAIXAS SR ADENILSON - 000871', '2025-08-06 21:15:00', 'America/Sao_Paulo', NULL, NULL, NULL, 0, 0, 1, 1),
	(17, '2025-08-04 21:23:17', '2025-08-04 21:26:44', NULL, 1, 1, 1, 17, NULL, 13, 'BOLETO NOVO SOPRO INDUSTRIA E COM DE EMBALAGENS PLASTICAS EIRELI EPP - 11.244.447/0001-22', '2025-08-06 21:21:00', 'America/Sao_Paulo', NULL, NULL, NULL, 0, 0, 1, 1),
	(18, '2025-08-04 21:26:13', '2025-08-04 21:26:13', NULL, 1, 1, 1, 18, NULL, 13, 'BOLETO ENTREPOSTO SÃO JOSÉ LTDA - 046.996.587/0001-31', '2025-08-04 21:23:00', 'America/Sao_Paulo', NULL, NULL, NULL, 0, 0, 1, 1),
	(19, '2025-08-04 21:28:45', '2025-08-04 21:28:45', NULL, 1, 1, 1, 19, NULL, 13, 'BOLETO ENTREPOSTO SÃO JOSÉ LTDA - 046.996.587/0001-31', '2025-08-06 21:27:00', 'America/Sao_Paulo', NULL, NULL, NULL, 0, 0, 1, 1),
	(20, '2025-08-04 21:30:52', '2025-08-04 21:30:52', NULL, 1, 1, 1, 20, NULL, 13, 'BOLETO NOVO SOPRO INDUSTRIA E COM DE EMBALAGENS PLASTICAS EIRELI EPP - 11.244.447/0001-22', '2025-08-07 21:29:00', 'America/Sao_Paulo', NULL, NULL, NULL, 0, 0, 1, 1),
	(21, '2025-08-04 21:33:10', '2025-08-04 21:33:10', NULL, 1, 1, 1, 21, NULL, 13, 'BOLETO EDP BANDEIRANTES LUZ LOJA', '2025-08-07 21:31:00', 'America/Sao_Paulo', NULL, NULL, NULL, 0, 0, 1, 1),
	(22, '2025-08-04 21:35:36', '2025-08-04 21:36:22', NULL, 1, 1, 1, 22, NULL, 13, 'EMPRESTIMO PRONAMP SICREDI', '2025-08-07 21:33:00', 'America/Sao_Paulo', NULL, NULL, NULL, 0, 0, 1, 1);

-- Copiando estrutura para tabela firefly.transaction_types
CREATE TABLE IF NOT EXISTS `transaction_types` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `type` varchar(50) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `transaction_types_type_unique` (`type`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.transaction_types: ~7 rows (aproximadamente)
REPLACE INTO `transaction_types` (`id`, `created_at`, `updated_at`, `deleted_at`, `type`) VALUES
	(1, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, 'Withdrawal'),
	(2, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, 'Deposit'),
	(3, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, 'Transfer'),
	(4, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, 'Opening balance'),
	(5, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, 'Reconciliation'),
	(6, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, 'Invalid'),
	(7, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, 'Liability credit');

-- Copiando estrutura para tabela firefly.users
CREATE TABLE IF NOT EXISTS `users` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `objectguid` char(36) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(60) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `reset` varchar(32) DEFAULT NULL,
  `blocked` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `blocked_code` varchar(25) DEFAULT NULL,
  `mfa_secret` varchar(50) DEFAULT NULL,
  `domain` varchar(191) DEFAULT NULL,
  `user_group_id` bigint(20) unsigned DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `type_user_group_id` (`user_group_id`),
  CONSTRAINT `type_user_group_id` FOREIGN KEY (`user_group_id`) REFERENCES `user_groups` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.users: ~1 rows (aproximadamente)
REPLACE INTO `users` (`id`, `objectguid`, `created_at`, `updated_at`, `email`, `password`, `remember_token`, `reset`, `blocked`, `blocked_code`, `mfa_secret`, `domain`, `user_group_id`) VALUES
	(1, NULL, '2025-07-21 16:39:11', '2025-07-21 16:39:12', 'vagner-rose@hotmail.com', '$2y$10$fU2DbOrBPrxDKTMYhyV7aOTZDQh.7ysYW8bwxGGxmKWdNiOunTtEu', 'IP24KcTNIshNDsujgskq5IaZ1o9nsEurKr9snBERpzYFame0dltZoJBVfssU', NULL, 0, NULL, NULL, NULL, 1);

-- Copiando estrutura para tabela firefly.user_groups
CREATE TABLE IF NOT EXISTS `user_groups` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `title` varchar(255) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_groups_title_unique` (`title`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.user_groups: ~0 rows (aproximadamente)
REPLACE INTO `user_groups` (`id`, `created_at`, `updated_at`, `deleted_at`, `title`) VALUES
	(1, '2025-07-21 16:39:12', '2025-07-21 16:39:12', NULL, 'vagner-rose@hotmail.com');

-- Copiando estrutura para tabela firefly.user_roles
CREATE TABLE IF NOT EXISTS `user_roles` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `title` varchar(255) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_roles_title_unique` (`title`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.user_roles: ~21 rows (aproximadamente)
REPLACE INTO `user_roles` (`id`, `created_at`, `updated_at`, `deleted_at`, `title`) VALUES
	(1, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, 'ro'),
	(2, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, 'mng_trx'),
	(3, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, 'mng_meta'),
	(4, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, 'read_budgets'),
	(5, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, 'read_piggies'),
	(6, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, 'read_subscriptions'),
	(7, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, 'read_rules'),
	(8, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, 'read_recurring'),
	(9, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, 'read_webhooks'),
	(10, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, 'read_currencies'),
	(11, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, 'mng_budgets'),
	(12, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, 'mng_piggies'),
	(13, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, 'mng_subscriptions'),
	(14, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, 'mng_rules'),
	(15, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, 'mng_recurring'),
	(16, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, 'mng_webhooks'),
	(17, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, 'mng_currencies'),
	(18, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, 'view_reports'),
	(19, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, 'view_memberships'),
	(20, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, 'full'),
	(21, '2025-07-21 16:36:09', '2025-07-21 16:36:09', NULL, 'owner');

-- Copiando estrutura para tabela firefly.webhooks
CREATE TABLE IF NOT EXISTS `webhooks` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `user_id` int(10) unsigned NOT NULL,
  `user_group_id` bigint(20) unsigned DEFAULT NULL,
  `title` varchar(255) NOT NULL,
  `secret` varchar(32) NOT NULL,
  `active` tinyint(1) NOT NULL DEFAULT 1,
  `trigger` smallint(5) unsigned NOT NULL,
  `response` smallint(5) unsigned NOT NULL,
  `delivery` smallint(5) unsigned NOT NULL,
  `url` varchar(1024) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `webhooks_user_id_foreign` (`user_id`),
  KEY `webhooks_title_index` (`title`),
  KEY `webhooks_secret_index` (`secret`),
  KEY `webhooks_to_ugi` (`user_group_id`),
  CONSTRAINT `webhooks_to_ugi` FOREIGN KEY (`user_group_id`) REFERENCES `user_groups` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `webhooks_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.webhooks: ~0 rows (aproximadamente)

-- Copiando estrutura para tabela firefly.webhook_attempts
CREATE TABLE IF NOT EXISTS `webhook_attempts` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `webhook_message_id` int(10) unsigned NOT NULL,
  `status_code` smallint(5) unsigned NOT NULL DEFAULT 0,
  `logs` longtext DEFAULT NULL,
  `response` longtext DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `webhook_attempts_webhook_message_id_foreign` (`webhook_message_id`),
  CONSTRAINT `webhook_attempts_webhook_message_id_foreign` FOREIGN KEY (`webhook_message_id`) REFERENCES `webhook_messages` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.webhook_attempts: ~0 rows (aproximadamente)

-- Copiando estrutura para tabela firefly.webhook_messages
CREATE TABLE IF NOT EXISTS `webhook_messages` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `deleted_at` timestamp NULL DEFAULT NULL,
  `sent` tinyint(1) NOT NULL DEFAULT 0,
  `errored` tinyint(1) NOT NULL DEFAULT 0,
  `webhook_id` int(10) unsigned NOT NULL,
  `uuid` varchar(64) NOT NULL,
  `message` longtext NOT NULL,
  PRIMARY KEY (`id`),
  KEY `webhook_messages_webhook_id_foreign` (`webhook_id`),
  CONSTRAINT `webhook_messages_webhook_id_foreign` FOREIGN KEY (`webhook_id`) REFERENCES `webhooks` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Copiando dados para a tabela firefly.webhook_messages: ~0 rows (aproximadamente)

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
