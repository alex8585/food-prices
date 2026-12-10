-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: mysql
-- Generation Time: Dec 10, 2026 at 10:58 AM
-- Server version: 8.4.7
-- PHP Version: 8.3.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `food_prices`
--
CREATE DATABASE IF NOT EXISTS `food_prices` DEFAULT CHARACTER SET utf8mb3 COLLATE utf8mb3_general_ci;
USE `food_prices`;

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('laravel-cache-livewire-rate-limiter:93e5a4904691ac45573af3d4c76cabc6008faf24', 'i:1;', 1796803157),
('laravel-cache-livewire-rate-limiter:93e5a4904691ac45573af3d4c76cabc6008faf24:timer', 'i:1796803157;', 1796803157),
('laravel-cache-roster:project:v5:3e24e72d6e854f6482c26769b37c754f', 'O:26:\"Laravel\\Roster\\ProjectScan\":10:{s:8:\"basePath\";s:25:\"/var/www/food_prices_app/\";s:3:\"php\";O:35:\"Laravel\\Roster\\Ecosystems\\Ecosystem\":2:{s:9:\"\0*\0byName\";a:118:{s:10:\"brick/math\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:10:\"brick/math\";s:10:\"\0*\0version\";s:5:\"1.0.0\";s:9:\"\0*\0source\";E:43:\"Laravel\\Roster\\Enums\\PackageSource:Composer\";s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:42:\"/var/www/food_prices_app/vendor/brick/math\";}s:31:\"carbonphp/carbon-doctrine-types\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:31:\"carbonphp/carbon-doctrine-types\";s:10:\"\0*\0version\";s:5:\"3.2.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:63:\"/var/www/food_prices_app/vendor/carbonphp/carbon-doctrine-types\";}s:23:\"dflydev/dot-access-data\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:23:\"dflydev/dot-access-data\";s:10:\"\0*\0version\";s:5:\"3.0.3\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:55:\"/var/www/food_prices_app/vendor/dflydev/dot-access-data\";}s:18:\"doctrine/inflector\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:18:\"doctrine/inflector\";s:10:\"\0*\0version\";s:5:\"2.1.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:50:\"/var/www/food_prices_app/vendor/doctrine/inflector\";}s:14:\"doctrine/lexer\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:14:\"doctrine/lexer\";s:10:\"\0*\0version\";s:5:\"3.0.3\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:46:\"/var/www/food_prices_app/vendor/doctrine/lexer\";}s:29:\"dragonmantank/cron-expression\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:29:\"dragonmantank/cron-expression\";s:10:\"\0*\0version\";s:5:\"3.6.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:61:\"/var/www/food_prices_app/vendor/dragonmantank/cron-expression\";}s:23:\"egulias/email-validator\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:23:\"egulias/email-validator\";s:10:\"\0*\0version\";s:5:\"4.0.5\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:55:\"/var/www/food_prices_app/vendor/egulias/email-validator\";}s:18:\"fruitcake/php-cors\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:18:\"fruitcake/php-cors\";s:10:\"\0*\0version\";s:5:\"1.4.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:50:\"/var/www/food_prices_app/vendor/fruitcake/php-cors\";}s:27:\"graham-campbell/result-type\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:27:\"graham-campbell/result-type\";s:10:\"\0*\0version\";s:5:\"1.2.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:59:\"/var/www/food_prices_app/vendor/graham-campbell/result-type\";}s:17:\"guzzlehttp/guzzle\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:17:\"guzzlehttp/guzzle\";s:10:\"\0*\0version\";s:5:\"8.6.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:49:\"/var/www/food_prices_app/vendor/guzzlehttp/guzzle\";}s:19:\"guzzlehttp/promises\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:19:\"guzzlehttp/promises\";s:10:\"\0*\0version\";s:5:\"3.2.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:51:\"/var/www/food_prices_app/vendor/guzzlehttp/promises\";}s:15:\"guzzlehttp/psr7\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:15:\"guzzlehttp/psr7\";s:10:\"\0*\0version\";s:5:\"3.6.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:47:\"/var/www/food_prices_app/vendor/guzzlehttp/psr7\";}s:23:\"guzzlehttp/uri-template\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:23:\"guzzlehttp/uri-template\";s:10:\"\0*\0version\";s:5:\"2.0.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:55:\"/var/www/food_prices_app/vendor/guzzlehttp/uri-template\";}s:17:\"laravel/framework\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:17:\"laravel/framework\";s:10:\"\0*\0version\";s:7:\"13.44.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:1;s:13:\"\0*\0constraint\";s:6:\"^13.17\";s:7:\"\0*\0path\";s:49:\"/var/www/food_prices_app/vendor/laravel/framework\";}s:15:\"laravel/prompts\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:15:\"laravel/prompts\";s:10:\"\0*\0version\";s:6:\"0.3.28\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:47:\"/var/www/food_prices_app/vendor/laravel/prompts\";}s:28:\"laravel/serializable-closure\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:28:\"laravel/serializable-closure\";s:10:\"\0*\0version\";s:5:\"2.2.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:60:\"/var/www/food_prices_app/vendor/laravel/serializable-closure\";}s:14:\"laravel/tinker\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:14:\"laravel/tinker\";s:10:\"\0*\0version\";s:5:\"3.2.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:1;s:13:\"\0*\0constraint\";s:4:\"^3.0\";s:7:\"\0*\0path\";s:46:\"/var/www/food_prices_app/vendor/laravel/tinker\";}s:17:\"league/commonmark\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:17:\"league/commonmark\";s:10:\"\0*\0version\";s:7:\"2.10.10\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:49:\"/var/www/food_prices_app/vendor/league/commonmark\";}s:13:\"league/config\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:13:\"league/config\";s:10:\"\0*\0version\";s:5:\"1.2.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:45:\"/var/www/food_prices_app/vendor/league/config\";}s:16:\"league/flysystem\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:16:\"league/flysystem\";s:10:\"\0*\0version\";s:6:\"3.36.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:48:\"/var/www/food_prices_app/vendor/league/flysystem\";}s:22:\"league/flysystem-local\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:22:\"league/flysystem-local\";s:10:\"\0*\0version\";s:6:\"3.35.3\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:54:\"/var/www/food_prices_app/vendor/league/flysystem-local\";}s:26:\"league/mime-type-detection\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:26:\"league/mime-type-detection\";s:10:\"\0*\0version\";s:6:\"1.17.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:58:\"/var/www/food_prices_app/vendor/league/mime-type-detection\";}s:10:\"league/uri\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:10:\"league/uri\";s:10:\"\0*\0version\";s:6:\"7.10.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:42:\"/var/www/food_prices_app/vendor/league/uri\";}s:21:\"league/uri-interfaces\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:21:\"league/uri-interfaces\";s:10:\"\0*\0version\";s:6:\"7.10.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:53:\"/var/www/food_prices_app/vendor/league/uri-interfaces\";}s:15:\"monolog/monolog\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:15:\"monolog/monolog\";s:10:\"\0*\0version\";s:6:\"3.13.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:47:\"/var/www/food_prices_app/vendor/monolog/monolog\";}s:13:\"nesbot/carbon\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:13:\"nesbot/carbon\";s:10:\"\0*\0version\";s:6:\"3.15.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:45:\"/var/www/food_prices_app/vendor/nesbot/carbon\";}s:12:\"nette/schema\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:12:\"nette/schema\";s:10:\"\0*\0version\";s:5:\"1.4.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:44:\"/var/www/food_prices_app/vendor/nette/schema\";}s:11:\"nette/utils\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:11:\"nette/utils\";s:10:\"\0*\0version\";s:5:\"4.1.6\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:43:\"/var/www/food_prices_app/vendor/nette/utils\";}s:16:\"nikic/php-parser\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:16:\"nikic/php-parser\";s:10:\"\0*\0version\";s:5:\"5.9.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:48:\"/var/www/food_prices_app/vendor/nikic/php-parser\";}s:19:\"nunomaduro/termwind\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:19:\"nunomaduro/termwind\";s:10:\"\0*\0version\";s:5:\"2.4.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:51:\"/var/www/food_prices_app/vendor/nunomaduro/termwind\";}s:19:\"phpoption/phpoption\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:19:\"phpoption/phpoption\";s:10:\"\0*\0version\";s:6:\"1.10.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:51:\"/var/www/food_prices_app/vendor/phpoption/phpoption\";}s:9:\"psr/clock\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:9:\"psr/clock\";s:10:\"\0*\0version\";s:5:\"1.0.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:41:\"/var/www/food_prices_app/vendor/psr/clock\";}s:13:\"psr/container\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:13:\"psr/container\";s:10:\"\0*\0version\";s:5:\"2.0.2\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:45:\"/var/www/food_prices_app/vendor/psr/container\";}s:20:\"psr/event-dispatcher\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:20:\"psr/event-dispatcher\";s:10:\"\0*\0version\";s:5:\"1.0.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:52:\"/var/www/food_prices_app/vendor/psr/event-dispatcher\";}s:15:\"psr/http-client\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:15:\"psr/http-client\";s:10:\"\0*\0version\";s:5:\"1.0.3\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:47:\"/var/www/food_prices_app/vendor/psr/http-client\";}s:16:\"psr/http-factory\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:16:\"psr/http-factory\";s:10:\"\0*\0version\";s:5:\"1.1.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:48:\"/var/www/food_prices_app/vendor/psr/http-factory\";}s:16:\"psr/http-message\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:16:\"psr/http-message\";s:10:\"\0*\0version\";s:3:\"2.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:48:\"/var/www/food_prices_app/vendor/psr/http-message\";}s:7:\"psr/log\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:7:\"psr/log\";s:10:\"\0*\0version\";s:5:\"3.0.2\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:39:\"/var/www/food_prices_app/vendor/psr/log\";}s:16:\"psr/simple-cache\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:16:\"psr/simple-cache\";s:10:\"\0*\0version\";s:5:\"3.0.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:48:\"/var/www/food_prices_app/vendor/psr/simple-cache\";}s:9:\"psy/psysh\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:9:\"psy/psysh\";s:10:\"\0*\0version\";s:7:\"0.12.24\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:41:\"/var/www/food_prices_app/vendor/psy/psysh\";}s:17:\"ramsey/collection\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:17:\"ramsey/collection\";s:10:\"\0*\0version\";s:5:\"2.1.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:49:\"/var/www/food_prices_app/vendor/ramsey/collection\";}s:11:\"ramsey/uuid\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:11:\"ramsey/uuid\";s:10:\"\0*\0version\";s:6:\"4.10.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:43:\"/var/www/food_prices_app/vendor/ramsey/uuid\";}s:13:\"symfony/clock\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:13:\"symfony/clock\";s:10:\"\0*\0version\";s:5:\"8.1.9\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:45:\"/var/www/food_prices_app/vendor/symfony/clock\";}s:15:\"symfony/console\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:15:\"symfony/console\";s:10:\"\0*\0version\";s:6:\"8.1.12\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:47:\"/var/www/food_prices_app/vendor/symfony/console\";}s:20:\"symfony/css-selector\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:20:\"symfony/css-selector\";s:10:\"\0*\0version\";s:6:\"8.1.10\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:1;s:13:\"\0*\0constraint\";s:4:\"^8.1\";s:7:\"\0*\0path\";s:52:\"/var/www/food_prices_app/vendor/symfony/css-selector\";}s:29:\"symfony/deprecation-contracts\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:29:\"symfony/deprecation-contracts\";s:10:\"\0*\0version\";s:5:\"3.8.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:61:\"/var/www/food_prices_app/vendor/symfony/deprecation-contracts\";}s:19:\"symfony/dom-crawler\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:19:\"symfony/dom-crawler\";s:10:\"\0*\0version\";s:6:\"8.1.10\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:1;s:13:\"\0*\0constraint\";s:4:\"^8.1\";s:7:\"\0*\0path\";s:51:\"/var/www/food_prices_app/vendor/symfony/dom-crawler\";}s:21:\"symfony/error-handler\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:21:\"symfony/error-handler\";s:10:\"\0*\0version\";s:6:\"8.1.10\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:53:\"/var/www/food_prices_app/vendor/symfony/error-handler\";}s:24:\"symfony/event-dispatcher\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:24:\"symfony/event-dispatcher\";s:10:\"\0*\0version\";s:5:\"8.1.5\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:56:\"/var/www/food_prices_app/vendor/symfony/event-dispatcher\";}s:34:\"symfony/event-dispatcher-contracts\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:34:\"symfony/event-dispatcher-contracts\";s:10:\"\0*\0version\";s:5:\"3.8.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:66:\"/var/www/food_prices_app/vendor/symfony/event-dispatcher-contracts\";}s:14:\"symfony/finder\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:14:\"symfony/finder\";s:10:\"\0*\0version\";s:6:\"8.1.12\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:46:\"/var/www/food_prices_app/vendor/symfony/finder\";}s:23:\"symfony/http-foundation\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:23:\"symfony/http-foundation\";s:10:\"\0*\0version\";s:6:\"8.1.12\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:55:\"/var/www/food_prices_app/vendor/symfony/http-foundation\";}s:19:\"symfony/http-kernel\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:19:\"symfony/http-kernel\";s:10:\"\0*\0version\";s:6:\"8.1.12\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:51:\"/var/www/food_prices_app/vendor/symfony/http-kernel\";}s:14:\"symfony/mailer\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:14:\"symfony/mailer\";s:10:\"\0*\0version\";s:6:\"8.1.12\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:46:\"/var/www/food_prices_app/vendor/symfony/mailer\";}s:12:\"symfony/mime\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:12:\"symfony/mime\";s:10:\"\0*\0version\";s:6:\"8.1.12\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:44:\"/var/www/food_prices_app/vendor/symfony/mime\";}s:22:\"symfony/polyfill-ctype\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:22:\"symfony/polyfill-ctype\";s:10:\"\0*\0version\";s:6:\"1.37.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:54:\"/var/www/food_prices_app/vendor/symfony/polyfill-ctype\";}s:30:\"symfony/polyfill-intl-grapheme\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:30:\"symfony/polyfill-intl-grapheme\";s:10:\"\0*\0version\";s:6:\"1.43.3\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:62:\"/var/www/food_prices_app/vendor/symfony/polyfill-intl-grapheme\";}s:25:\"symfony/polyfill-intl-idn\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:25:\"symfony/polyfill-intl-idn\";s:10:\"\0*\0version\";s:6:\"1.43.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:57:\"/var/www/food_prices_app/vendor/symfony/polyfill-intl-idn\";}s:32:\"symfony/polyfill-intl-normalizer\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:32:\"symfony/polyfill-intl-normalizer\";s:10:\"\0*\0version\";s:6:\"1.43.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:64:\"/var/www/food_prices_app/vendor/symfony/polyfill-intl-normalizer\";}s:25:\"symfony/polyfill-mbstring\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:25:\"symfony/polyfill-mbstring\";s:10:\"\0*\0version\";s:6:\"1.43.3\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:57:\"/var/www/food_prices_app/vendor/symfony/polyfill-mbstring\";}s:22:\"symfony/polyfill-php80\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:22:\"symfony/polyfill-php80\";s:10:\"\0*\0version\";s:6:\"1.43.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:54:\"/var/www/food_prices_app/vendor/symfony/polyfill-php80\";}s:22:\"symfony/polyfill-php82\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:22:\"symfony/polyfill-php82\";s:10:\"\0*\0version\";s:6:\"1.43.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:54:\"/var/www/food_prices_app/vendor/symfony/polyfill-php82\";}s:22:\"symfony/polyfill-php84\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:22:\"symfony/polyfill-php84\";s:10:\"\0*\0version\";s:6:\"1.43.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:54:\"/var/www/food_prices_app/vendor/symfony/polyfill-php84\";}s:22:\"symfony/polyfill-php85\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:22:\"symfony/polyfill-php85\";s:10:\"\0*\0version\";s:6:\"1.44.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:54:\"/var/www/food_prices_app/vendor/symfony/polyfill-php85\";}s:22:\"symfony/polyfill-php86\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:22:\"symfony/polyfill-php86\";s:10:\"\0*\0version\";s:6:\"1.43.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:54:\"/var/www/food_prices_app/vendor/symfony/polyfill-php86\";}s:21:\"symfony/polyfill-time\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:21:\"symfony/polyfill-time\";s:10:\"\0*\0version\";s:6:\"1.42.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:53:\"/var/www/food_prices_app/vendor/symfony/polyfill-time\";}s:21:\"symfony/polyfill-uuid\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:21:\"symfony/polyfill-uuid\";s:10:\"\0*\0version\";s:6:\"1.43.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:53:\"/var/www/food_prices_app/vendor/symfony/polyfill-uuid\";}s:15:\"symfony/process\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:15:\"symfony/process\";s:10:\"\0*\0version\";s:6:\"8.1.12\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:47:\"/var/www/food_prices_app/vendor/symfony/process\";}s:15:\"symfony/routing\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:15:\"symfony/routing\";s:10:\"\0*\0version\";s:6:\"8.1.12\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:47:\"/var/www/food_prices_app/vendor/symfony/routing\";}s:25:\"symfony/service-contracts\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:25:\"symfony/service-contracts\";s:10:\"\0*\0version\";s:5:\"3.8.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:57:\"/var/www/food_prices_app/vendor/symfony/service-contracts\";}s:14:\"symfony/string\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:14:\"symfony/string\";s:10:\"\0*\0version\";s:6:\"8.1.12\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:46:\"/var/www/food_prices_app/vendor/symfony/string\";}s:19:\"symfony/translation\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:19:\"symfony/translation\";s:10:\"\0*\0version\";s:6:\"8.1.12\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:51:\"/var/www/food_prices_app/vendor/symfony/translation\";}s:29:\"symfony/translation-contracts\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:29:\"symfony/translation-contracts\";s:10:\"\0*\0version\";s:5:\"3.8.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:61:\"/var/www/food_prices_app/vendor/symfony/translation-contracts\";}s:11:\"symfony/uid\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:11:\"symfony/uid\";s:10:\"\0*\0version\";s:5:\"8.1.9\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:43:\"/var/www/food_prices_app/vendor/symfony/uid\";}s:18:\"symfony/var-dumper\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:18:\"symfony/var-dumper\";s:10:\"\0*\0version\";s:6:\"8.1.12\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:50:\"/var/www/food_prices_app/vendor/symfony/var-dumper\";}s:33:\"tijsverkoyen/css-to-inline-styles\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:33:\"tijsverkoyen/css-to-inline-styles\";s:10:\"\0*\0version\";s:5:\"2.4.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:65:\"/var/www/food_prices_app/vendor/tijsverkoyen/css-to-inline-styles\";}s:16:\"vlucas/phpdotenv\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:16:\"vlucas/phpdotenv\";s:10:\"\0*\0version\";s:5:\"5.8.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:48:\"/var/www/food_prices_app/vendor/vlucas/phpdotenv\";}s:19:\"voku/portable-ascii\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:19:\"voku/portable-ascii\";s:10:\"\0*\0version\";s:5:\"2.1.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:51:\"/var/www/food_prices_app/vendor/voku/portable-ascii\";}s:15:\"composer/semver\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:15:\"composer/semver\";s:10:\"\0*\0version\";s:5:\"3.6.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:47:\"/var/www/food_prices_app/vendor/composer/semver\";}s:14:\"fakerphp/faker\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:14:\"fakerphp/faker\";s:10:\"\0*\0version\";s:6:\"1.24.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:1;s:13:\"\0*\0constraint\";s:5:\"^1.23\";s:7:\"\0*\0path\";s:46:\"/var/www/food_prices_app/vendor/fakerphp/faker\";}s:11:\"filp/whoops\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:11:\"filp/whoops\";s:10:\"\0*\0version\";s:6:\"2.19.3\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:43:\"/var/www/food_prices_app/vendor/filp/whoops\";}s:21:\"hamcrest/hamcrest-php\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:21:\"hamcrest/hamcrest-php\";s:10:\"\0*\0version\";s:5:\"3.0.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:53:\"/var/www/food_prices_app/vendor/hamcrest/hamcrest-php\";}s:22:\"laravel/agent-detector\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:22:\"laravel/agent-detector\";s:10:\"\0*\0version\";s:5:\"2.0.5\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:54:\"/var/www/food_prices_app/vendor/laravel/agent-detector\";}s:13:\"laravel/boost\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:13:\"laravel/boost\";s:10:\"\0*\0version\";s:6:\"2.11.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:1;s:13:\"\0*\0constraint\";s:5:\"^2.11\";s:7:\"\0*\0path\";s:45:\"/var/www/food_prices_app/vendor/laravel/boost\";}s:11:\"laravel/mcp\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:11:\"laravel/mcp\";s:10:\"\0*\0version\";s:5:\"1.3.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:43:\"/var/www/food_prices_app/vendor/laravel/mcp\";}s:12:\"laravel/pail\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:12:\"laravel/pail\";s:10:\"\0*\0version\";s:5:\"1.3.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:1;s:13:\"\0*\0constraint\";s:6:\"^1.2.5\";s:7:\"\0*\0path\";s:44:\"/var/www/food_prices_app/vendor/laravel/pail\";}s:11:\"laravel/pao\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:11:\"laravel/pao\";s:10:\"\0*\0version\";s:5:\"1.1.6\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:1;s:13:\"\0*\0constraint\";s:6:\"^1.0.6\";s:7:\"\0*\0path\";s:43:\"/var/www/food_prices_app/vendor/laravel/pao\";}s:12:\"laravel/pint\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:12:\"laravel/pint\";s:10:\"\0*\0version\";s:6:\"1.32.3\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:1;s:13:\"\0*\0constraint\";s:5:\"^1.27\";s:7:\"\0*\0path\";s:44:\"/var/www/food_prices_app/vendor/laravel/pint\";}s:14:\"laravel/roster\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:14:\"laravel/roster\";s:10:\"\0*\0version\";s:5:\"1.1.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:46:\"/var/www/food_prices_app/vendor/laravel/roster\";}s:15:\"mockery/mockery\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:15:\"mockery/mockery\";s:10:\"\0*\0version\";s:6:\"1.6.15\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:1;s:13:\"\0*\0constraint\";s:4:\"^1.6\";s:7:\"\0*\0path\";s:47:\"/var/www/food_prices_app/vendor/mockery/mockery\";}s:17:\"myclabs/deep-copy\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:17:\"myclabs/deep-copy\";s:10:\"\0*\0version\";s:6:\"1.14.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:49:\"/var/www/food_prices_app/vendor/myclabs/deep-copy\";}s:20:\"nunomaduro/collision\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:20:\"nunomaduro/collision\";s:10:\"\0*\0version\";s:5:\"8.9.6\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:1;s:13:\"\0*\0constraint\";s:4:\"^8.6\";s:7:\"\0*\0path\";s:52:\"/var/www/food_prices_app/vendor/nunomaduro/collision\";}s:18:\"orchestra/sidekick\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:18:\"orchestra/sidekick\";s:10:\"\0*\0version\";s:6:\"1.2.23\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:50:\"/var/www/food_prices_app/vendor/orchestra/sidekick\";}s:16:\"phar-io/manifest\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:16:\"phar-io/manifest\";s:10:\"\0*\0version\";s:5:\"2.0.4\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:48:\"/var/www/food_prices_app/vendor/phar-io/manifest\";}s:15:\"phar-io/version\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:15:\"phar-io/version\";s:10:\"\0*\0version\";s:5:\"3.2.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:47:\"/var/www/food_prices_app/vendor/phar-io/version\";}s:25:\"phpunit/php-code-coverage\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:25:\"phpunit/php-code-coverage\";s:10:\"\0*\0version\";s:6:\"12.5.8\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:57:\"/var/www/food_prices_app/vendor/phpunit/php-code-coverage\";}s:25:\"phpunit/php-file-iterator\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:25:\"phpunit/php-file-iterator\";s:10:\"\0*\0version\";s:5:\"6.0.2\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:57:\"/var/www/food_prices_app/vendor/phpunit/php-file-iterator\";}s:19:\"phpunit/php-invoker\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:19:\"phpunit/php-invoker\";s:10:\"\0*\0version\";s:5:\"6.0.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:51:\"/var/www/food_prices_app/vendor/phpunit/php-invoker\";}s:25:\"phpunit/php-text-template\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:25:\"phpunit/php-text-template\";s:10:\"\0*\0version\";s:5:\"5.0.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:57:\"/var/www/food_prices_app/vendor/phpunit/php-text-template\";}s:17:\"phpunit/php-timer\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:17:\"phpunit/php-timer\";s:10:\"\0*\0version\";s:5:\"8.0.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:49:\"/var/www/food_prices_app/vendor/phpunit/php-timer\";}s:15:\"phpunit/phpunit\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:15:\"phpunit/phpunit\";s:10:\"\0*\0version\";s:7:\"12.5.45\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:1;s:13:\"\0*\0constraint\";s:8:\"^12.5.12\";s:7:\"\0*\0path\";s:47:\"/var/www/food_prices_app/vendor/phpunit/phpunit\";}s:20:\"sebastian/cli-parser\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:20:\"sebastian/cli-parser\";s:10:\"\0*\0version\";s:5:\"4.2.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:52:\"/var/www/food_prices_app/vendor/sebastian/cli-parser\";}s:20:\"sebastian/comparator\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:20:\"sebastian/comparator\";s:10:\"\0*\0version\";s:5:\"7.1.8\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:52:\"/var/www/food_prices_app/vendor/sebastian/comparator\";}s:20:\"sebastian/complexity\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:20:\"sebastian/complexity\";s:10:\"\0*\0version\";s:5:\"5.0.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:52:\"/var/www/food_prices_app/vendor/sebastian/complexity\";}s:14:\"sebastian/diff\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:14:\"sebastian/diff\";s:10:\"\0*\0version\";s:5:\"7.0.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:46:\"/var/www/food_prices_app/vendor/sebastian/diff\";}s:21:\"sebastian/environment\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:21:\"sebastian/environment\";s:10:\"\0*\0version\";s:5:\"8.1.2\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:53:\"/var/www/food_prices_app/vendor/sebastian/environment\";}s:18:\"sebastian/exporter\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:18:\"sebastian/exporter\";s:10:\"\0*\0version\";s:5:\"7.0.3\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:50:\"/var/www/food_prices_app/vendor/sebastian/exporter\";}s:22:\"sebastian/global-state\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:22:\"sebastian/global-state\";s:10:\"\0*\0version\";s:5:\"8.0.3\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:54:\"/var/www/food_prices_app/vendor/sebastian/global-state\";}s:23:\"sebastian/lines-of-code\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:23:\"sebastian/lines-of-code\";s:10:\"\0*\0version\";s:5:\"4.0.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:55:\"/var/www/food_prices_app/vendor/sebastian/lines-of-code\";}s:27:\"sebastian/object-enumerator\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:27:\"sebastian/object-enumerator\";s:10:\"\0*\0version\";s:5:\"7.0.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:59:\"/var/www/food_prices_app/vendor/sebastian/object-enumerator\";}s:26:\"sebastian/object-reflector\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:26:\"sebastian/object-reflector\";s:10:\"\0*\0version\";s:5:\"5.0.0\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:58:\"/var/www/food_prices_app/vendor/sebastian/object-reflector\";}s:27:\"sebastian/recursion-context\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:27:\"sebastian/recursion-context\";s:10:\"\0*\0version\";s:5:\"7.0.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:59:\"/var/www/food_prices_app/vendor/sebastian/recursion-context\";}s:14:\"sebastian/type\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:14:\"sebastian/type\";s:10:\"\0*\0version\";s:5:\"6.0.4\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:46:\"/var/www/food_prices_app/vendor/sebastian/type\";}s:17:\"sebastian/version\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:17:\"sebastian/version\";s:10:\"\0*\0version\";s:5:\"6.0.2\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:49:\"/var/www/food_prices_app/vendor/sebastian/version\";}s:28:\"staabm/side-effects-detector\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:28:\"staabm/side-effects-detector\";s:10:\"\0*\0version\";s:5:\"1.0.5\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:60:\"/var/www/food_prices_app/vendor/staabm/side-effects-detector\";}s:22:\"symfony/polyfill-php83\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:22:\"symfony/polyfill-php83\";s:10:\"\0*\0version\";s:6:\"1.44.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:54:\"/var/www/food_prices_app/vendor/symfony/polyfill-php83\";}s:12:\"symfony/yaml\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:12:\"symfony/yaml\";s:10:\"\0*\0version\";s:6:\"8.1.13\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:44:\"/var/www/food_prices_app/vendor/symfony/yaml\";}s:17:\"theseer/tokenizer\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:17:\"theseer/tokenizer\";s:10:\"\0*\0version\";s:5:\"2.0.1\";s:9:\"\0*\0source\";r:8;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:0;s:13:\"\0*\0constraint\";s:0:\"\";s:7:\"\0*\0path\";s:49:\"/var/www/food_prices_app/vendor/theseer/tokenizer\";}}s:11:\"\0*\0packages\";O:32:\"Laravel\\Roster\\PackageCollection\":2:{s:8:\"\0*\0items\";a:118:{i:0;r:5;i:1;r:13;i:2;r:21;i:3;r:29;i:4;r:37;i:5;r:45;i:6;r:53;i:7;r:61;i:8;r:69;i:9;r:77;i:10;r:85;i:11;r:93;i:12;r:101;i:13;r:109;i:14;r:117;i:15;r:125;i:16;r:133;i:17;r:141;i:18;r:149;i:19;r:157;i:20;r:165;i:21;r:173;i:22;r:181;i:23;r:189;i:24;r:197;i:25;r:205;i:26;r:213;i:27;r:221;i:28;r:229;i:29;r:237;i:30;r:245;i:31;r:253;i:32;r:261;i:33;r:269;i:34;r:277;i:35;r:285;i:36;r:293;i:37;r:301;i:38;r:309;i:39;r:317;i:40;r:325;i:41;r:333;i:42;r:341;i:43;r:349;i:44;r:357;i:45;r:365;i:46;r:373;i:47;r:381;i:48;r:389;i:49;r:397;i:50;r:405;i:51;r:413;i:52;r:421;i:53;r:429;i:54;r:437;i:55;r:445;i:56;r:453;i:57;r:461;i:58;r:469;i:59;r:477;i:60;r:485;i:61;r:493;i:62;r:501;i:63;r:509;i:64;r:517;i:65;r:525;i:66;r:533;i:67;r:541;i:68;r:549;i:69;r:557;i:70;r:565;i:71;r:573;i:72;r:581;i:73;r:589;i:74;r:597;i:75;r:605;i:76;r:613;i:77;r:621;i:78;r:629;i:79;r:637;i:80;r:645;i:81;r:653;i:82;r:661;i:83;r:669;i:84;r:677;i:85;r:685;i:86;r:693;i:87;r:701;i:88;r:709;i:89;r:717;i:90;r:725;i:91;r:733;i:92;r:741;i:93;r:749;i:94;r:757;i:95;r:765;i:96;r:773;i:97;r:781;i:98;r:789;i:99;r:797;i:100;r:805;i:101;r:813;i:102;r:821;i:103;r:829;i:104;r:837;i:105;r:845;i:106;r:853;i:107;r:861;i:108;r:869;i:109;r:877;i:110;r:885;i:111;r:893;i:112;r:901;i:113;r:909;i:114;r:917;i:115;r:925;i:116;r:933;i:117;r:941;}s:28:\"\0*\0escapeWhenCastingToString\";b:0;}}s:2:\"js\";O:37:\"Laravel\\Roster\\Ecosystems\\JsEcosystem\":3:{s:9:\"\0*\0byName\";a:6:{s:17:\"@tailwindcss/vite\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:17:\"@tailwindcss/vite\";s:10:\"\0*\0version\";s:5:\"4.0.0\";s:9:\"\0*\0source\";E:38:\"Laravel\\Roster\\Enums\\PackageSource:Npm\";s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:1;s:13:\"\0*\0constraint\";s:6:\"^4.0.0\";s:7:\"\0*\0path\";s:55:\"/var/www/food_prices_app/node_modules/@tailwindcss/vite\";}s:12:\"concurrently\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:12:\"concurrently\";s:10:\"\0*\0version\";s:6:\"10.0.3\";s:9:\"\0*\0source\";r:1075;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:1;s:13:\"\0*\0constraint\";s:7:\"^10.0.3\";s:7:\"\0*\0path\";s:50:\"/var/www/food_prices_app/node_modules/concurrently\";}s:19:\"laravel-vite-plugin\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:19:\"laravel-vite-plugin\";s:10:\"\0*\0version\";s:3:\"3.1\";s:9:\"\0*\0source\";r:1075;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:1;s:13:\"\0*\0constraint\";s:4:\"^3.1\";s:7:\"\0*\0path\";s:57:\"/var/www/food_prices_app/node_modules/laravel-vite-plugin\";}s:11:\"tailwindcss\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:11:\"tailwindcss\";s:10:\"\0*\0version\";s:5:\"4.0.0\";s:9:\"\0*\0source\";r:1075;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:1;s:13:\"\0*\0constraint\";s:6:\"^4.0.0\";s:7:\"\0*\0path\";s:49:\"/var/www/food_prices_app/node_modules/tailwindcss\";}s:4:\"vite\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:4:\"vite\";s:10:\"\0*\0version\";s:5:\"8.0.0\";s:9:\"\0*\0source\";r:1075;s:6:\"\0*\0dev\";b:1;s:9:\"\0*\0direct\";b:1;s:13:\"\0*\0constraint\";s:6:\"^8.0.0\";s:7:\"\0*\0path\";s:42:\"/var/www/food_prices_app/node_modules/vite\";}s:18:\"@laravel/multiplex\";O:22:\"Laravel\\Roster\\Package\":7:{s:7:\"\0*\0name\";s:18:\"@laravel/multiplex\";s:10:\"\0*\0version\";s:5:\"0.4.1\";s:9:\"\0*\0source\";r:1075;s:6:\"\0*\0dev\";b:0;s:9:\"\0*\0direct\";b:1;s:13:\"\0*\0constraint\";s:6:\"^0.4.1\";s:7:\"\0*\0path\";s:56:\"/var/www/food_prices_app/node_modules/@laravel/multiplex\";}}s:11:\"\0*\0packages\";O:32:\"Laravel\\Roster\\PackageCollection\":2:{s:8:\"\0*\0items\";a:6:{i:0;r:1072;i:1;r:1080;i:2;r:1088;i:3;r:1096;i:4;r:1104;i:5;r:1112;}s:28:\"\0*\0escapeWhenCastingToString\";b:0;}s:17:\"\0*\0packageManager\";N;}s:6:\"stacks\";O:30:\"Laravel\\Roster\\Support\\EnumSet\":1:{s:8:\"\0*\0cases\";a:1:{i:0;E:32:\"Laravel\\Roster\\Enums\\Stack:Blade\";}}s:21:\"browserTestFrameworks\";O:30:\"Laravel\\Roster\\Support\\EnumSet\":1:{s:8:\"\0*\0cases\";a:0:{}}s:9:\"frontends\";O:30:\"Laravel\\Roster\\Support\\EnumSet\":1:{s:8:\"\0*\0cases\";a:0:{}}s:6:\"agents\";O:30:\"Laravel\\Roster\\Support\\EnumSet\":1:{s:8:\"\0*\0cases\";a:2:{i:0;E:37:\"Laravel\\Roster\\Enums\\Agent:ClaudeCode\";i:1;E:32:\"Laravel\\Roster\\Enums\\Agent:Codex\";}}s:7:\"editors\";O:30:\"Laravel\\Roster\\Support\\EnumSet\":1:{s:8:\"\0*\0cases\";a:0:{}}s:17:\"minimumPhpVersion\";s:3:\"8.3\";s:10:\"starterKit\";N;}', 1796806229);

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `categories`
--

CREATE TABLE `categories` (
  `id` bigint UNSIGNED NOT NULL,
  `provider_id` bigint UNSIGNED NOT NULL,
  `parent_id` bigint UNSIGNED DEFAULT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `categories`
--

INSERT INTO `categories` (`id`, `provider_id`, `parent_id`, `name`, `slug`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 1, 27, 'Кисломолочні напої', '316-kislomolochni-napoi', 1, '2026-11-28 09:49:09', '2026-11-28 10:12:27'),
(2, 1, 63, 'Печиво, пряники', 'pecivo-praniki', 1, '2026-11-28 09:49:09', '2026-11-28 10:12:28'),
(3, 1, NULL, 'Овочі та фрукти', '287-ovochi-ta-frukti', 0, '2026-11-28 10:12:27', '2026-11-28 10:12:27'),
(4, 1, 3, 'Горіхи, сухофрукти', '446-gorikhi-sukhofrukti', 1, '2026-11-28 10:12:27', '2026-11-28 10:12:27'),
(5, 1, 3, 'Гриби', '298-gribi', 1, '2026-11-28 10:12:27', '2026-11-28 10:12:27'),
(6, 1, 3, 'Зелень', '390-zelen', 1, '2026-11-28 10:12:27', '2026-11-28 10:12:27'),
(7, 1, 3, 'Овочі', '289-ovochi', 1, '2026-11-28 10:12:27', '2026-11-28 10:12:27'),
(8, 1, 3, 'Соління, салати', '468-solinnya-salati', 1, '2026-11-28 10:12:27', '2026-11-28 10:12:27'),
(9, 1, 3, 'Фрукти, ягоди', '288-frukti-yagodi', 1, '2026-11-28 10:12:27', '2026-11-28 10:12:27'),
(10, 1, NULL, 'Бакалія', '285-bakaliya', 0, '2026-11-28 10:12:27', '2026-11-28 10:12:27'),
(11, 1, 10, 'Борошно', '341-boroshno', 1, '2026-11-28 10:12:27', '2026-11-28 10:12:27'),
(12, 1, 10, 'Бутербродні масла, закуски, пасти', '444-buterbrodni-masla-zakuski-pasti', 1, '2026-11-28 10:12:27', '2026-11-28 10:12:27'),
(13, 1, 10, 'Джем, паста, мед', 'dzem-pasta-med', 1, '2026-11-28 10:12:27', '2026-11-28 10:12:27'),
(14, 1, 10, 'Діабетична та дієтична продукція', '371-diabetichna-ta-dietichna-produktsiya', 1, '2026-11-28 10:12:27', '2026-11-28 10:12:27'),
(15, 1, 10, 'Їжа швидкого приготування', 'iza-svidkogo-prigotuvanna', 1, '2026-11-28 10:12:27', '2026-11-28 10:12:27'),
(16, 1, 10, 'Крупи', '395-krupi', 1, '2026-11-28 10:12:27', '2026-11-28 10:12:27'),
(17, 1, 10, 'М\'ясні та рибні консерви', 'masni-ta-ribni-konservi', 1, '2026-11-28 10:12:27', '2026-11-28 10:12:27'),
(18, 1, 10, 'Майонез', '431-mayonez', 1, '2026-11-28 10:12:27', '2026-11-28 10:12:27'),
(19, 1, 10, 'Макаронні вироби', '348-makaronni-virobi', 1, '2026-11-28 10:12:27', '2026-11-28 10:12:27'),
(20, 1, 10, 'Овочева та фруктова консервація', 'ovoceva-ta-fruktova-konservacia', 1, '2026-11-28 10:12:27', '2026-11-28 10:12:27'),
(21, 1, 10, 'Олія та Оцет', 'olia-ta-ocet', 1, '2026-11-28 10:12:27', '2026-11-28 10:12:27'),
(22, 1, 10, 'Приправи та маринади', '305-pripravi-ta-marinadi', 1, '2026-11-28 10:12:27', '2026-11-28 10:12:27'),
(23, 1, 10, 'Соуси, кетчупи', '365-sousi-ketchupi', 1, '2026-11-28 10:12:27', '2026-11-28 10:12:27'),
(24, 1, 10, 'Сухі сніданки', '378-sukhi-snidanki', 1, '2026-11-28 10:12:27', '2026-11-28 10:12:27'),
(25, 1, 10, 'Товари для випічки', '306-tovari-dlya-vipichki', 1, '2026-11-28 10:12:27', '2026-11-28 10:12:27'),
(26, 1, 10, 'Цукор', '312-tsukor', 1, '2026-11-28 10:12:27', '2026-11-28 10:12:27'),
(27, 1, NULL, 'Молочні продукти та яйця', 'molocni-produkti-ta-ajca', 0, '2026-11-28 10:12:27', '2026-11-28 10:12:27'),
(28, 1, 27, 'Вершки', '399-vershki', 1, '2026-11-28 10:12:27', '2026-11-28 10:12:27'),
(29, 1, 27, 'Дитяча молочна продукція', '422-dityacha-molochna-produktsiya', 1, '2026-11-28 10:12:27', '2026-11-28 10:12:27'),
(30, 1, 27, 'Згущене молоко', 'zgusene-moloko', 1, '2026-11-28 10:12:27', '2026-11-28 10:12:27'),
(31, 1, 27, 'Йогурти', '349-yogurti', 1, '2026-11-28 10:12:27', '2026-11-28 10:12:27'),
(32, 1, 27, 'Масло і маргарин', '414-maslo-i-margarin', 1, '2026-11-28 10:12:27', '2026-11-28 10:12:27'),
(33, 1, 27, 'Молоко', '398-moloko', 1, '2026-11-28 10:12:27', '2026-11-28 10:12:27'),
(34, 1, 27, 'Молочні десерти', '382-molochni-deserti', 1, '2026-11-28 10:12:27', '2026-11-28 10:12:27'),
(35, 1, 27, 'Сир кисломолочний', '379-sir-kislomolochniy', 1, '2026-11-28 10:12:27', '2026-11-28 10:12:27'),
(36, 1, 27, 'Сирки глазуровані', '317-sirki-glazurovani', 1, '2026-11-28 10:12:27', '2026-11-28 10:12:27'),
(37, 1, 27, 'Сирки дитячі', '380-sirki-dityachi', 1, '2026-11-28 10:12:27', '2026-11-28 10:12:27'),
(38, 1, 27, 'Сметана', '329-smetana', 1, '2026-11-28 10:12:27', '2026-11-28 10:12:27'),
(39, 1, 27, 'Яйця курячі/перепелині', '381-yaytsya-kuryachi-perepelini', 1, '2026-11-28 10:12:27', '2026-11-28 10:12:27'),
(40, 1, NULL, 'Алкоголь', '292-alkogol-i-tyutyun', 0, '2026-11-28 10:12:27', '2026-11-28 10:12:27'),
(41, 1, 40, 'Бренді', 'brendi', 1, '2026-11-28 10:12:27', '2026-11-28 10:12:27'),
(42, 1, 40, 'Вермут', 'vermut', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(43, 1, 40, 'Вино', '320-vino', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(44, 1, 40, 'Горілка', '296-gorilka', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(45, 1, 40, 'Ігристе вино', 'igriste-vino', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(46, 1, 40, 'Інший алкоголь', '336-inshiy-alkogol', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(47, 1, 40, 'Лікери, настоянки, бальзами', '337-likeri-nastoyanki-bal-zami', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(48, 1, 40, 'Пиво', '310-pivo', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(49, 1, 40, 'Слабоалкогольні напої', 'slaboalkogolni-napoi', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(50, 1, NULL, 'Напої безалкогольні', '294-napoi-bezalkogol-ni', 0, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(51, 1, 50, 'Енергетичні', '364-yenergetichni', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(52, 1, 50, 'Квас', 'kvas', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(53, 1, 50, 'Мінеральна і питна вода', 'mineralna-i-pitna-voda', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(54, 1, 50, 'Напої', '307-napoi', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(55, 1, 50, 'Соки, нектари', '324-soki-nektari', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(56, 1, NULL, 'М\'ясо', 'maso', 0, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(57, 1, 56, 'М\'ясні напівфабрикати', '421-m-yasni-napivfabrikati', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(58, 1, 56, 'М\'ясо охолоджене', '344-m-yaso-okholodzhene', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(59, 1, NULL, 'Сири', 'siri', 0, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(60, 1, 59, 'Сири м\'які', '402-siri-m-yaki', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(61, 1, 59, 'Сири плавлені', '439-siri-plavleni', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(62, 1, 59, 'Сири тверді', '433-siri-tverdi', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(63, 1, NULL, 'Кондитерські вироби', '299-konditers-ki-virobi', 0, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(64, 1, 63, 'Батончики', '327-batonchiki', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(65, 1, 63, 'Бісквіти та десерти', 'biskviti-ta-deserti', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(66, 1, 63, 'Вафлі', '338-vafli', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(67, 1, 63, 'Драже', '490-drazhe', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(68, 1, 63, 'Жувальні гумки', '301-zhuval-ni-gumki', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(69, 1, 63, 'Крекери', '409-krekeri', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(70, 1, 63, 'Круасани та зефір', 'kruasani-ta-zefir', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(71, 1, 63, 'Пасти шоколадно-горіхові', 'pasti-sokoladno-gorihovi', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(72, 1, 63, 'Східні солодощі', '300-skhidni-solodoshchi', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(73, 1, 63, 'Торти і тістечка', '351-torti-i-tistechka', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(74, 1, 63, 'Цукерки', '321-tsukerki', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(75, 1, 63, 'Шоколад', '303-shokolad', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(76, 1, NULL, 'Риба і морепродукти', '353-riba-i-moreprodukti', 0, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(77, 1, 76, 'Ікра та рибна паста', 'ikra-ta-ribna-pasta', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(78, 1, 76, 'Крабові палички', '406-krabovi-palichki', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(79, 1, 76, 'Морепродукти', 'moreprodukti', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(80, 1, 76, 'Пресерви', '440-preservi', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(81, 1, 76, 'Риба', 'riba', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(82, 1, 76, 'Рибна нарізка', '441-ribna-narizka', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(83, 1, NULL, 'Хлібобулочні вироби', '325-khlibobulochni-virobi', 0, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(84, 1, 83, 'Батон', '333-baton', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(85, 1, 83, 'Булочні, листкові вироби', '326-bulochni-listkovi-virobi', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(86, 1, 83, 'Гаряча випічка', '482-garyacha-vipichka', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(87, 1, 83, 'Лаваш', '397-lavash', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(88, 1, 83, 'Сушка та сухарі', 'suska-ta-suhari', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(89, 1, 83, 'Хліб', '331-khlib', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(90, 1, 83, 'Хлібці', '347-khlibtsi', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(91, 1, NULL, 'Заморожені продукти', '322-zamorozheni-produkti', 0, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(92, 1, 91, 'Вареники, Пельмені, Млинці', '356-vareniki-pel-meni-mlintsi', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(93, 1, 91, 'Морозиво', '334-morozivo', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(94, 1, 91, 'Напівфабрикати', '457-napivfabrikati', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(95, 1, 91, 'Овочі та фрукти свіжозаморожені', '452-ovochi-ta-frukti-svizhozamorozheni', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(96, 1, 91, 'Тісто, Випічка, Піца', '430-tisto-vipichka-pitsa', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(97, 1, NULL, 'Кава, чай', 'kava-caj', 0, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(98, 1, 97, 'Кава, какао', '286-kava-kakao', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(99, 1, 97, 'Чай', '318-chay', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(100, 1, NULL, 'Чипси, снеки.', 'cipsi-sneki', 0, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(101, 1, 100, 'Снеки', 'sneki', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(102, 1, 100, 'Чипси', 'cipsi', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(103, 1, NULL, 'Ковбаса і м\'ясні делікатеси', '360-kovbasa-i-m-yasni-delikatesi', 0, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(104, 1, 103, 'Інші м\'ясні вироби', '408-inshi-m-yasni-virobi', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(105, 1, 103, 'Ковбаса', 'kovbasa', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(106, 1, 103, 'Нарізки та делікатеси', 'narizki-ta-delikatesi', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(107, 1, 103, 'Сосиски, сардельки', '377-sosiski-sardel-ki', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(108, 1, NULL, 'Дитяче харчування', '339-dityache-kharchuvannya', 0, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(109, 1, 108, 'Вода', '367-voda', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(110, 1, 108, 'Дитяче печиво', '418-dityache-pechivo', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(111, 1, 108, 'Каши', '386-kashi', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(112, 1, 108, 'Молочні суміші', '366-molochni-sumishi', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(113, 1, 108, 'Пюре', '340-pyure', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(114, 1, 108, 'Соки, чай', '368-soki-chay', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(115, 1, NULL, 'Японська кухня', '415-yapons-ka-kukhnya', 0, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(116, 1, 115, 'Васабі, Імбир, Оцет', '416-vasabi-imbir-otset', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(117, 1, 115, 'Норі і Паніровка', '464-nori-i-panirovka', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(118, 1, NULL, 'Кулінарія', '502-kulinariya', 0, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(119, 1, 118, 'Бутерброди, бургери', '503-buterbrodi-burgeri', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(120, 1, NULL, 'Товари для дітей', '373-tovari-dlya-ditey', 0, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(121, 1, 120, 'Підгузки, пелюшки', '374-pidguzki-pelyushki', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(122, 1, 120, 'Серветки вологі', '450-servetki-vologi', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(123, 1, NULL, 'Побутова хімія та непродовольчі товари', '308-pobutova-khimiya-ta-neprodovol-chi-tovari', 0, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(124, 1, 123, 'Засоби для миття посуду', '313-zasobi-dlya-mittya-posudu', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(125, 1, 123, 'Засоби для чищення', 'zasobi-dla-cisenna', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(126, 1, 123, 'Засоби проти комах', '404-zasobi-proti-komakh', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(127, 1, 123, 'Освіжувачі повітря', '309-osvizhuvachi-povitrya', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(128, 1, 123, 'Пральні порошки та засоби для прання', '314-pral-ni-poroshki-ta-zasobi-dlya-prannya', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(129, 1, NULL, 'Гігієна і косметика', '290-gigiena-i-kosmetika', 0, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(130, 1, 129, 'Ватні палички/диски', '473-vatni-palichki-diski', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(131, 1, 129, 'Гелі для душу', 'geli-dla-dusu', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(132, 1, 129, 'Гігієна ротової порожнини', 'gigiena-rotovoi-poroznini', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(133, 1, 129, 'Гігієнічні прокладки/тампони', '311-gigienichni-prokladki-tamponi', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(134, 1, 129, 'Дезодоранти', '335-dezodoranti', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(135, 1, 129, 'Догляд за волоссям', 'doglad-za-volossam', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(136, 1, 129, 'Догляд за тілом', '387-doglyad-za-tilom', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(137, 1, 129, 'Засоби для гоління', '302-zasobi-dlya-golinnya', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(138, 1, 129, 'Мило', 'milo', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(139, 1, 129, 'Підгузки для дорослих', '372-pidguzki-dlya-doroslikh', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(140, 1, 129, 'Презервативи', '376-prezervativi', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(141, 1, 129, 'Серветки, рушники', '423-servetki-rushniki', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(142, 1, 129, 'Сонцезахисна серія', '454-sontsezakhisna-seriya', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(143, 1, 129, 'Туалетний папір', '291-tualetniy-papir', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(144, 1, 129, 'Шампуні', '345-shampuni', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(145, 1, NULL, 'Товари для дому', '358-tovari-dlya-domu', 0, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(146, 1, 145, 'Батарейки', '383-batareyki', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(147, 1, 145, 'Все для Кемпінгу', '465-vse-dlya-kempingu', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(148, 1, 145, 'Електролампи', '359-yelektrolampi', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(149, 1, 145, 'Засоби по догляду за взуттям', '370-zasobi-po-doglyadu-za-vzuttyam', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(150, 1, 145, 'Канцтовари', '474-kantstovari', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(151, 1, 145, 'Колготи, гольфи, шкарпетки', '458-kolgoti-gol-fi-shkarpetki', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(152, 1, 145, 'Медикаменти', '384-medikamenti', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(153, 1, 145, 'Мобільний зв\'язок', '478-mobil-niy-zv-yazok', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(154, 1, 145, 'Одноразовий посуд', '369-odnorazoviy-posud', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(155, 1, 145, 'Пакети для покупок', '375-paketi-dlya-pokupok', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(156, 1, 145, 'Пакети для сміття', '455-paketi-dlya-smittya', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(157, 1, 145, 'Сірники, запальнички', '363-sirniki-zapal-nichki', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(158, 1, 145, 'Товари для автомобілів', 'tovari-dla-avtomobiliv', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(159, 1, 145, 'Товари для випічки і упаковки їжі', '420-tovari-dlya-vipichki-i-upakovki-izhi', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(160, 1, 145, 'Товари для кухні', '394-tovari-dlya-kukhni', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(161, 1, 145, 'Товари для прибирання', '392-tovari-dlya-pribirannya', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(162, 1, 145, 'DC', 'dc', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(163, 1, NULL, 'Товари для тварин', '436-tovari-dlya-tvarin', 0, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(164, 1, 163, 'Корм', '437-korm', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(165, 1, 163, 'Наповнювач', '449-napovnyuvach', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(166, 1, NULL, 'Тютюнові вироби', '479-tyutyunovi-virobi', 0, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(167, 1, 166, 'Нікотинові паучі', 'nikotinovi-pauci', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(168, 1, 166, 'Сигарети', 'sigareti', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(169, 1, 166, 'Стіки', 'stiki', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(170, 1, NULL, 'Сертифікати та платіжні картки', 'sertifikati-ta-platizni-kartki', 0, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(171, 1, 170, 'Благодійна ініціатива', 'blagodijna-iniciativa', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(172, 1, 170, 'Карта АТБ', 'karta-atb', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(173, 1, 170, 'Подарункові Сертифікати АТБ', 'podarunkovi-sertifikati-atb', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(174, 1, NULL, 'Канцелярські товари', '389-kantselyars-ki-tovari', 0, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(175, 1, 174, 'Допоміжне приладдя', '475-dopomizhne-priladdya', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(176, 1, 174, 'Зошити, альбоми, блокноти', '445-zoshiti-al-bomi-bloknoti', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(177, 1, 174, 'Ручки, олівці, фломастери', '483-ruchki-olivtsi-flomasteri', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(178, 1, 174, 'Фарби, пластилін, клей', '453-farbi-plastilin-kley', 1, '2026-11-28 10:12:28', '2026-11-28 10:12:28'),
(179, 1, NULL, 'Сравнительная', 'comparison', 1, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` smallint UNSIGNED NOT NULL,
  `reserved_at` int UNSIGNED DEFAULT NULL,
  `available_at` int UNSIGNED NOT NULL,
  `created_at` int UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_11_28_093152_create_providers_table', 1),
(5, '2026_11_28_093153_create_categories_table', 1),
(6, '2026_11_28_093154_create_products_table', 1),
(7, '2026_11_28_093155_create_prices_table', 1),
(8, '2026_11_28_100305_add_is_active_to_categories_table', 2),
(9, '2026_11_30_105305_add_silpo_comparison_fields', 3),
(11, '2026_11_30_112343_cahnge_silpo_comparison_fields', 4),
(13, '2026_11_30_115729_change_prices_unique_index_for_providers', 5),
(15, '2026_12_06_081333_add_tavriav_url_to_products_table', 6);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `prices`
--

CREATE TABLE `prices` (
  `id` bigint UNSIGNED NOT NULL,
  `product_id` bigint UNSIGNED NOT NULL,
  `provider_id` bigint UNSIGNED NOT NULL DEFAULT '1',
  `price` decimal(10,2) NOT NULL,
  `old_price` decimal(10,2) DEFAULT NULL,
  `discount_percent` tinyint UNSIGNED DEFAULT NULL,
  `recorded_on` date NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `prices`
--

INSERT INTO `prices` (`id`, `product_id`, `provider_id`, `price`, `old_price`, `discount_percent`, `recorded_on`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 85.90, 127.90, 32, '2026-11-28', '2026-11-28 10:29:18', '2026-11-28 10:29:18'),
(2, 2, 1, 85.90, 127.90, 32, '2026-11-28', '2026-11-28 10:29:18', '2026-11-28 10:29:18'),
(3, 3, 1, 30.70, 42.90, 28, '2026-11-28', '2026-11-28 10:29:18', '2026-11-28 10:29:18'),
(4, 4, 1, 30.70, 42.90, 28, '2026-11-28', '2026-11-28 10:29:18', '2026-11-28 10:29:18'),
(5, 5, 1, 30.70, 42.90, 28, '2026-11-28', '2026-11-28 10:29:18', '2026-11-28 10:29:18'),
(6, 6, 1, 30.70, 42.90, 28, '2026-11-28', '2026-11-28 10:29:18', '2026-11-28 10:29:18'),
(7, 7, 1, 21.90, 29.90, 26, '2026-11-28', '2026-11-28 10:29:18', '2026-11-28 10:29:18'),
(8, 8, 1, 46.90, 62.90, 25, '2026-11-28', '2026-11-28 10:29:18', '2026-11-28 10:29:18'),
(9, 9, 1, 60.90, 81.50, 25, '2026-11-28', '2026-11-28 10:29:18', '2026-11-28 10:29:18'),
(10, 10, 1, 13.40, 17.90, 25, '2026-11-28', '2026-11-28 10:29:18', '2026-11-28 10:29:18'),
(11, 11, 1, 44.90, 59.90, 25, '2026-11-28', '2026-11-28 10:29:18', '2026-11-28 10:29:18'),
(12, 12, 1, 80.50, 107.30, 24, '2026-11-28', '2026-11-28 10:29:18', '2026-11-28 10:29:18'),
(13, 13, 1, 35.20, 46.90, 24, '2026-11-28', '2026-11-28 10:29:18', '2026-11-28 10:29:18'),
(14, 14, 1, 35.20, 46.90, 24, '2026-11-28', '2026-11-28 10:29:18', '2026-11-28 10:29:18'),
(15, 15, 1, 36.20, 48.20, 24, '2026-11-28', '2026-11-28 10:29:18', '2026-11-28 10:29:18'),
(16, 16, 1, 22.50, 29.90, 24, '2026-11-28', '2026-11-28 10:29:18', '2026-11-28 10:29:18'),
(17, 17, 1, 37.30, 49.30, 24, '2026-11-28', '2026-11-28 10:29:18', '2026-11-28 10:29:18'),
(18, 18, 1, 47.90, 61.90, 22, '2026-11-28', '2026-11-28 10:29:18', '2026-11-28 10:29:18'),
(19, 19, 1, 68.20, 87.90, 22, '2026-11-28', '2026-11-28 10:29:18', '2026-11-28 10:29:18'),
(20, 20, 1, 68.70, 85.90, 20, '2026-11-28', '2026-11-28 10:29:18', '2026-11-28 10:29:18'),
(21, 21, 1, 27.80, 34.30, 18, '2026-11-28', '2026-11-28 10:29:18', '2026-11-28 10:29:18'),
(22, 22, 1, 42.90, 52.50, 18, '2026-11-28', '2026-11-28 10:29:18', '2026-11-28 10:29:18'),
(23, 23, 1, 16.60, 20.30, 18, '2026-11-28', '2026-11-28 10:29:18', '2026-11-28 10:29:18'),
(24, 24, 1, 107.90, 130.90, 17, '2026-11-28', '2026-11-28 10:29:18', '2026-11-28 10:29:18'),
(25, 25, 1, 102.90, 124.80, 17, '2026-11-28', '2026-11-28 10:29:18', '2026-11-28 10:29:18'),
(26, 26, 1, 65.60, 79.40, 17, '2026-11-28', '2026-11-28 10:29:18', '2026-11-28 10:29:18'),
(27, 27, 1, 41.70, 50.40, 17, '2026-11-28', '2026-11-28 10:29:18', '2026-11-28 10:29:18'),
(28, 28, 1, 69.30, 83.70, 17, '2026-11-28', '2026-11-28 10:29:18', '2026-11-28 10:29:18'),
(29, 29, 1, 24.40, 29.40, 17, '2026-11-28', '2026-11-28 10:29:18', '2026-11-28 10:29:18'),
(30, 30, 1, 43.60, 52.50, 16, '2026-11-28', '2026-11-28 10:29:18', '2026-11-28 10:29:18'),
(31, 31, 1, 22.90, 26.80, 14, '2026-11-28', '2026-11-28 10:29:18', '2026-11-28 10:29:18'),
(32, 32, 1, 21.30, 24.90, 14, '2026-11-28', '2026-11-28 10:29:18', '2026-11-28 10:29:18'),
(33, 33, 1, 23.35, 24.60, 5, '2026-11-28', '2026-11-28 10:29:18', '2026-11-28 10:29:18'),
(34, 34, 1, 28.38, 29.90, 5, '2026-11-28', '2026-11-28 10:29:18', '2026-11-28 10:29:18'),
(35, 35, 1, 42.90, NULL, NULL, '2026-11-28', '2026-11-28 10:29:18', '2026-11-28 10:29:18'),
(36, 36, 1, 40.71, 42.90, 5, '2026-11-28', '2026-11-28 10:29:18', '2026-11-28 10:29:18'),
(37, 37, 1, 50.40, NULL, NULL, '2026-11-28', '2026-11-28 10:29:20', '2026-11-28 10:29:20'),
(38, 38, 1, 45.90, NULL, NULL, '2026-11-28', '2026-11-28 10:29:20', '2026-11-28 10:29:20'),
(39, 39, 1, 26.80, NULL, NULL, '2026-11-28', '2026-11-28 10:29:20', '2026-11-28 10:29:20'),
(40, 40, 1, 23.63, 24.90, 5, '2026-11-28', '2026-11-28 10:29:20', '2026-11-28 10:29:20'),
(41, 41, 1, 49.73, 52.40, 5, '2026-11-28', '2026-11-28 10:29:20', '2026-11-28 10:29:20'),
(42, 42, 1, 50.70, NULL, NULL, '2026-11-28', '2026-11-28 10:29:20', '2026-11-28 10:29:20'),
(43, 43, 1, 24.58, 25.90, 5, '2026-11-28', '2026-11-28 10:29:20', '2026-11-28 10:29:20'),
(44, 44, 1, 50.70, NULL, NULL, '2026-11-28', '2026-11-28 10:29:20', '2026-11-28 10:29:20'),
(45, 45, 1, 31.90, NULL, NULL, '2026-11-28', '2026-11-28 10:29:20', '2026-11-28 10:29:20'),
(46, 46, 1, 49.70, NULL, NULL, '2026-11-28', '2026-11-28 10:29:20', '2026-11-28 10:29:20'),
(47, 47, 1, 55.80, NULL, NULL, '2026-11-28', '2026-11-28 10:29:20', '2026-11-28 10:29:20'),
(48, 48, 1, 64.30, NULL, NULL, '2026-11-28', '2026-11-28 10:29:20', '2026-11-28 10:29:20'),
(49, 49, 1, 32.90, NULL, NULL, '2026-11-28', '2026-11-28 10:29:20', '2026-11-28 10:29:20'),
(50, 50, 1, 125.20, NULL, NULL, '2026-11-28', '2026-11-28 10:29:20', '2026-11-28 10:29:20'),
(51, 51, 1, 89.30, NULL, NULL, '2026-11-28', '2026-11-28 10:29:20', '2026-11-28 10:29:20'),
(52, 52, 1, 16.90, NULL, NULL, '2026-11-28', '2026-11-28 10:29:20', '2026-11-28 10:29:20'),
(53, 53, 1, 141.40, NULL, NULL, '2026-11-28', '2026-11-28 10:29:20', '2026-11-28 10:29:20'),
(54, 54, 1, 126.40, NULL, NULL, '2026-11-28', '2026-11-28 10:29:20', '2026-11-28 10:29:20'),
(55, 55, 1, 43.90, NULL, NULL, '2026-11-28', '2026-11-28 10:29:20', '2026-11-28 10:29:20'),
(56, 56, 1, 30.90, NULL, NULL, '2026-11-28', '2026-11-28 10:29:20', '2026-11-28 10:29:20'),
(57, 57, 1, 23.48, 293.55, 92, '2026-11-28', '2026-11-28 10:29:20', '2026-11-28 10:29:20'),
(58, 58, 1, 52.30, NULL, NULL, '2026-11-28', '2026-11-28 10:29:20', '2026-11-28 10:29:20'),
(59, 59, 1, 43.90, NULL, NULL, '2026-11-28', '2026-11-28 10:29:20', '2026-11-28 10:29:20'),
(60, 60, 1, 92.30, NULL, NULL, '2026-11-28', '2026-11-28 10:29:20', '2026-11-28 10:29:20'),
(61, 61, 1, 78.30, NULL, NULL, '2026-11-28', '2026-11-28 10:29:20', '2026-11-28 10:29:20'),
(62, 62, 1, 162.65, NULL, NULL, '2026-11-28', '2026-11-28 10:29:20', '2026-11-28 10:29:20'),
(63, 63, 1, 54.70, NULL, NULL, '2026-11-28', '2026-11-28 10:29:20', '2026-11-28 10:29:20'),
(64, 64, 1, 85.30, NULL, NULL, '2026-11-28', '2026-11-28 10:29:20', '2026-11-28 10:29:20'),
(65, 65, 1, 42.90, NULL, NULL, '2026-11-28', '2026-11-28 10:29:20', '2026-11-28 10:29:20'),
(66, 66, 1, 34.07, 35.90, 5, '2026-11-28', '2026-11-28 10:29:20', '2026-11-28 10:29:20'),
(67, 67, 1, 108.40, NULL, NULL, '2026-11-28', '2026-11-28 10:29:20', '2026-11-28 10:29:20'),
(68, 68, 1, 115.60, NULL, NULL, '2026-11-28', '2026-11-28 10:29:20', '2026-11-28 10:29:20'),
(69, 69, 1, 33.20, NULL, NULL, '2026-11-28', '2026-11-28 10:29:20', '2026-11-28 10:29:20'),
(70, 70, 1, 57.90, NULL, NULL, '2026-11-28', '2026-11-28 10:29:20', '2026-11-28 10:29:20'),
(71, 71, 1, 38.90, NULL, NULL, '2026-11-28', '2026-11-28 10:29:20', '2026-11-28 10:29:20'),
(72, 72, 1, 45.90, NULL, NULL, '2026-11-28', '2026-11-28 10:29:20', '2026-11-28 10:29:20'),
(73, 73, 1, 45.90, NULL, NULL, '2026-11-28', '2026-11-28 10:29:21', '2026-11-28 10:29:21'),
(74, 74, 1, 107.90, NULL, NULL, '2026-11-28', '2026-11-28 10:29:21', '2026-11-28 10:29:21'),
(75, 75, 1, 96.90, NULL, NULL, '2026-11-28', '2026-11-28 10:29:21', '2026-11-28 10:29:21'),
(76, 1, 1, 85.90, 127.90, 32, '2026-11-29', '2026-11-29 06:31:50', '2026-11-29 06:31:50'),
(77, 2, 1, 85.90, 127.90, 32, '2026-11-29', '2026-11-29 06:31:50', '2026-11-29 06:31:50'),
(78, 3, 1, 30.70, 42.90, 28, '2026-11-29', '2026-11-29 06:31:50', '2026-11-29 06:31:50'),
(79, 4, 1, 30.70, 42.90, 28, '2026-11-29', '2026-11-29 06:31:50', '2026-11-29 06:31:50'),
(80, 5, 1, 30.70, 42.90, 28, '2026-11-29', '2026-11-29 06:31:50', '2026-11-29 06:31:50'),
(81, 6, 1, 30.70, 42.90, 28, '2026-11-29', '2026-11-29 06:31:50', '2026-11-29 06:31:50'),
(82, 7, 1, 21.90, 29.90, 26, '2026-11-29', '2026-11-29 06:31:50', '2026-11-29 06:31:50'),
(83, 8, 1, 46.90, 62.90, 25, '2026-11-29', '2026-11-29 06:31:50', '2026-11-29 06:31:50'),
(84, 9, 1, 60.90, 81.50, 25, '2026-11-29', '2026-11-29 06:31:50', '2026-11-29 06:31:50'),
(85, 10, 1, 13.40, 17.90, 25, '2026-11-29', '2026-11-29 06:31:50', '2026-11-29 06:31:50'),
(86, 11, 1, 44.90, 59.90, 25, '2026-11-29', '2026-11-29 06:31:50', '2026-11-29 06:31:50'),
(87, 12, 1, 80.50, 107.30, 24, '2026-11-29', '2026-11-29 06:31:50', '2026-11-29 06:31:50'),
(88, 13, 1, 35.20, 46.90, 24, '2026-11-29', '2026-11-29 06:31:50', '2026-11-29 06:31:50'),
(89, 14, 1, 35.20, 46.90, 24, '2026-11-29', '2026-11-29 06:31:50', '2026-11-29 06:31:50'),
(90, 15, 1, 36.20, 48.20, 24, '2026-11-29', '2026-11-29 06:31:50', '2026-11-29 06:31:50'),
(91, 16, 1, 22.50, 29.90, 24, '2026-11-29', '2026-11-29 06:31:50', '2026-11-29 06:31:50'),
(92, 17, 1, 37.30, 49.30, 24, '2026-11-29', '2026-11-29 06:31:50', '2026-11-29 06:31:50'),
(93, 18, 1, 47.90, 61.90, 22, '2026-11-29', '2026-11-29 06:31:50', '2026-11-29 06:31:50'),
(94, 19, 1, 68.20, 87.90, 22, '2026-11-29', '2026-11-29 06:31:50', '2026-11-29 06:31:50'),
(95, 20, 1, 68.70, 85.90, 20, '2026-11-29', '2026-11-29 06:31:50', '2026-11-29 06:31:50'),
(96, 21, 1, 27.80, 34.30, 18, '2026-11-29', '2026-11-29 06:31:50', '2026-11-29 06:31:50'),
(97, 22, 1, 42.90, 52.50, 18, '2026-11-29', '2026-11-29 06:31:50', '2026-11-29 06:31:50'),
(98, 23, 1, 16.60, 20.30, 18, '2026-11-29', '2026-11-29 06:31:50', '2026-11-29 06:31:50'),
(99, 24, 1, 107.90, 130.90, 17, '2026-11-29', '2026-11-29 06:31:50', '2026-11-29 06:31:50'),
(100, 25, 1, 102.90, 124.80, 17, '2026-11-29', '2026-11-29 06:31:50', '2026-11-29 06:31:50'),
(101, 26, 1, 65.60, 79.40, 17, '2026-11-29', '2026-11-29 06:31:50', '2026-11-29 06:31:50'),
(102, 27, 1, 41.70, 50.40, 17, '2026-11-29', '2026-11-29 06:31:50', '2026-11-29 06:31:50'),
(103, 28, 1, 69.30, 83.70, 17, '2026-11-29', '2026-11-29 06:31:50', '2026-11-29 06:31:50'),
(104, 29, 1, 24.40, 29.40, 17, '2026-11-29', '2026-11-29 06:31:50', '2026-11-29 06:31:50'),
(105, 30, 1, 43.60, 52.50, 16, '2026-11-29', '2026-11-29 06:31:50', '2026-11-29 06:31:50'),
(106, 31, 1, 22.90, 26.80, 14, '2026-11-29', '2026-11-29 06:31:50', '2026-11-29 06:31:50'),
(107, 32, 1, 21.30, 24.90, 14, '2026-11-29', '2026-11-29 06:31:50', '2026-11-29 06:31:50'),
(108, 33, 1, 23.35, 24.60, 5, '2026-11-29', '2026-11-29 06:31:50', '2026-11-29 06:31:50'),
(109, 34, 1, 28.38, 29.90, 5, '2026-11-29', '2026-11-29 06:31:50', '2026-11-29 06:31:50'),
(110, 35, 1, 42.90, NULL, NULL, '2026-11-29', '2026-11-29 06:31:50', '2026-11-29 06:31:50'),
(111, 36, 1, 40.71, 42.90, 5, '2026-11-29', '2026-11-29 06:31:50', '2026-11-29 06:31:50'),
(112, 37, 1, 50.40, NULL, NULL, '2026-11-29', '2026-11-29 06:31:52', '2026-11-29 06:31:52'),
(113, 38, 1, 45.90, NULL, NULL, '2026-11-29', '2026-11-29 06:31:52', '2026-11-29 06:31:52'),
(114, 39, 1, 26.80, NULL, NULL, '2026-11-29', '2026-11-29 06:31:52', '2026-11-29 06:31:52'),
(115, 40, 1, 23.63, 24.90, 5, '2026-11-29', '2026-11-29 06:31:52', '2026-11-29 06:31:52'),
(116, 41, 1, 49.73, 52.40, 5, '2026-11-29', '2026-11-29 06:31:52', '2026-11-29 06:31:52'),
(117, 42, 1, 50.70, NULL, NULL, '2026-11-29', '2026-11-29 06:31:52', '2026-11-29 06:31:52'),
(118, 43, 1, 24.58, 25.90, 5, '2026-11-29', '2026-11-29 06:31:52', '2026-11-29 06:31:52'),
(119, 44, 1, 50.70, NULL, NULL, '2026-11-29', '2026-11-29 06:31:52', '2026-11-29 06:31:52'),
(120, 45, 1, 31.90, NULL, NULL, '2026-11-29', '2026-11-29 06:31:52', '2026-11-29 06:31:52'),
(121, 46, 1, 49.70, NULL, NULL, '2026-11-29', '2026-11-29 06:31:52', '2026-11-29 06:31:52'),
(122, 47, 1, 55.80, NULL, NULL, '2026-11-29', '2026-11-29 06:31:52', '2026-11-29 06:31:52'),
(123, 48, 1, 64.30, NULL, NULL, '2026-11-29', '2026-11-29 06:31:52', '2026-11-29 06:31:52'),
(124, 49, 1, 32.90, NULL, NULL, '2026-11-29', '2026-11-29 06:31:52', '2026-11-29 06:31:52'),
(125, 50, 1, 125.20, NULL, NULL, '2026-11-29', '2026-11-29 06:31:52', '2026-11-29 06:31:52'),
(126, 51, 1, 89.30, NULL, NULL, '2026-11-29', '2026-11-29 06:31:52', '2026-11-29 06:31:52'),
(127, 52, 1, 16.90, NULL, NULL, '2026-11-29', '2026-11-29 06:31:52', '2026-11-29 06:31:52'),
(128, 53, 1, 141.40, NULL, NULL, '2026-11-29', '2026-11-29 06:31:52', '2026-11-29 06:31:52'),
(129, 54, 1, 126.40, NULL, NULL, '2026-11-29', '2026-11-29 06:31:52', '2026-11-29 06:31:52'),
(130, 55, 1, 43.90, NULL, NULL, '2026-11-29', '2026-11-29 06:31:52', '2026-11-29 06:31:52'),
(131, 56, 1, 30.90, NULL, NULL, '2026-11-29', '2026-11-29 06:31:52', '2026-11-29 06:31:52'),
(132, 57, 1, 23.48, 293.55, 92, '2026-11-29', '2026-11-29 06:31:52', '2026-11-29 06:31:52'),
(133, 58, 1, 52.30, NULL, NULL, '2026-11-29', '2026-11-29 06:31:52', '2026-11-29 06:31:52'),
(134, 59, 1, 43.90, NULL, NULL, '2026-11-29', '2026-11-29 06:31:52', '2026-11-29 06:31:52'),
(135, 60, 1, 92.30, NULL, NULL, '2026-11-29', '2026-11-29 06:31:52', '2026-11-29 06:31:52'),
(136, 61, 1, 78.30, NULL, NULL, '2026-11-29', '2026-11-29 06:31:52', '2026-11-29 06:31:52'),
(137, 62, 1, 162.65, NULL, NULL, '2026-11-29', '2026-11-29 06:31:52', '2026-11-29 06:31:52'),
(138, 63, 1, 54.70, NULL, NULL, '2026-11-29', '2026-11-29 06:31:52', '2026-11-29 06:31:52'),
(139, 64, 1, 85.30, NULL, NULL, '2026-11-29', '2026-11-29 06:31:52', '2026-11-29 06:31:52'),
(140, 65, 1, 42.90, NULL, NULL, '2026-11-29', '2026-11-29 06:31:52', '2026-11-29 06:31:52'),
(141, 66, 1, 34.07, 35.90, 5, '2026-11-29', '2026-11-29 06:31:52', '2026-11-29 06:31:52'),
(142, 67, 1, 108.40, NULL, NULL, '2026-11-29', '2026-11-29 06:31:52', '2026-11-29 06:31:52'),
(143, 68, 1, 115.60, NULL, NULL, '2026-11-29', '2026-11-29 06:31:52', '2026-11-29 06:31:52'),
(144, 69, 1, 33.20, NULL, NULL, '2026-11-29', '2026-11-29 06:31:52', '2026-11-29 06:31:52'),
(145, 71, 1, 38.90, NULL, NULL, '2026-11-29', '2026-11-29 06:31:52', '2026-11-29 06:31:52'),
(146, 72, 1, 45.90, NULL, NULL, '2026-11-29', '2026-11-29 06:31:52', '2026-11-29 06:31:52'),
(147, 73, 1, 45.90, NULL, NULL, '2026-11-29', '2026-11-29 06:31:52', '2026-11-29 06:31:52'),
(148, 74, 1, 107.90, NULL, NULL, '2026-11-29', '2026-11-29 06:31:53', '2026-11-29 06:31:53'),
(149, 75, 1, 96.90, NULL, NULL, '2026-11-29', '2026-11-29 06:31:53', '2026-11-29 06:31:53'),
(150, 70, 1, 57.90, NULL, NULL, '2026-11-29', '2026-11-29 06:31:53', '2026-11-29 06:31:53'),
(151, 2, 1, 85.90, 127.90, 32, '2026-11-30', '2026-11-30 08:10:39', '2026-11-30 08:10:39'),
(152, 3, 1, 30.70, 42.90, 28, '2026-11-30', '2026-11-30 08:10:39', '2026-11-30 08:10:39'),
(153, 4, 1, 30.70, 42.90, 28, '2026-11-30', '2026-11-30 08:10:39', '2026-11-30 08:10:39'),
(154, 5, 1, 30.70, 42.90, 28, '2026-11-30', '2026-11-30 08:10:39', '2026-11-30 08:10:39'),
(155, 6, 1, 30.70, 42.90, 28, '2026-11-30', '2026-11-30 08:10:39', '2026-11-30 08:10:39'),
(156, 7, 1, 21.90, 29.90, 26, '2026-11-30', '2026-11-30 08:10:39', '2026-11-30 08:10:39'),
(157, 8, 1, 46.90, 62.90, 25, '2026-11-30', '2026-11-30 08:10:39', '2026-11-30 08:10:39'),
(158, 9, 1, 60.90, 81.50, 25, '2026-11-30', '2026-11-30 08:10:39', '2026-11-30 08:10:39'),
(159, 10, 1, 13.40, 17.90, 25, '2026-11-30', '2026-11-30 08:10:39', '2026-11-30 08:10:39'),
(160, 11, 1, 44.90, 59.90, 25, '2026-11-30', '2026-11-30 08:10:39', '2026-11-30 08:10:39'),
(161, 12, 1, 80.50, 107.30, 24, '2026-11-30', '2026-11-30 08:10:39', '2026-11-30 08:10:39'),
(162, 13, 1, 35.20, 46.90, 24, '2026-11-30', '2026-11-30 08:10:39', '2026-11-30 08:10:39'),
(163, 14, 1, 35.20, 46.90, 24, '2026-11-30', '2026-11-30 08:10:39', '2026-11-30 08:10:39'),
(164, 15, 1, 36.20, 48.20, 24, '2026-11-30', '2026-11-30 08:10:39', '2026-11-30 08:10:39'),
(165, 16, 1, 22.50, 29.90, 24, '2026-11-30', '2026-11-30 08:10:39', '2026-11-30 08:10:39'),
(166, 17, 1, 37.30, 49.30, 24, '2026-11-30', '2026-11-30 08:10:39', '2026-11-30 08:10:39'),
(167, 18, 1, 47.90, 61.90, 22, '2026-11-30', '2026-11-30 08:10:39', '2026-11-30 08:10:39'),
(168, 19, 1, 68.20, 87.90, 22, '2026-11-30', '2026-11-30 08:10:39', '2026-11-30 08:10:39'),
(169, 20, 1, 68.70, 85.90, 20, '2026-11-30', '2026-11-30 08:10:39', '2026-11-30 08:10:39'),
(170, 21, 1, 27.80, 34.30, 18, '2026-11-30', '2026-11-30 08:10:39', '2026-11-30 08:10:39'),
(171, 22, 1, 42.90, 52.50, 18, '2026-11-30', '2026-11-30 08:10:39', '2026-11-30 08:10:39'),
(172, 23, 1, 16.60, 20.30, 18, '2026-11-30', '2026-11-30 08:10:39', '2026-11-30 08:10:39'),
(173, 24, 1, 107.90, 130.90, 17, '2026-11-30', '2026-11-30 08:10:39', '2026-11-30 08:10:39'),
(174, 25, 1, 102.90, 124.80, 17, '2026-11-30', '2026-11-30 08:10:39', '2026-11-30 08:10:39'),
(175, 26, 1, 65.60, 79.40, 17, '2026-11-30', '2026-11-30 08:10:39', '2026-11-30 08:10:39'),
(176, 27, 1, 41.70, 50.40, 17, '2026-11-30', '2026-11-30 08:10:39', '2026-11-30 08:10:39'),
(177, 28, 1, 69.30, 83.70, 17, '2026-11-30', '2026-11-30 08:10:39', '2026-11-30 08:10:39'),
(178, 29, 1, 24.40, 29.40, 17, '2026-11-30', '2026-11-30 08:10:39', '2026-11-30 08:10:39'),
(179, 30, 1, 43.60, 52.50, 16, '2026-11-30', '2026-11-30 08:10:39', '2026-11-30 08:10:39'),
(180, 31, 1, 22.90, 26.80, 14, '2026-11-30', '2026-11-30 08:10:39', '2026-11-30 08:10:39'),
(181, 32, 1, 21.30, 24.90, 14, '2026-11-30', '2026-11-30 08:10:39', '2026-11-30 08:10:39'),
(182, 33, 1, 23.35, 24.60, 5, '2026-11-30', '2026-11-30 08:10:39', '2026-11-30 08:10:39'),
(183, 34, 1, 28.38, 29.90, 5, '2026-11-30', '2026-11-30 08:10:39', '2026-11-30 08:10:39'),
(184, 35, 1, 42.90, NULL, NULL, '2026-11-30', '2026-11-30 08:10:39', '2026-11-30 08:10:39'),
(185, 36, 1, 40.71, 42.90, 5, '2026-11-30', '2026-11-30 08:10:39', '2026-11-30 08:10:39'),
(186, 37, 1, 50.40, NULL, NULL, '2026-11-30', '2026-11-30 08:10:39', '2026-11-30 08:10:39'),
(187, 38, 1, 45.90, NULL, NULL, '2026-11-30', '2026-11-30 08:10:41', '2026-11-30 08:10:41'),
(188, 39, 1, 26.80, NULL, NULL, '2026-11-30', '2026-11-30 08:10:41', '2026-11-30 08:10:41'),
(189, 40, 1, 23.63, 24.90, 5, '2026-11-30', '2026-11-30 08:10:41', '2026-11-30 08:10:41'),
(190, 41, 1, 49.73, 52.40, 5, '2026-11-30', '2026-11-30 08:10:41', '2026-11-30 08:10:41'),
(191, 42, 1, 50.70, NULL, NULL, '2026-11-30', '2026-11-30 08:10:41', '2026-11-30 08:10:41'),
(192, 43, 1, 24.58, 25.90, 5, '2026-11-30', '2026-11-30 08:10:41', '2026-11-30 08:10:41'),
(193, 44, 1, 50.70, NULL, NULL, '2026-11-30', '2026-11-30 08:10:41', '2026-11-30 08:10:41'),
(194, 45, 1, 31.90, NULL, NULL, '2026-11-30', '2026-11-30 08:10:41', '2026-11-30 08:10:41'),
(195, 46, 1, 49.70, NULL, NULL, '2026-11-30', '2026-11-30 08:10:41', '2026-11-30 08:10:41'),
(196, 47, 1, 55.80, NULL, NULL, '2026-11-30', '2026-11-30 08:10:41', '2026-11-30 08:10:41'),
(197, 48, 1, 64.30, NULL, NULL, '2026-11-30', '2026-11-30 08:10:41', '2026-11-30 08:10:41'),
(198, 49, 1, 32.90, NULL, NULL, '2026-11-30', '2026-11-30 08:10:41', '2026-11-30 08:10:41'),
(199, 50, 1, 125.20, NULL, NULL, '2026-11-30', '2026-11-30 08:10:41', '2026-11-30 08:10:41'),
(200, 51, 1, 89.30, NULL, NULL, '2026-11-30', '2026-11-30 08:10:41', '2026-11-30 08:10:41'),
(201, 52, 1, 16.90, NULL, NULL, '2026-11-30', '2026-11-30 08:10:41', '2026-11-30 08:10:41'),
(202, 53, 1, 141.40, NULL, NULL, '2026-11-30', '2026-11-30 08:10:41', '2026-11-30 08:10:41'),
(203, 54, 1, 126.40, NULL, NULL, '2026-11-30', '2026-11-30 08:10:41', '2026-11-30 08:10:41'),
(204, 55, 1, 43.90, NULL, NULL, '2026-11-30', '2026-11-30 08:10:41', '2026-11-30 08:10:41'),
(205, 56, 1, 30.90, NULL, NULL, '2026-11-30', '2026-11-30 08:10:41', '2026-11-30 08:10:41'),
(206, 76, 1, 93.40, NULL, NULL, '2026-11-30', '2026-11-30 08:10:41', '2026-11-30 08:10:41'),
(207, 57, 1, 23.48, 293.55, 92, '2026-11-30', '2026-11-30 08:10:41', '2026-11-30 08:10:41'),
(208, 58, 1, 52.30, NULL, NULL, '2026-11-30', '2026-11-30 08:10:41', '2026-11-30 08:10:41'),
(209, 59, 1, 43.90, NULL, NULL, '2026-11-30', '2026-11-30 08:10:41', '2026-11-30 08:10:41'),
(210, 60, 1, 92.30, NULL, NULL, '2026-11-30', '2026-11-30 08:10:41', '2026-11-30 08:10:41'),
(211, 61, 1, 78.30, NULL, NULL, '2026-11-30', '2026-11-30 08:10:41', '2026-11-30 08:10:41'),
(212, 62, 1, 162.65, NULL, NULL, '2026-11-30', '2026-11-30 08:10:41', '2026-11-30 08:10:41'),
(213, 64, 1, 85.30, NULL, NULL, '2026-11-30', '2026-11-30 08:10:41', '2026-11-30 08:10:41'),
(214, 65, 1, 42.90, NULL, NULL, '2026-11-30', '2026-11-30 08:10:41', '2026-11-30 08:10:41'),
(215, 66, 1, 34.07, 35.90, 5, '2026-11-30', '2026-11-30 08:10:41', '2026-11-30 08:10:41'),
(216, 67, 1, 108.40, NULL, NULL, '2026-11-30', '2026-11-30 08:10:41', '2026-11-30 08:10:41'),
(217, 68, 1, 115.60, NULL, NULL, '2026-11-30', '2026-11-30 08:10:41', '2026-11-30 08:10:41'),
(218, 69, 1, 33.20, NULL, NULL, '2026-11-30', '2026-11-30 08:10:41', '2026-11-30 08:10:41'),
(219, 71, 1, 38.90, NULL, NULL, '2026-11-30', '2026-11-30 08:10:41', '2026-11-30 08:10:41'),
(220, 72, 1, 45.90, NULL, NULL, '2026-11-30', '2026-11-30 08:10:41', '2026-11-30 08:10:41'),
(221, 73, 1, 45.90, NULL, NULL, '2026-11-30', '2026-11-30 08:10:41', '2026-11-30 08:10:41'),
(222, 74, 1, 107.90, NULL, NULL, '2026-11-30', '2026-11-30 08:10:41', '2026-11-30 08:10:41'),
(223, 1, 1, 85.90, 127.90, 32, '2026-11-30', '2026-11-30 08:10:42', '2026-11-30 08:10:42'),
(224, 63, 1, 54.70, NULL, NULL, '2026-11-30', '2026-11-30 08:10:42', '2026-11-30 08:10:42'),
(225, 75, 1, 96.90, NULL, NULL, '2026-11-30', '2026-11-30 08:10:42', '2026-11-30 08:10:42'),
(226, 70, 1, 57.90, NULL, NULL, '2026-11-30', '2026-11-30 08:10:42', '2026-11-30 08:10:42'),
(227, 77, 1, 59.90, 63.90, 6, '2026-11-30', '2026-11-30 11:39:52', '2026-11-30 11:39:52'),
(228, 2, 1, 85.90, 127.90, 32, '2026-12-01', '2026-12-01 08:07:43', '2026-12-01 08:07:43'),
(229, 5, 1, 30.70, 42.90, 28, '2026-12-01', '2026-12-01 08:07:43', '2026-12-01 08:07:43'),
(230, 6, 1, 30.70, 42.90, 28, '2026-12-01', '2026-12-01 08:07:43', '2026-12-01 08:07:43'),
(231, 3, 1, 30.70, 42.90, 28, '2026-12-01', '2026-12-01 08:07:43', '2026-12-01 08:07:43'),
(232, 4, 1, 30.70, 42.90, 28, '2026-12-01', '2026-12-01 08:07:43', '2026-12-01 08:07:43'),
(233, 7, 1, 21.90, 29.90, 26, '2026-12-01', '2026-12-01 08:07:43', '2026-12-01 08:07:43'),
(234, 8, 1, 46.90, 62.90, 25, '2026-12-01', '2026-12-01 08:07:43', '2026-12-01 08:07:43'),
(235, 9, 1, 60.90, 81.50, 25, '2026-12-01', '2026-12-01 08:07:43', '2026-12-01 08:07:43'),
(236, 10, 1, 13.40, 17.90, 25, '2026-12-01', '2026-12-01 08:07:43', '2026-12-01 08:07:43'),
(237, 11, 1, 44.90, 59.90, 25, '2026-12-01', '2026-12-01 08:07:43', '2026-12-01 08:07:43'),
(238, 12, 1, 80.50, 107.30, 24, '2026-12-01', '2026-12-01 08:07:43', '2026-12-01 08:07:43'),
(239, 13, 1, 35.20, 46.90, 24, '2026-12-01', '2026-12-01 08:07:43', '2026-12-01 08:07:43'),
(240, 14, 1, 35.20, 46.90, 24, '2026-12-01', '2026-12-01 08:07:43', '2026-12-01 08:07:43'),
(241, 15, 1, 36.20, 48.20, 24, '2026-12-01', '2026-12-01 08:07:43', '2026-12-01 08:07:43'),
(242, 16, 1, 22.50, 29.90, 24, '2026-12-01', '2026-12-01 08:07:43', '2026-12-01 08:07:43'),
(243, 17, 1, 37.30, 49.30, 24, '2026-12-01', '2026-12-01 08:07:43', '2026-12-01 08:07:43'),
(244, 18, 1, 47.90, 61.90, 22, '2026-12-01', '2026-12-01 08:07:43', '2026-12-01 08:07:43'),
(245, 20, 1, 68.70, 85.90, 20, '2026-12-01', '2026-12-01 08:07:43', '2026-12-01 08:07:43'),
(246, 21, 1, 27.80, 34.30, 18, '2026-12-01', '2026-12-01 08:07:43', '2026-12-01 08:07:43'),
(247, 22, 1, 42.90, 52.50, 18, '2026-12-01', '2026-12-01 08:07:43', '2026-12-01 08:07:43'),
(248, 23, 1, 16.60, 20.30, 18, '2026-12-01', '2026-12-01 08:07:43', '2026-12-01 08:07:43'),
(249, 24, 1, 107.90, 130.90, 17, '2026-12-01', '2026-12-01 08:07:44', '2026-12-01 08:07:44'),
(250, 25, 1, 102.90, 124.80, 17, '2026-12-01', '2026-12-01 08:07:44', '2026-12-01 08:07:44'),
(251, 26, 1, 65.60, 79.40, 17, '2026-12-01', '2026-12-01 08:07:44', '2026-12-01 08:07:44'),
(252, 27, 1, 41.70, 50.40, 17, '2026-12-01', '2026-12-01 08:07:44', '2026-12-01 08:07:44'),
(253, 28, 1, 69.30, 83.70, 17, '2026-12-01', '2026-12-01 08:07:44', '2026-12-01 08:07:44'),
(254, 29, 1, 24.40, 29.40, 17, '2026-12-01', '2026-12-01 08:07:44', '2026-12-01 08:07:44'),
(255, 30, 1, 43.60, 52.50, 16, '2026-12-01', '2026-12-01 08:07:44', '2026-12-01 08:07:44'),
(256, 31, 1, 22.90, 26.80, 14, '2026-12-01', '2026-12-01 08:07:44', '2026-12-01 08:07:44'),
(257, 32, 1, 21.30, 24.90, 14, '2026-12-01', '2026-12-01 08:07:44', '2026-12-01 08:07:44'),
(258, 33, 1, 23.35, 24.60, 5, '2026-12-01', '2026-12-01 08:07:44', '2026-12-01 08:07:44'),
(259, 34, 1, 28.38, 29.90, 5, '2026-12-01', '2026-12-01 08:07:44', '2026-12-01 08:07:44'),
(260, 37, 1, 50.40, NULL, NULL, '2026-12-01', '2026-12-01 08:07:44', '2026-12-01 08:07:44'),
(261, 39, 1, 26.80, NULL, NULL, '2026-12-01', '2026-12-01 08:07:44', '2026-12-01 08:07:44'),
(262, 40, 1, 23.63, 24.90, 5, '2026-12-01', '2026-12-01 08:07:44', '2026-12-01 08:07:44'),
(263, 41, 1, 49.73, 52.40, 5, '2026-12-01', '2026-12-01 08:07:44', '2026-12-01 08:07:44'),
(264, 42, 1, 50.70, NULL, NULL, '2026-12-01', '2026-12-01 08:07:45', '2026-12-01 08:07:45'),
(265, 72, 1, 45.90, NULL, NULL, '2026-12-01', '2026-12-01 08:07:45', '2026-12-01 08:07:45'),
(266, 73, 1, 45.90, NULL, NULL, '2026-12-01', '2026-12-01 08:07:45', '2026-12-01 08:07:45'),
(267, 43, 1, 24.58, 25.90, 5, '2026-12-01', '2026-12-01 08:07:45', '2026-12-01 08:07:45'),
(268, 44, 1, 50.70, NULL, NULL, '2026-12-01', '2026-12-01 08:07:45', '2026-12-01 08:07:45'),
(269, 45, 1, 31.90, NULL, NULL, '2026-12-01', '2026-12-01 08:07:45', '2026-12-01 08:07:45'),
(270, 46, 1, 49.70, NULL, NULL, '2026-12-01', '2026-12-01 08:07:45', '2026-12-01 08:07:45'),
(271, 47, 1, 55.80, NULL, NULL, '2026-12-01', '2026-12-01 08:07:45', '2026-12-01 08:07:45'),
(272, 48, 1, 64.30, NULL, NULL, '2026-12-01', '2026-12-01 08:07:45', '2026-12-01 08:07:45'),
(273, 49, 1, 32.90, NULL, NULL, '2026-12-01', '2026-12-01 08:07:45', '2026-12-01 08:07:45'),
(274, 50, 1, 125.20, NULL, NULL, '2026-12-01', '2026-12-01 08:07:45', '2026-12-01 08:07:45'),
(275, 51, 1, 89.30, NULL, NULL, '2026-12-01', '2026-12-01 08:07:45', '2026-12-01 08:07:45'),
(276, 52, 1, 16.90, NULL, NULL, '2026-12-01', '2026-12-01 08:07:45', '2026-12-01 08:07:45'),
(277, 53, 1, 141.40, NULL, NULL, '2026-12-01', '2026-12-01 08:07:45', '2026-12-01 08:07:45'),
(278, 54, 1, 126.40, NULL, NULL, '2026-12-01', '2026-12-01 08:07:45', '2026-12-01 08:07:45'),
(279, 55, 1, 43.90, NULL, NULL, '2026-12-01', '2026-12-01 08:07:45', '2026-12-01 08:07:45'),
(280, 56, 1, 30.90, NULL, NULL, '2026-12-01', '2026-12-01 08:07:45', '2026-12-01 08:07:45'),
(281, 76, 1, 93.40, NULL, NULL, '2026-12-01', '2026-12-01 08:07:45', '2026-12-01 08:07:45'),
(282, 57, 1, 23.48, 293.55, 92, '2026-12-01', '2026-12-01 08:07:45', '2026-12-01 08:07:45'),
(283, 58, 1, 52.30, NULL, NULL, '2026-12-01', '2026-12-01 08:07:45', '2026-12-01 08:07:45'),
(284, 59, 1, 43.90, NULL, NULL, '2026-12-01', '2026-12-01 08:07:45', '2026-12-01 08:07:45'),
(285, 60, 1, 92.30, NULL, NULL, '2026-12-01', '2026-12-01 08:07:45', '2026-12-01 08:07:45'),
(286, 61, 1, 78.30, NULL, NULL, '2026-12-01', '2026-12-01 08:07:45', '2026-12-01 08:07:45'),
(287, 35, 1, 42.90, NULL, NULL, '2026-12-01', '2026-12-01 08:07:45', '2026-12-01 08:07:45'),
(288, 62, 1, 162.65, NULL, NULL, '2026-12-01', '2026-12-01 08:07:45', '2026-12-01 08:07:45'),
(289, 64, 1, 85.30, NULL, NULL, '2026-12-01', '2026-12-01 08:07:45', '2026-12-01 08:07:45'),
(290, 65, 1, 42.90, NULL, NULL, '2026-12-01', '2026-12-01 08:07:45', '2026-12-01 08:07:45'),
(291, 66, 1, 34.07, 35.90, 5, '2026-12-01', '2026-12-01 08:07:45', '2026-12-01 08:07:45'),
(292, 67, 1, 108.40, NULL, NULL, '2026-12-01', '2026-12-01 08:07:45', '2026-12-01 08:07:45'),
(293, 68, 1, 115.60, NULL, NULL, '2026-12-01', '2026-12-01 08:07:45', '2026-12-01 08:07:45'),
(294, 38, 1, 45.90, NULL, NULL, '2026-12-01', '2026-12-01 08:07:45', '2026-12-01 08:07:45'),
(295, 69, 1, 33.20, NULL, NULL, '2026-12-01', '2026-12-01 08:07:45', '2026-12-01 08:07:45'),
(296, 71, 1, 38.90, NULL, NULL, '2026-12-01', '2026-12-01 08:07:45', '2026-12-01 08:07:45'),
(297, 74, 1, 107.90, NULL, NULL, '2026-12-01', '2026-12-01 08:07:45', '2026-12-01 08:07:45'),
(298, 1, 1, 85.90, 127.90, 32, '2026-12-01', '2026-12-01 08:07:45', '2026-12-01 08:07:45'),
(299, 19, 1, 68.20, 87.90, 22, '2026-12-01', '2026-12-01 08:07:45', '2026-12-01 08:07:45'),
(300, 36, 1, 40.71, 42.90, 5, '2026-12-01', '2026-12-01 08:07:47', '2026-12-01 08:07:47'),
(301, 63, 1, 54.70, NULL, NULL, '2026-12-01', '2026-12-01 08:07:47', '2026-12-01 08:07:47'),
(302, 70, 1, 57.90, NULL, NULL, '2026-12-01', '2026-12-01 08:07:47', '2026-12-01 08:07:47'),
(308, 77, 2, 39.19, NULL, NULL, '2026-12-01', '2026-12-01 10:07:16', '2026-12-01 10:18:00'),
(309, 77, 1, 59.90, 63.90, 6, '2026-12-01', '2026-12-01 10:17:26', '2026-12-01 10:17:26'),
(310, 2, 1, 85.90, 127.90, 32, '2026-12-02', '2026-12-02 10:50:49', '2026-12-02 10:50:49'),
(311, 7, 1, 21.90, 29.90, 26, '2026-12-02', '2026-12-02 10:50:49', '2026-12-02 10:50:49'),
(312, 8, 1, 46.90, 62.90, 25, '2026-12-02', '2026-12-02 10:50:49', '2026-12-02 10:50:49'),
(313, 9, 1, 60.90, 81.50, 25, '2026-12-02', '2026-12-02 10:50:49', '2026-12-02 10:50:49'),
(314, 10, 1, 13.40, 17.90, 25, '2026-12-02', '2026-12-02 10:50:49', '2026-12-02 10:50:49'),
(315, 11, 1, 44.90, 59.90, 25, '2026-12-02', '2026-12-02 10:50:49', '2026-12-02 10:50:49'),
(316, 12, 1, 80.50, 107.30, 24, '2026-12-02', '2026-12-02 10:50:49', '2026-12-02 10:50:49'),
(317, 13, 1, 35.20, 46.90, 24, '2026-12-02', '2026-12-02 10:50:49', '2026-12-02 10:50:49'),
(318, 14, 1, 35.20, 46.90, 24, '2026-12-02', '2026-12-02 10:50:49', '2026-12-02 10:50:49'),
(319, 15, 1, 36.20, 48.20, 24, '2026-12-02', '2026-12-02 10:50:49', '2026-12-02 10:50:49'),
(320, 17, 1, 37.30, 49.30, 24, '2026-12-02', '2026-12-02 10:50:49', '2026-12-02 10:50:49'),
(321, 18, 1, 47.90, 61.90, 22, '2026-12-02', '2026-12-02 10:50:49', '2026-12-02 10:50:49'),
(322, 20, 1, 68.70, 85.90, 20, '2026-12-02', '2026-12-02 10:50:49', '2026-12-02 10:50:49'),
(323, 21, 1, 27.80, 34.30, 18, '2026-12-02', '2026-12-02 10:50:49', '2026-12-02 10:50:49'),
(324, 22, 1, 42.90, 52.50, 18, '2026-12-02', '2026-12-02 10:50:49', '2026-12-02 10:50:49'),
(325, 23, 1, 16.60, 20.30, 18, '2026-12-02', '2026-12-02 10:50:49', '2026-12-02 10:50:49'),
(326, 24, 1, 107.90, 130.90, 17, '2026-12-02', '2026-12-02 10:50:49', '2026-12-02 10:50:49'),
(327, 25, 1, 102.90, 124.80, 17, '2026-12-02', '2026-12-02 10:50:49', '2026-12-02 10:50:49'),
(328, 26, 1, 65.60, 79.40, 17, '2026-12-02', '2026-12-02 10:50:49', '2026-12-02 10:50:49'),
(329, 27, 1, 41.70, 50.40, 17, '2026-12-02', '2026-12-02 10:50:49', '2026-12-02 10:50:49'),
(330, 28, 1, 69.30, 83.70, 17, '2026-12-02', '2026-12-02 10:50:49', '2026-12-02 10:50:49'),
(331, 29, 1, 24.40, 29.40, 17, '2026-12-02', '2026-12-02 10:50:49', '2026-12-02 10:50:49'),
(332, 30, 1, 43.60, 52.50, 16, '2026-12-02', '2026-12-02 10:50:49', '2026-12-02 10:50:49'),
(333, 31, 1, 22.90, 26.80, 14, '2026-12-02', '2026-12-02 10:50:49', '2026-12-02 10:50:49'),
(334, 32, 1, 21.30, 24.90, 14, '2026-12-02', '2026-12-02 10:50:49', '2026-12-02 10:50:49'),
(335, 33, 1, 23.35, 24.60, 5, '2026-12-02', '2026-12-02 10:50:49', '2026-12-02 10:50:49'),
(336, 34, 1, 29.32, 30.90, 5, '2026-12-02', '2026-12-02 10:50:49', '2026-12-02 10:50:49'),
(337, 5, 1, 43.56, 45.90, 5, '2026-12-02', '2026-12-02 10:50:49', '2026-12-02 10:50:49'),
(338, 6, 1, 43.56, 45.90, 5, '2026-12-02', '2026-12-02 10:50:49', '2026-12-02 10:50:49'),
(339, 37, 1, 50.40, NULL, NULL, '2026-12-02', '2026-12-02 10:50:49', '2026-12-02 10:50:49'),
(340, 39, 1, 26.80, NULL, NULL, '2026-12-02', '2026-12-02 10:50:49', '2026-12-02 10:50:49'),
(341, 40, 1, 23.63, 24.90, 5, '2026-12-02', '2026-12-02 10:50:49', '2026-12-02 10:50:49'),
(342, 78, 1, 86.80, NULL, NULL, '2026-12-02', '2026-12-02 10:50:49', '2026-12-02 10:50:49'),
(343, 41, 1, 49.73, 52.40, 5, '2026-12-02', '2026-12-02 10:50:49', '2026-12-02 10:50:49'),
(344, 42, 1, 50.70, NULL, NULL, '2026-12-02', '2026-12-02 10:50:49', '2026-12-02 10:50:49'),
(345, 72, 1, 42.90, NULL, NULL, '2026-12-02', '2026-12-02 10:50:49', '2026-12-02 10:50:49'),
(346, 73, 1, 42.90, NULL, NULL, '2026-12-02', '2026-12-02 11:11:34', '2026-12-02 11:11:34'),
(347, 43, 1, 24.58, 25.90, 5, '2026-12-02', '2026-12-02 11:11:34', '2026-12-02 11:11:34'),
(348, 44, 1, 50.70, NULL, NULL, '2026-12-02', '2026-12-02 11:11:34', '2026-12-02 11:11:34'),
(349, 48, 1, 64.30, NULL, NULL, '2026-12-02', '2026-12-02 11:11:34', '2026-12-02 11:11:34'),
(350, 47, 1, 58.50, NULL, NULL, '2026-12-02', '2026-12-02 11:11:34', '2026-12-02 11:11:34'),
(351, 45, 1, 31.90, NULL, NULL, '2026-12-02', '2026-12-02 11:11:34', '2026-12-02 11:11:34'),
(352, 46, 1, 49.70, NULL, NULL, '2026-12-02', '2026-12-02 11:11:34', '2026-12-02 11:11:34'),
(353, 16, 1, 22.50, NULL, NULL, '2026-12-02', '2026-12-02 11:11:34', '2026-12-02 11:11:34'),
(354, 49, 1, 32.90, NULL, NULL, '2026-12-02', '2026-12-02 11:11:34', '2026-12-02 11:11:34'),
(355, 50, 1, 125.20, NULL, NULL, '2026-12-02', '2026-12-02 11:11:34', '2026-12-02 11:11:34'),
(356, 51, 1, 89.30, NULL, NULL, '2026-12-02', '2026-12-02 11:11:34', '2026-12-02 11:11:34'),
(357, 52, 1, 16.90, NULL, NULL, '2026-12-02', '2026-12-02 11:11:34', '2026-12-02 11:11:34'),
(358, 53, 1, 141.40, NULL, NULL, '2026-12-02', '2026-12-02 11:11:34', '2026-12-02 11:11:34'),
(359, 54, 1, 126.40, NULL, NULL, '2026-12-02', '2026-12-02 11:11:34', '2026-12-02 11:11:34'),
(360, 55, 1, 43.90, NULL, NULL, '2026-12-02', '2026-12-02 11:11:34', '2026-12-02 11:11:34'),
(361, 4, 1, 45.90, NULL, NULL, '2026-12-02', '2026-12-02 11:11:34', '2026-12-02 11:11:34'),
(362, 56, 1, 30.90, NULL, NULL, '2026-12-02', '2026-12-02 11:11:34', '2026-12-02 11:11:34'),
(363, 76, 1, 93.40, NULL, NULL, '2026-12-02', '2026-12-02 11:11:34', '2026-12-02 11:11:34'),
(364, 57, 1, 23.48, 293.55, 92, '2026-12-02', '2026-12-02 11:11:34', '2026-12-02 11:11:34'),
(365, 58, 1, 52.30, NULL, NULL, '2026-12-02', '2026-12-02 11:11:34', '2026-12-02 11:11:34'),
(366, 59, 1, 43.90, NULL, NULL, '2026-12-02', '2026-12-02 11:11:34', '2026-12-02 11:11:34'),
(367, 60, 1, 92.30, NULL, NULL, '2026-12-02', '2026-12-02 11:11:34', '2026-12-02 11:11:34'),
(368, 61, 1, 78.30, NULL, NULL, '2026-12-02', '2026-12-02 11:11:34', '2026-12-02 11:11:34'),
(369, 35, 1, 42.90, NULL, NULL, '2026-12-02', '2026-12-02 11:11:34', '2026-12-02 11:11:34'),
(370, 62, 1, 162.65, NULL, NULL, '2026-12-02', '2026-12-02 11:11:34', '2026-12-02 11:11:34'),
(371, 64, 1, 85.30, NULL, NULL, '2026-12-02', '2026-12-02 11:11:34', '2026-12-02 11:11:34'),
(372, 65, 1, 42.90, NULL, NULL, '2026-12-02', '2026-12-02 11:11:34', '2026-12-02 11:11:34'),
(373, 66, 1, 34.07, 35.90, 5, '2026-12-02', '2026-12-02 11:11:34', '2026-12-02 11:11:34'),
(374, 67, 1, 108.40, NULL, NULL, '2026-12-02', '2026-12-02 11:11:34', '2026-12-02 11:11:34'),
(375, 75, 1, 96.90, NULL, NULL, '2026-12-02', '2026-12-02 11:11:34', '2026-12-02 11:11:34'),
(376, 68, 1, 115.60, NULL, NULL, '2026-12-02', '2026-12-02 11:11:34', '2026-12-02 11:11:34'),
(377, 38, 1, 45.90, NULL, NULL, '2026-12-02', '2026-12-02 11:11:34', '2026-12-02 11:11:34'),
(378, 69, 1, 33.20, NULL, NULL, '2026-12-02', '2026-12-02 11:11:34', '2026-12-02 11:11:34'),
(379, 70, 1, 57.90, NULL, NULL, '2026-12-02', '2026-12-02 11:11:34', '2026-12-02 11:11:34'),
(380, 71, 1, 38.90, NULL, NULL, '2026-12-02', '2026-12-02 11:11:34', '2026-12-02 11:11:34'),
(381, 74, 1, 107.90, NULL, NULL, '2026-12-02', '2026-12-02 11:11:34', '2026-12-02 11:11:34'),
(382, 1, 1, 85.90, 127.90, 32, '2026-12-02', '2026-12-02 11:11:35', '2026-12-02 11:11:35'),
(383, 19, 1, 68.20, 87.90, 22, '2026-12-02', '2026-12-02 11:11:35', '2026-12-02 11:11:35'),
(384, 36, 1, 39.76, 41.90, 5, '2026-12-02', '2026-12-02 11:11:35', '2026-12-02 11:11:35'),
(385, 3, 1, 45.90, NULL, NULL, '2026-12-02', '2026-12-02 11:11:35', '2026-12-02 11:11:35'),
(386, 63, 1, 54.70, NULL, NULL, '2026-12-02', '2026-12-02 11:11:35', '2026-12-02 11:11:35'),
(387, 77, 1, 59.90, 63.90, 6, '2026-12-02', '2026-12-02 11:50:25', '2026-12-02 11:50:25'),
(388, 77, 2, 39.19, NULL, NULL, '2026-12-02', '2026-12-02 11:53:04', '2026-12-02 11:53:04'),
(389, 79, 1, 79.90, 128.90, 38, '2026-12-02', '2026-12-02 12:53:52', '2026-12-02 12:53:52'),
(390, 79, 2, 74.99, 123.00, 39, '2026-12-02', '2026-12-02 13:09:24', '2026-12-02 13:09:24'),
(391, 80, 1, 94.90, NULL, NULL, '2026-12-02', '2026-12-02 14:14:30', '2026-12-02 14:14:30'),
(392, 80, 2, 54.99, 64.99, 15, '2026-12-02', '2026-12-02 14:16:59', '2026-12-02 14:16:59'),
(393, 7, 1, 21.90, 29.90, 26, '2026-12-03', '2026-12-03 08:42:51', '2026-12-03 08:42:51'),
(394, 8, 1, 46.90, 62.90, 25, '2026-12-03', '2026-12-03 08:42:51', '2026-12-03 08:42:51'),
(395, 9, 1, 60.90, 81.50, 25, '2026-12-03', '2026-12-03 08:42:51', '2026-12-03 08:42:51'),
(396, 10, 1, 13.40, 17.90, 25, '2026-12-03', '2026-12-03 08:42:51', '2026-12-03 08:42:51'),
(397, 11, 1, 44.90, 59.90, 25, '2026-12-03', '2026-12-03 08:42:51', '2026-12-03 08:42:51'),
(398, 12, 1, 80.50, 107.30, 24, '2026-12-03', '2026-12-03 08:42:51', '2026-12-03 08:42:51'),
(399, 14, 1, 35.20, 46.90, 24, '2026-12-03', '2026-12-03 08:42:51', '2026-12-03 08:42:51'),
(400, 15, 1, 36.20, 48.20, 24, '2026-12-03', '2026-12-03 08:42:51', '2026-12-03 08:42:51'),
(401, 17, 1, 37.30, 49.30, 24, '2026-12-03', '2026-12-03 08:42:51', '2026-12-03 08:42:51'),
(402, 18, 1, 47.90, 61.90, 22, '2026-12-03', '2026-12-03 08:42:51', '2026-12-03 08:42:51'),
(403, 20, 1, 68.70, 85.90, 20, '2026-12-03', '2026-12-03 08:42:51', '2026-12-03 08:42:51'),
(404, 21, 1, 27.80, 34.30, 18, '2026-12-03', '2026-12-03 08:42:51', '2026-12-03 08:42:51'),
(405, 23, 1, 16.60, 20.30, 18, '2026-12-03', '2026-12-03 08:42:51', '2026-12-03 08:42:51'),
(406, 24, 1, 107.90, 130.90, 17, '2026-12-03', '2026-12-03 08:42:51', '2026-12-03 08:42:51'),
(407, 25, 1, 102.90, 124.80, 17, '2026-12-03', '2026-12-03 08:42:51', '2026-12-03 08:42:51'),
(408, 26, 1, 65.60, 79.40, 17, '2026-12-03', '2026-12-03 08:42:51', '2026-12-03 08:42:51'),
(409, 28, 1, 69.30, 83.70, 17, '2026-12-03', '2026-12-03 08:42:51', '2026-12-03 08:42:51'),
(410, 29, 1, 24.40, 29.40, 17, '2026-12-03', '2026-12-03 08:42:51', '2026-12-03 08:42:51'),
(411, 31, 1, 22.90, 26.80, 14, '2026-12-03', '2026-12-03 08:42:51', '2026-12-03 08:42:51'),
(412, 32, 1, 21.30, 24.90, 14, '2026-12-03', '2026-12-03 08:42:51', '2026-12-03 08:42:51'),
(413, 33, 1, 23.35, 24.60, 5, '2026-12-03', '2026-12-03 08:42:51', '2026-12-03 08:42:51'),
(414, 34, 1, 29.32, 30.90, 5, '2026-12-03', '2026-12-03 08:42:51', '2026-12-03 08:42:51'),
(415, 5, 1, 43.56, 45.90, 5, '2026-12-03', '2026-12-03 08:42:51', '2026-12-03 08:42:51'),
(416, 6, 1, 43.56, 45.90, 5, '2026-12-03', '2026-12-03 08:42:51', '2026-12-03 08:42:51'),
(417, 37, 1, 50.40, NULL, NULL, '2026-12-03', '2026-12-03 08:42:51', '2026-12-03 08:42:51'),
(418, 39, 1, 26.80, NULL, NULL, '2026-12-03', '2026-12-03 08:42:51', '2026-12-03 08:42:51'),
(419, 40, 1, 23.63, 24.90, 5, '2026-12-03', '2026-12-03 08:42:51', '2026-12-03 08:42:51'),
(420, 78, 1, 86.80, NULL, NULL, '2026-12-03', '2026-12-03 08:42:51', '2026-12-03 08:42:51'),
(421, 41, 1, 49.73, 52.40, 5, '2026-12-03', '2026-12-03 08:42:51', '2026-12-03 08:42:51'),
(422, 42, 1, 50.70, NULL, NULL, '2026-12-03', '2026-12-03 08:42:51', '2026-12-03 08:42:51'),
(423, 72, 1, 42.90, NULL, NULL, '2026-12-03', '2026-12-03 08:42:51', '2026-12-03 08:42:51'),
(424, 73, 1, 42.90, NULL, NULL, '2026-12-03', '2026-12-03 08:42:51', '2026-12-03 08:42:51'),
(425, 43, 1, 24.58, 25.90, 5, '2026-12-03', '2026-12-03 08:42:51', '2026-12-03 08:42:51'),
(426, 44, 1, 50.70, NULL, NULL, '2026-12-03', '2026-12-03 08:42:51', '2026-12-03 08:42:51'),
(427, 48, 1, 64.30, NULL, NULL, '2026-12-03', '2026-12-03 08:42:51', '2026-12-03 08:42:51'),
(428, 47, 1, 58.50, NULL, NULL, '2026-12-03', '2026-12-03 08:42:51', '2026-12-03 08:42:51'),
(429, 45, 1, 31.90, NULL, NULL, '2026-12-03', '2026-12-03 08:42:53', '2026-12-03 08:42:53'),
(430, 46, 1, 49.70, NULL, NULL, '2026-12-03', '2026-12-03 08:42:53', '2026-12-03 08:42:53'),
(431, 16, 1, 22.50, NULL, NULL, '2026-12-03', '2026-12-03 08:42:53', '2026-12-03 08:42:53'),
(432, 49, 1, 32.90, NULL, NULL, '2026-12-03', '2026-12-03 08:42:53', '2026-12-03 08:42:53'),
(433, 50, 1, 125.20, NULL, NULL, '2026-12-03', '2026-12-03 08:42:53', '2026-12-03 08:42:53'),
(434, 51, 1, 89.30, NULL, NULL, '2026-12-03', '2026-12-03 08:42:53', '2026-12-03 08:42:53'),
(435, 52, 1, 16.90, NULL, NULL, '2026-12-03', '2026-12-03 08:42:53', '2026-12-03 08:42:53'),
(436, 53, 1, 141.40, NULL, NULL, '2026-12-03', '2026-12-03 08:42:53', '2026-12-03 08:42:53'),
(437, 54, 1, 126.40, NULL, NULL, '2026-12-03', '2026-12-03 08:42:53', '2026-12-03 08:42:53'),
(438, 55, 1, 43.90, NULL, NULL, '2026-12-03', '2026-12-03 08:42:53', '2026-12-03 08:42:53'),
(439, 4, 1, 45.90, NULL, NULL, '2026-12-03', '2026-12-03 08:42:53', '2026-12-03 08:42:53'),
(440, 56, 1, 30.90, NULL, NULL, '2026-12-03', '2026-12-03 08:42:53', '2026-12-03 08:42:53'),
(441, 76, 1, 93.40, NULL, NULL, '2026-12-03', '2026-12-03 08:42:53', '2026-12-03 08:42:53'),
(442, 57, 1, 23.48, 293.55, 92, '2026-12-03', '2026-12-03 08:42:53', '2026-12-03 08:42:53'),
(443, 58, 1, 52.30, NULL, NULL, '2026-12-03', '2026-12-03 08:42:53', '2026-12-03 08:42:53'),
(444, 59, 1, 43.90, NULL, NULL, '2026-12-03', '2026-12-03 08:42:53', '2026-12-03 08:42:53'),
(445, 60, 1, 92.30, NULL, NULL, '2026-12-03', '2026-12-03 08:42:53', '2026-12-03 08:42:53'),
(446, 61, 1, 78.30, NULL, NULL, '2026-12-03', '2026-12-03 08:42:53', '2026-12-03 08:42:53'),
(447, 35, 1, 42.90, NULL, NULL, '2026-12-03', '2026-12-03 08:42:53', '2026-12-03 08:42:53'),
(448, 62, 1, 162.65, NULL, NULL, '2026-12-03', '2026-12-03 08:42:53', '2026-12-03 08:42:53'),
(449, 64, 1, 85.30, NULL, NULL, '2026-12-03', '2026-12-03 08:42:53', '2026-12-03 08:42:53'),
(450, 65, 1, 42.90, NULL, NULL, '2026-12-03', '2026-12-03 08:42:53', '2026-12-03 08:42:53'),
(451, 66, 1, 34.07, 35.90, 5, '2026-12-03', '2026-12-03 08:42:53', '2026-12-03 08:42:53'),
(452, 67, 1, 108.40, NULL, NULL, '2026-12-03', '2026-12-03 08:42:53', '2026-12-03 08:42:53'),
(453, 75, 1, 96.90, NULL, NULL, '2026-12-03', '2026-12-03 08:42:53', '2026-12-03 08:42:53'),
(454, 68, 1, 115.60, NULL, NULL, '2026-12-03', '2026-12-03 08:42:53', '2026-12-03 08:42:53'),
(455, 38, 1, 45.90, NULL, NULL, '2026-12-03', '2026-12-03 08:42:53', '2026-12-03 08:42:53'),
(456, 69, 1, 33.20, NULL, NULL, '2026-12-03', '2026-12-03 08:42:53', '2026-12-03 08:42:53'),
(457, 70, 1, 57.90, NULL, NULL, '2026-12-03', '2026-12-03 08:42:53', '2026-12-03 08:42:53'),
(458, 71, 1, 38.90, NULL, NULL, '2026-12-03', '2026-12-03 08:42:53', '2026-12-03 08:42:53'),
(459, 74, 1, 107.90, NULL, NULL, '2026-12-03', '2026-12-03 08:42:53', '2026-12-03 08:42:53'),
(460, 1, 1, 85.90, 127.90, 32, '2026-12-03', '2026-12-03 08:42:53', '2026-12-03 08:42:53'),
(461, 13, 1, 35.20, 46.90, 24, '2026-12-03', '2026-12-03 08:42:53', '2026-12-03 08:42:53'),
(462, 19, 1, 68.20, 87.90, 22, '2026-12-03', '2026-12-03 08:42:53', '2026-12-03 08:42:53'),
(463, 22, 1, 42.90, 52.50, 18, '2026-12-03', '2026-12-03 08:42:53', '2026-12-03 08:42:53'),
(464, 27, 1, 41.70, 50.40, 17, '2026-12-03', '2026-12-03 08:42:53', '2026-12-03 08:42:53'),
(465, 30, 1, 43.60, 52.50, 16, '2026-12-03', '2026-12-03 08:42:55', '2026-12-03 08:42:55'),
(466, 36, 1, 39.76, 41.90, 5, '2026-12-03', '2026-12-03 08:42:55', '2026-12-03 08:42:55'),
(467, 3, 1, 45.90, NULL, NULL, '2026-12-03', '2026-12-03 08:42:55', '2026-12-03 08:42:55'),
(468, 63, 1, 54.70, NULL, NULL, '2026-12-03', '2026-12-03 08:42:55', '2026-12-03 08:42:55'),
(469, 2, 1, 137.50, NULL, NULL, '2026-12-03', '2026-12-03 08:42:55', '2026-12-03 08:42:55'),
(470, 77, 1, 59.90, 63.90, 6, '2026-12-03', '2026-12-03 08:42:56', '2026-12-03 08:42:56'),
(471, 79, 1, 79.90, 128.90, 38, '2026-12-03', '2026-12-03 08:42:58', '2026-12-03 08:42:58'),
(472, 80, 1, 94.90, NULL, NULL, '2026-12-03', '2026-12-03 08:42:59', '2026-12-03 08:42:59'),
(473, 77, 2, 39.19, NULL, NULL, '2026-12-03', '2026-12-03 08:43:01', '2026-12-03 08:43:01'),
(474, 79, 2, 128.00, NULL, NULL, '2026-12-03', '2026-12-03 08:43:01', '2026-12-03 08:43:01'),
(475, 80, 2, 54.99, 64.99, 15, '2026-12-03', '2026-12-03 08:43:02', '2026-12-03 08:43:02'),
(476, 81, 1, 52.90, NULL, NULL, '2026-12-03', '2026-12-03 09:16:49', '2026-12-03 09:16:49'),
(477, 81, 2, 54.99, NULL, NULL, '2026-12-03', '2026-12-03 09:24:24', '2026-12-03 09:24:24'),
(478, 82, 1, 61.90, NULL, NULL, '2026-12-03', '2026-12-03 09:31:21', '2026-12-03 09:31:21'),
(479, 82, 2, 54.49, NULL, NULL, '2026-12-03', '2026-12-03 09:32:44', '2026-12-03 09:32:44'),
(480, 83, 1, 29.90, 35.90, 16, '2026-12-03', '2026-12-03 09:34:55', '2026-12-03 09:34:55'),
(481, 84, 1, 28.30, NULL, NULL, '2026-12-03', '2026-12-03 09:39:13', '2026-12-03 09:39:13'),
(482, 85, 1, 37.60, NULL, NULL, '2026-12-03', '2026-12-03 09:41:48', '2026-12-03 09:41:48'),
(483, 83, 2, 32.99, 35.99, 8, '2026-12-03', '2026-12-03 09:43:09', '2026-12-03 09:43:09'),
(484, 84, 2, 28.59, NULL, NULL, '2026-12-03', '2026-12-03 09:43:10', '2026-12-03 09:43:10'),
(485, 85, 2, 36.89, NULL, NULL, '2026-12-03', '2026-12-03 09:43:10', '2026-12-03 09:43:10'),
(486, 86, 1, 14.49, NULL, NULL, '2026-12-03', '2026-12-03 09:45:30', '2026-12-03 09:45:30'),
(487, 87, 1, 79.90, NULL, NULL, '2026-12-03', '2026-12-03 10:01:38', '2026-12-03 10:01:38'),
(488, 86, 2, 15.39, NULL, NULL, '2026-12-03', '2026-12-03 10:03:38', '2026-12-03 10:03:38'),
(489, 87, 2, 87.35, NULL, NULL, '2026-12-03', '2026-12-03 10:03:39', '2026-12-03 10:03:39'),
(490, 1, 1, 85.90, 127.90, 32, '2026-12-04', '2026-12-04 08:00:39', '2026-12-04 08:00:39'),
(491, 7, 1, 21.90, 29.90, 26, '2026-12-04', '2026-12-04 08:00:39', '2026-12-04 08:00:39'),
(492, 8, 1, 46.90, 62.90, 25, '2026-12-04', '2026-12-04 08:00:39', '2026-12-04 08:00:39'),
(493, 9, 1, 60.90, 81.50, 25, '2026-12-04', '2026-12-04 08:00:39', '2026-12-04 08:00:39'),
(494, 10, 1, 13.40, 17.90, 25, '2026-12-04', '2026-12-04 08:00:39', '2026-12-04 08:00:39'),
(495, 11, 1, 44.90, 59.90, 25, '2026-12-04', '2026-12-04 08:00:39', '2026-12-04 08:00:39'),
(496, 12, 1, 80.50, 107.30, 24, '2026-12-04', '2026-12-04 08:00:39', '2026-12-04 08:00:39'),
(497, 14, 1, 35.20, 46.90, 24, '2026-12-04', '2026-12-04 08:00:39', '2026-12-04 08:00:39'),
(498, 15, 1, 36.20, 48.20, 24, '2026-12-04', '2026-12-04 08:00:39', '2026-12-04 08:00:39'),
(499, 17, 1, 37.30, 49.30, 24, '2026-12-04', '2026-12-04 08:00:39', '2026-12-04 08:00:39'),
(500, 18, 1, 47.90, 61.90, 22, '2026-12-04', '2026-12-04 08:00:39', '2026-12-04 08:00:39'),
(501, 20, 1, 68.70, 85.90, 20, '2026-12-04', '2026-12-04 08:00:39', '2026-12-04 08:00:39'),
(502, 21, 1, 27.80, 34.30, 18, '2026-12-04', '2026-12-04 08:00:39', '2026-12-04 08:00:39'),
(503, 23, 1, 16.60, 20.30, 18, '2026-12-04', '2026-12-04 08:00:39', '2026-12-04 08:00:39'),
(504, 24, 1, 107.90, 130.90, 17, '2026-12-04', '2026-12-04 08:00:39', '2026-12-04 08:00:39'),
(505, 25, 1, 102.90, 124.80, 17, '2026-12-04', '2026-12-04 08:00:39', '2026-12-04 08:00:39'),
(506, 26, 1, 65.60, 79.40, 17, '2026-12-04', '2026-12-04 08:00:39', '2026-12-04 08:00:39'),
(507, 27, 1, 41.70, 50.40, 17, '2026-12-04', '2026-12-04 08:00:39', '2026-12-04 08:00:39'),
(508, 28, 1, 69.30, 83.70, 17, '2026-12-04', '2026-12-04 08:00:39', '2026-12-04 08:00:39'),
(509, 29, 1, 24.40, 29.40, 17, '2026-12-04', '2026-12-04 08:00:39', '2026-12-04 08:00:39'),
(510, 31, 1, 22.90, 26.80, 14, '2026-12-04', '2026-12-04 08:00:39', '2026-12-04 08:00:39'),
(511, 32, 1, 21.30, 24.90, 14, '2026-12-04', '2026-12-04 08:00:39', '2026-12-04 08:00:39'),
(512, 33, 1, 23.35, 24.60, 5, '2026-12-04', '2026-12-04 08:00:39', '2026-12-04 08:00:39'),
(513, 34, 1, 29.32, 30.90, 5, '2026-12-04', '2026-12-04 08:00:39', '2026-12-04 08:00:39'),
(514, 5, 1, 43.56, 45.90, 5, '2026-12-04', '2026-12-04 08:00:39', '2026-12-04 08:00:39'),
(515, 6, 1, 43.56, 45.90, 5, '2026-12-04', '2026-12-04 08:00:39', '2026-12-04 08:00:39'),
(516, 36, 1, 39.76, 41.90, 5, '2026-12-04', '2026-12-04 08:00:39', '2026-12-04 08:00:39'),
(517, 37, 1, 50.40, NULL, NULL, '2026-12-04', '2026-12-04 08:00:39', '2026-12-04 08:00:39'),
(518, 39, 1, 26.80, NULL, NULL, '2026-12-04', '2026-12-04 08:00:39', '2026-12-04 08:00:39'),
(519, 40, 1, 23.63, 24.90, 5, '2026-12-04', '2026-12-04 08:00:39', '2026-12-04 08:00:39'),
(520, 78, 1, 86.80, NULL, NULL, '2026-12-04', '2026-12-04 08:00:39', '2026-12-04 08:00:39'),
(521, 41, 1, 49.73, 52.40, 5, '2026-12-04', '2026-12-04 08:00:39', '2026-12-04 08:00:39'),
(522, 42, 1, 50.70, NULL, NULL, '2026-12-04', '2026-12-04 08:00:39', '2026-12-04 08:00:39'),
(523, 72, 1, 42.90, NULL, NULL, '2026-12-04', '2026-12-04 08:00:39', '2026-12-04 08:00:39'),
(524, 73, 1, 42.90, NULL, NULL, '2026-12-04', '2026-12-04 08:00:39', '2026-12-04 08:00:39'),
(525, 43, 1, 24.58, 25.90, 5, '2026-12-04', '2026-12-04 08:00:39', '2026-12-04 08:00:39'),
(526, 44, 1, 50.70, NULL, NULL, '2026-12-04', '2026-12-04 08:00:40', '2026-12-04 08:00:40'),
(527, 48, 1, 64.30, NULL, NULL, '2026-12-04', '2026-12-04 08:00:40', '2026-12-04 08:00:40'),
(528, 47, 1, 58.50, NULL, NULL, '2026-12-04', '2026-12-04 08:00:40', '2026-12-04 08:00:40'),
(529, 45, 1, 31.90, NULL, NULL, '2026-12-04', '2026-12-04 08:00:40', '2026-12-04 08:00:40'),
(530, 46, 1, 49.70, NULL, NULL, '2026-12-04', '2026-12-04 08:00:40', '2026-12-04 08:00:40'),
(531, 16, 1, 22.50, NULL, NULL, '2026-12-04', '2026-12-04 08:00:40', '2026-12-04 08:00:40'),
(532, 49, 1, 32.90, NULL, NULL, '2026-12-04', '2026-12-04 08:00:40', '2026-12-04 08:00:40'),
(533, 50, 1, 125.20, NULL, NULL, '2026-12-04', '2026-12-04 08:00:40', '2026-12-04 08:00:40'),
(534, 51, 1, 89.30, NULL, NULL, '2026-12-04', '2026-12-04 08:00:40', '2026-12-04 08:00:40'),
(535, 52, 1, 16.90, NULL, NULL, '2026-12-04', '2026-12-04 08:00:40', '2026-12-04 08:00:40'),
(536, 53, 1, 141.40, NULL, NULL, '2026-12-04', '2026-12-04 08:00:40', '2026-12-04 08:00:40'),
(537, 54, 1, 126.40, NULL, NULL, '2026-12-04', '2026-12-04 08:00:40', '2026-12-04 08:00:40'),
(538, 55, 1, 43.90, NULL, NULL, '2026-12-04', '2026-12-04 08:00:40', '2026-12-04 08:00:40'),
(539, 4, 1, 45.90, NULL, NULL, '2026-12-04', '2026-12-04 08:00:40', '2026-12-04 08:00:40'),
(540, 56, 1, 30.90, NULL, NULL, '2026-12-04', '2026-12-04 08:00:40', '2026-12-04 08:00:40'),
(541, 76, 1, 93.40, NULL, NULL, '2026-12-04', '2026-12-04 08:00:40', '2026-12-04 08:00:40'),
(542, 57, 1, 23.48, 293.55, 92, '2026-12-04', '2026-12-04 08:00:40', '2026-12-04 08:00:40'),
(543, 58, 1, 52.30, NULL, NULL, '2026-12-04', '2026-12-04 08:00:40', '2026-12-04 08:00:40'),
(544, 59, 1, 43.90, NULL, NULL, '2026-12-04', '2026-12-04 08:00:40', '2026-12-04 08:00:40'),
(545, 60, 1, 92.30, NULL, NULL, '2026-12-04', '2026-12-04 08:00:40', '2026-12-04 08:00:40'),
(546, 61, 1, 78.30, NULL, NULL, '2026-12-04', '2026-12-04 08:00:40', '2026-12-04 08:00:40'),
(547, 35, 1, 42.90, NULL, NULL, '2026-12-04', '2026-12-04 08:00:40', '2026-12-04 08:00:40'),
(548, 62, 1, 162.65, NULL, NULL, '2026-12-04', '2026-12-04 08:00:40', '2026-12-04 08:00:40'),
(549, 63, 1, 54.70, NULL, NULL, '2026-12-04', '2026-12-04 08:00:40', '2026-12-04 08:00:40'),
(550, 64, 1, 85.30, NULL, NULL, '2026-12-04', '2026-12-04 08:00:40', '2026-12-04 08:00:40'),
(551, 66, 1, 34.07, 35.90, 5, '2026-12-04', '2026-12-04 08:00:40', '2026-12-04 08:00:40'),
(552, 67, 1, 108.40, NULL, NULL, '2026-12-04', '2026-12-04 08:00:40', '2026-12-04 08:00:40'),
(553, 75, 1, 96.90, NULL, NULL, '2026-12-04', '2026-12-04 08:00:40', '2026-12-04 08:00:40'),
(554, 68, 1, 115.60, NULL, NULL, '2026-12-04', '2026-12-04 08:00:40', '2026-12-04 08:00:40'),
(555, 38, 1, 45.90, NULL, NULL, '2026-12-04', '2026-12-04 08:00:40', '2026-12-04 08:00:40'),
(556, 69, 1, 33.20, NULL, NULL, '2026-12-04', '2026-12-04 08:00:40', '2026-12-04 08:00:40'),
(557, 70, 1, 57.90, NULL, NULL, '2026-12-04', '2026-12-04 08:00:40', '2026-12-04 08:00:40');
INSERT INTO `prices` (`id`, `product_id`, `provider_id`, `price`, `old_price`, `discount_percent`, `recorded_on`, `created_at`, `updated_at`) VALUES
(558, 2, 1, 137.50, NULL, NULL, '2026-12-04', '2026-12-04 08:00:40', '2026-12-04 08:00:40'),
(559, 71, 1, 38.90, NULL, NULL, '2026-12-04', '2026-12-04 08:00:40', '2026-12-04 08:00:40'),
(560, 74, 1, 107.90, NULL, NULL, '2026-12-04', '2026-12-04 08:00:40', '2026-12-04 08:00:40'),
(561, 13, 1, 35.20, 46.90, 24, '2026-12-04', '2026-12-04 08:00:40', '2026-12-04 08:00:40'),
(562, 19, 1, 68.20, 87.90, 22, '2026-12-04', '2026-12-04 08:00:42', '2026-12-04 08:00:42'),
(563, 22, 1, 42.90, 52.50, 18, '2026-12-04', '2026-12-04 08:00:42', '2026-12-04 08:00:42'),
(564, 30, 1, 43.60, 52.50, 16, '2026-12-04', '2026-12-04 08:00:42', '2026-12-04 08:00:42'),
(565, 3, 1, 45.90, NULL, NULL, '2026-12-04', '2026-12-04 08:00:42', '2026-12-04 08:00:42'),
(566, 65, 1, 42.90, NULL, NULL, '2026-12-04', '2026-12-04 08:00:42', '2026-12-04 08:00:42'),
(567, 77, 1, 59.90, 63.90, 6, '2026-12-04', '2026-12-04 08:00:44', '2026-12-04 08:00:44'),
(568, 79, 1, 79.90, 128.90, 38, '2026-12-04', '2026-12-04 08:00:45', '2026-12-04 08:00:45'),
(569, 80, 1, 97.90, NULL, NULL, '2026-12-04', '2026-12-04 08:00:47', '2026-12-04 08:00:47'),
(570, 81, 1, 52.90, NULL, NULL, '2026-12-04', '2026-12-04 08:00:48', '2026-12-04 08:00:48'),
(571, 82, 1, 61.90, NULL, NULL, '2026-12-04', '2026-12-04 08:00:49', '2026-12-04 08:00:49'),
(572, 83, 1, 29.90, 35.90, 16, '2026-12-04', '2026-12-04 08:00:51', '2026-12-04 08:00:51'),
(573, 84, 1, 28.30, NULL, NULL, '2026-12-04', '2026-12-04 08:00:52', '2026-12-04 08:00:52'),
(574, 85, 1, 37.60, NULL, NULL, '2026-12-04', '2026-12-04 08:00:54', '2026-12-04 08:00:54'),
(575, 86, 1, 14.49, NULL, NULL, '2026-12-04', '2026-12-04 08:00:55', '2026-12-04 08:00:55'),
(576, 87, 1, 69.90, 79.90, 12, '2026-12-04', '2026-12-04 08:00:57', '2026-12-04 08:00:57'),
(577, 77, 2, 39.19, NULL, NULL, '2026-12-04', '2026-12-04 08:00:58', '2026-12-04 08:00:58'),
(578, 79, 2, 128.00, NULL, NULL, '2026-12-04', '2026-12-04 08:00:58', '2026-12-04 08:00:58'),
(579, 80, 2, 54.99, 64.99, 15, '2026-12-04', '2026-12-04 08:00:59', '2026-12-04 08:00:59'),
(580, 81, 2, 54.99, NULL, NULL, '2026-12-04', '2026-12-04 08:01:00', '2026-12-04 08:01:00'),
(581, 82, 2, 54.99, NULL, NULL, '2026-12-04', '2026-12-04 08:01:00', '2026-12-04 08:01:00'),
(582, 83, 2, 32.99, 35.99, 8, '2026-12-04', '2026-12-04 08:01:01', '2026-12-04 08:01:01'),
(583, 84, 2, 28.59, NULL, NULL, '2026-12-04', '2026-12-04 08:01:01', '2026-12-04 08:01:01'),
(584, 85, 2, 36.89, NULL, NULL, '2026-12-04', '2026-12-04 08:01:02', '2026-12-04 08:01:02'),
(585, 86, 2, 15.39, NULL, NULL, '2026-12-04', '2026-12-04 08:01:02', '2026-12-04 08:01:02'),
(586, 87, 2, 87.35, NULL, NULL, '2026-12-04', '2026-12-04 08:01:03', '2026-12-04 08:01:03'),
(587, 7, 1, 21.90, 29.90, 26, '2026-12-05', '2026-12-05 11:32:22', '2026-12-05 11:32:22'),
(588, 8, 1, 46.90, 62.90, 25, '2026-12-05', '2026-12-05 11:32:22', '2026-12-05 11:32:22'),
(589, 9, 1, 60.90, 81.50, 25, '2026-12-05', '2026-12-05 11:32:22', '2026-12-05 11:32:22'),
(590, 10, 1, 13.40, 17.90, 25, '2026-12-05', '2026-12-05 11:32:22', '2026-12-05 11:32:22'),
(591, 11, 1, 44.90, 59.90, 25, '2026-12-05', '2026-12-05 11:32:22', '2026-12-05 11:32:22'),
(592, 12, 1, 80.50, 107.30, 24, '2026-12-05', '2026-12-05 11:32:22', '2026-12-05 11:32:22'),
(593, 14, 1, 35.20, 46.90, 24, '2026-12-05', '2026-12-05 11:32:22', '2026-12-05 11:32:22'),
(594, 15, 1, 36.20, 48.20, 24, '2026-12-05', '2026-12-05 11:32:22', '2026-12-05 11:32:22'),
(595, 17, 1, 37.30, 49.30, 24, '2026-12-05', '2026-12-05 11:32:22', '2026-12-05 11:32:22'),
(596, 18, 1, 47.90, 61.90, 22, '2026-12-05', '2026-12-05 11:32:22', '2026-12-05 11:32:22'),
(597, 20, 1, 68.70, 85.90, 20, '2026-12-05', '2026-12-05 11:32:22', '2026-12-05 11:32:22'),
(598, 21, 1, 27.80, 34.30, 18, '2026-12-05', '2026-12-05 11:32:22', '2026-12-05 11:32:22'),
(599, 23, 1, 16.60, 20.30, 18, '2026-12-05', '2026-12-05 11:32:22', '2026-12-05 11:32:22'),
(600, 24, 1, 107.90, 130.90, 17, '2026-12-05', '2026-12-05 11:32:22', '2026-12-05 11:32:22'),
(601, 25, 1, 102.90, 124.80, 17, '2026-12-05', '2026-12-05 11:32:22', '2026-12-05 11:32:22'),
(602, 26, 1, 65.60, 79.40, 17, '2026-12-05', '2026-12-05 11:32:22', '2026-12-05 11:32:22'),
(603, 27, 1, 41.70, 50.40, 17, '2026-12-05', '2026-12-05 11:32:22', '2026-12-05 11:32:22'),
(604, 28, 1, 69.30, 83.70, 17, '2026-12-05', '2026-12-05 11:32:22', '2026-12-05 11:32:22'),
(605, 29, 1, 24.40, 29.40, 17, '2026-12-05', '2026-12-05 11:32:22', '2026-12-05 11:32:22'),
(606, 31, 1, 22.90, 26.80, 14, '2026-12-05', '2026-12-05 11:32:22', '2026-12-05 11:32:22'),
(607, 32, 1, 21.30, 24.90, 14, '2026-12-05', '2026-12-05 11:32:22', '2026-12-05 11:32:22'),
(608, 33, 1, 23.35, 24.60, 5, '2026-12-05', '2026-12-05 11:32:22', '2026-12-05 11:32:22'),
(609, 34, 1, 29.32, 30.90, 5, '2026-12-05', '2026-12-05 11:32:22', '2026-12-05 11:32:22'),
(610, 5, 1, 43.56, 45.90, 5, '2026-12-05', '2026-12-05 11:32:22', '2026-12-05 11:32:22'),
(611, 6, 1, 43.56, 45.90, 5, '2026-12-05', '2026-12-05 11:32:22', '2026-12-05 11:32:22'),
(612, 36, 1, 39.76, 41.90, 5, '2026-12-05', '2026-12-05 11:32:22', '2026-12-05 11:32:22'),
(613, 37, 1, 50.40, NULL, NULL, '2026-12-05', '2026-12-05 11:32:22', '2026-12-05 11:32:22'),
(614, 39, 1, 26.80, NULL, NULL, '2026-12-05', '2026-12-05 11:32:22', '2026-12-05 11:32:22'),
(615, 40, 1, 23.63, 24.90, 5, '2026-12-05', '2026-12-05 11:32:22', '2026-12-05 11:32:22'),
(616, 78, 1, 86.80, NULL, NULL, '2026-12-05', '2026-12-05 11:32:22', '2026-12-05 11:32:22'),
(617, 41, 1, 49.73, 52.40, 5, '2026-12-05', '2026-12-05 11:32:22', '2026-12-05 11:32:22'),
(618, 42, 1, 50.70, NULL, NULL, '2026-12-05', '2026-12-05 11:32:22', '2026-12-05 11:32:22'),
(619, 72, 1, 42.90, NULL, NULL, '2026-12-05', '2026-12-05 11:32:22', '2026-12-05 11:32:22'),
(620, 73, 1, 42.90, NULL, NULL, '2026-12-05', '2026-12-05 11:32:22', '2026-12-05 11:32:22'),
(621, 43, 1, 24.58, 25.90, 5, '2026-12-05', '2026-12-05 11:32:22', '2026-12-05 11:32:22'),
(622, 44, 1, 50.70, NULL, NULL, '2026-12-05', '2026-12-05 11:32:22', '2026-12-05 11:32:22'),
(623, 48, 1, 64.30, NULL, NULL, '2026-12-05', '2026-12-05 11:32:23', '2026-12-05 11:32:23'),
(624, 47, 1, 58.50, NULL, NULL, '2026-12-05', '2026-12-05 11:32:23', '2026-12-05 11:32:23'),
(625, 45, 1, 31.90, NULL, NULL, '2026-12-05', '2026-12-05 11:32:23', '2026-12-05 11:32:23'),
(626, 46, 1, 49.70, NULL, NULL, '2026-12-05', '2026-12-05 11:32:23', '2026-12-05 11:32:23'),
(627, 16, 1, 22.50, NULL, NULL, '2026-12-05', '2026-12-05 11:32:23', '2026-12-05 11:32:23'),
(628, 49, 1, 32.90, NULL, NULL, '2026-12-05', '2026-12-05 11:32:23', '2026-12-05 11:32:23'),
(629, 50, 1, 125.20, NULL, NULL, '2026-12-05', '2026-12-05 11:32:23', '2026-12-05 11:32:23'),
(630, 51, 1, 89.30, NULL, NULL, '2026-12-05', '2026-12-05 11:32:23', '2026-12-05 11:32:23'),
(631, 52, 1, 16.90, NULL, NULL, '2026-12-05', '2026-12-05 11:32:23', '2026-12-05 11:32:23'),
(632, 53, 1, 141.40, NULL, NULL, '2026-12-05', '2026-12-05 11:32:24', '2026-12-05 11:32:24'),
(633, 54, 1, 126.40, NULL, NULL, '2026-12-05', '2026-12-05 11:32:24', '2026-12-05 11:32:24'),
(634, 55, 1, 43.90, NULL, NULL, '2026-12-05', '2026-12-05 11:32:24', '2026-12-05 11:32:24'),
(635, 4, 1, 45.90, NULL, NULL, '2026-12-05', '2026-12-05 11:32:24', '2026-12-05 11:32:24'),
(636, 56, 1, 30.90, NULL, NULL, '2026-12-05', '2026-12-05 11:32:24', '2026-12-05 11:32:24'),
(637, 76, 1, 93.40, NULL, NULL, '2026-12-05', '2026-12-05 11:32:24', '2026-12-05 11:32:24'),
(638, 57, 1, 23.48, 293.55, 92, '2026-12-05', '2026-12-05 11:32:24', '2026-12-05 11:32:24'),
(639, 58, 1, 52.30, NULL, NULL, '2026-12-05', '2026-12-05 11:32:24', '2026-12-05 11:32:24'),
(640, 59, 1, 43.90, NULL, NULL, '2026-12-05', '2026-12-05 11:32:24', '2026-12-05 11:32:24'),
(641, 60, 1, 92.30, NULL, NULL, '2026-12-05', '2026-12-05 11:32:24', '2026-12-05 11:32:24'),
(642, 61, 1, 78.30, NULL, NULL, '2026-12-05', '2026-12-05 11:32:24', '2026-12-05 11:32:24'),
(643, 35, 1, 42.90, NULL, NULL, '2026-12-05', '2026-12-05 11:32:24', '2026-12-05 11:32:24'),
(644, 62, 1, 162.65, NULL, NULL, '2026-12-05', '2026-12-05 11:32:24', '2026-12-05 11:32:24'),
(645, 63, 1, 54.70, NULL, NULL, '2026-12-05', '2026-12-05 11:32:24', '2026-12-05 11:32:24'),
(646, 64, 1, 85.30, NULL, NULL, '2026-12-05', '2026-12-05 11:32:24', '2026-12-05 11:32:24'),
(647, 66, 1, 34.07, 35.90, 5, '2026-12-05', '2026-12-05 11:32:24', '2026-12-05 11:32:24'),
(648, 67, 1, 108.40, NULL, NULL, '2026-12-05', '2026-12-05 11:32:24', '2026-12-05 11:32:24'),
(649, 75, 1, 96.90, NULL, NULL, '2026-12-05', '2026-12-05 11:32:24', '2026-12-05 11:32:24'),
(650, 68, 1, 115.60, NULL, NULL, '2026-12-05', '2026-12-05 11:32:24', '2026-12-05 11:32:24'),
(651, 38, 1, 45.90, NULL, NULL, '2026-12-05', '2026-12-05 11:32:24', '2026-12-05 11:32:24'),
(652, 69, 1, 33.20, NULL, NULL, '2026-12-05', '2026-12-05 11:32:24', '2026-12-05 11:32:24'),
(653, 1, 1, 137.50, NULL, NULL, '2026-12-05', '2026-12-05 11:32:24', '2026-12-05 11:32:24'),
(654, 2, 1, 137.50, NULL, NULL, '2026-12-05', '2026-12-05 11:32:24', '2026-12-05 11:32:24'),
(655, 71, 1, 38.90, NULL, NULL, '2026-12-05', '2026-12-05 11:32:24', '2026-12-05 11:32:24'),
(656, 74, 1, 107.90, NULL, NULL, '2026-12-05', '2026-12-05 11:32:24', '2026-12-05 11:32:24'),
(657, 13, 1, 35.20, 46.90, 24, '2026-12-05', '2026-12-05 11:32:24', '2026-12-05 11:32:24'),
(658, 22, 1, 42.90, 52.50, 18, '2026-12-05', '2026-12-05 11:32:24', '2026-12-05 11:32:24'),
(659, 30, 1, 43.60, 52.50, 16, '2026-12-05', '2026-12-05 11:32:25', '2026-12-05 11:32:25'),
(660, 3, 1, 45.90, NULL, NULL, '2026-12-05', '2026-12-05 11:32:25', '2026-12-05 11:32:25'),
(661, 65, 1, 42.90, NULL, NULL, '2026-12-05', '2026-12-05 11:32:25', '2026-12-05 11:32:25'),
(662, 70, 1, 57.90, NULL, NULL, '2026-12-05', '2026-12-05 11:32:25', '2026-12-05 11:32:25'),
(663, 77, 1, 57.90, NULL, NULL, '2026-12-05', '2026-12-05 11:32:27', '2026-12-05 11:32:27'),
(664, 79, 1, 79.90, 128.90, 38, '2026-12-05', '2026-12-05 11:32:28', '2026-12-05 11:32:28'),
(665, 80, 1, 97.90, NULL, NULL, '2026-12-05', '2026-12-05 11:32:30', '2026-12-05 11:32:30'),
(666, 81, 1, 52.90, NULL, NULL, '2026-12-05', '2026-12-05 11:32:31', '2026-12-05 11:32:31'),
(667, 82, 1, 61.90, NULL, NULL, '2026-12-05', '2026-12-05 11:32:33', '2026-12-05 11:32:33'),
(668, 83, 1, 29.90, 35.90, 16, '2026-12-05', '2026-12-05 11:32:34', '2026-12-05 11:32:34'),
(669, 84, 1, 28.30, NULL, NULL, '2026-12-05', '2026-12-05 11:32:35', '2026-12-05 11:32:35'),
(670, 85, 1, 37.60, NULL, NULL, '2026-12-05', '2026-12-05 11:32:37', '2026-12-05 11:32:37'),
(671, 86, 1, 14.49, NULL, NULL, '2026-12-05', '2026-12-05 11:32:38', '2026-12-05 11:32:38'),
(672, 87, 1, 69.90, 79.90, 12, '2026-12-05', '2026-12-05 11:32:40', '2026-12-05 11:32:40'),
(673, 77, 2, 39.19, NULL, NULL, '2026-12-05', '2026-12-05 11:32:41', '2026-12-05 11:32:41'),
(674, 79, 2, 128.00, NULL, NULL, '2026-12-05', '2026-12-05 11:32:41', '2026-12-05 11:32:41'),
(675, 80, 2, 54.99, 64.99, 15, '2026-12-05', '2026-12-05 11:32:42', '2026-12-05 11:32:42'),
(676, 81, 2, 54.99, NULL, NULL, '2026-12-05', '2026-12-05 11:32:42', '2026-12-05 11:32:42'),
(677, 82, 2, 54.99, NULL, NULL, '2026-12-05', '2026-12-05 11:32:43', '2026-12-05 11:32:43'),
(678, 83, 2, 32.99, 35.99, 8, '2026-12-05', '2026-12-05 11:32:44', '2026-12-05 11:32:44'),
(679, 84, 2, 28.59, NULL, NULL, '2026-12-05', '2026-12-05 11:32:44', '2026-12-05 11:32:44'),
(680, 85, 2, 40.49, NULL, NULL, '2026-12-05', '2026-12-05 11:32:45', '2026-12-05 11:32:45'),
(681, 86, 2, 15.39, NULL, NULL, '2026-12-05', '2026-12-05 11:32:45', '2026-12-05 11:32:45'),
(682, 87, 2, 87.35, NULL, NULL, '2026-12-05', '2026-12-05 11:32:46', '2026-12-05 11:32:46'),
(683, 7, 1, 21.90, 29.90, 26, '2026-12-06', '2026-12-06 08:00:06', '2026-12-06 08:00:06'),
(684, 8, 1, 46.90, 62.90, 25, '2026-12-06', '2026-12-06 08:00:06', '2026-12-06 08:00:06'),
(685, 9, 1, 60.90, 81.50, 25, '2026-12-06', '2026-12-06 08:00:06', '2026-12-06 08:00:06'),
(686, 10, 1, 13.40, 17.90, 25, '2026-12-06', '2026-12-06 08:00:06', '2026-12-06 08:00:06'),
(687, 11, 1, 44.90, 59.90, 25, '2026-12-06', '2026-12-06 08:00:06', '2026-12-06 08:00:06'),
(688, 12, 1, 80.50, 107.30, 24, '2026-12-06', '2026-12-06 08:00:06', '2026-12-06 08:00:06'),
(689, 14, 1, 35.20, 46.90, 24, '2026-12-06', '2026-12-06 08:00:06', '2026-12-06 08:00:06'),
(690, 15, 1, 36.20, 48.20, 24, '2026-12-06', '2026-12-06 08:00:06', '2026-12-06 08:00:06'),
(691, 17, 1, 37.30, 49.30, 24, '2026-12-06', '2026-12-06 08:00:06', '2026-12-06 08:00:06'),
(692, 18, 1, 47.90, 61.90, 22, '2026-12-06', '2026-12-06 08:00:06', '2026-12-06 08:00:06'),
(693, 19, 1, 68.20, 87.90, 22, '2026-12-06', '2026-12-06 08:00:06', '2026-12-06 08:00:06'),
(694, 20, 1, 68.70, 85.90, 20, '2026-12-06', '2026-12-06 08:00:06', '2026-12-06 08:00:06'),
(695, 21, 1, 27.80, 34.30, 18, '2026-12-06', '2026-12-06 08:00:06', '2026-12-06 08:00:06'),
(696, 22, 1, 42.90, 52.50, 18, '2026-12-06', '2026-12-06 08:00:06', '2026-12-06 08:00:06'),
(697, 23, 1, 16.60, 20.30, 18, '2026-12-06', '2026-12-06 08:00:06', '2026-12-06 08:00:06'),
(698, 24, 1, 107.90, 130.90, 17, '2026-12-06', '2026-12-06 08:00:06', '2026-12-06 08:00:06'),
(699, 25, 1, 102.90, 124.80, 17, '2026-12-06', '2026-12-06 08:00:06', '2026-12-06 08:00:06'),
(700, 26, 1, 65.60, 79.40, 17, '2026-12-06', '2026-12-06 08:00:06', '2026-12-06 08:00:06'),
(701, 27, 1, 41.70, 50.40, 17, '2026-12-06', '2026-12-06 08:00:06', '2026-12-06 08:00:06'),
(702, 28, 1, 69.30, 83.70, 17, '2026-12-06', '2026-12-06 08:00:06', '2026-12-06 08:00:06'),
(703, 29, 1, 24.40, 29.40, 17, '2026-12-06', '2026-12-06 08:00:06', '2026-12-06 08:00:06'),
(704, 30, 1, 43.60, 52.50, 16, '2026-12-06', '2026-12-06 08:00:06', '2026-12-06 08:00:06'),
(705, 31, 1, 22.90, 26.80, 14, '2026-12-06', '2026-12-06 08:00:06', '2026-12-06 08:00:06'),
(706, 32, 1, 21.30, 24.90, 14, '2026-12-06', '2026-12-06 08:00:06', '2026-12-06 08:00:06'),
(707, 33, 1, 23.35, 24.60, 5, '2026-12-06', '2026-12-06 08:00:06', '2026-12-06 08:00:06'),
(708, 34, 1, 29.32, 30.90, 5, '2026-12-06', '2026-12-06 08:00:06', '2026-12-06 08:00:06'),
(709, 5, 1, 43.56, 45.90, 5, '2026-12-06', '2026-12-06 08:00:06', '2026-12-06 08:00:06'),
(710, 6, 1, 43.56, 45.90, 5, '2026-12-06', '2026-12-06 08:00:06', '2026-12-06 08:00:06'),
(711, 36, 1, 39.76, 41.90, 5, '2026-12-06', '2026-12-06 08:00:06', '2026-12-06 08:00:06'),
(712, 37, 1, 50.40, NULL, NULL, '2026-12-06', '2026-12-06 08:00:06', '2026-12-06 08:00:06'),
(713, 39, 1, 26.80, NULL, NULL, '2026-12-06', '2026-12-06 08:00:06', '2026-12-06 08:00:06'),
(714, 40, 1, 23.63, 24.90, 5, '2026-12-06', '2026-12-06 08:00:06', '2026-12-06 08:00:06'),
(715, 78, 1, 86.80, NULL, NULL, '2026-12-06', '2026-12-06 08:00:06', '2026-12-06 08:00:06'),
(716, 41, 1, 49.73, 52.40, 5, '2026-12-06', '2026-12-06 08:00:06', '2026-12-06 08:00:06'),
(717, 42, 1, 50.70, NULL, NULL, '2026-12-06', '2026-12-06 08:00:06', '2026-12-06 08:00:06'),
(718, 72, 1, 42.90, NULL, NULL, '2026-12-06', '2026-12-06 08:00:06', '2026-12-06 08:00:06'),
(719, 73, 1, 42.90, NULL, NULL, '2026-12-06', '2026-12-06 08:00:08', '2026-12-06 08:00:08'),
(720, 43, 1, 24.58, 25.90, 5, '2026-12-06', '2026-12-06 08:00:08', '2026-12-06 08:00:08'),
(721, 44, 1, 50.70, NULL, NULL, '2026-12-06', '2026-12-06 08:00:08', '2026-12-06 08:00:08'),
(722, 48, 1, 64.30, NULL, NULL, '2026-12-06', '2026-12-06 08:00:08', '2026-12-06 08:00:08'),
(723, 47, 1, 58.50, NULL, NULL, '2026-12-06', '2026-12-06 08:00:08', '2026-12-06 08:00:08'),
(724, 45, 1, 31.90, NULL, NULL, '2026-12-06', '2026-12-06 08:00:08', '2026-12-06 08:00:08'),
(725, 46, 1, 49.70, NULL, NULL, '2026-12-06', '2026-12-06 08:00:08', '2026-12-06 08:00:08'),
(726, 16, 1, 22.50, NULL, NULL, '2026-12-06', '2026-12-06 08:00:08', '2026-12-06 08:00:08'),
(727, 49, 1, 32.90, NULL, NULL, '2026-12-06', '2026-12-06 08:00:08', '2026-12-06 08:00:08'),
(728, 50, 1, 125.20, NULL, NULL, '2026-12-06', '2026-12-06 08:00:08', '2026-12-06 08:00:08'),
(729, 51, 1, 89.30, NULL, NULL, '2026-12-06', '2026-12-06 08:00:08', '2026-12-06 08:00:08'),
(730, 52, 1, 16.90, NULL, NULL, '2026-12-06', '2026-12-06 08:00:08', '2026-12-06 08:00:08'),
(731, 53, 1, 141.40, NULL, NULL, '2026-12-06', '2026-12-06 08:00:08', '2026-12-06 08:00:08'),
(732, 54, 1, 126.40, NULL, NULL, '2026-12-06', '2026-12-06 08:00:08', '2026-12-06 08:00:08'),
(733, 55, 1, 43.90, NULL, NULL, '2026-12-06', '2026-12-06 08:00:08', '2026-12-06 08:00:08'),
(734, 3, 1, 45.90, NULL, NULL, '2026-12-06', '2026-12-06 08:00:08', '2026-12-06 08:00:08'),
(735, 4, 1, 45.90, NULL, NULL, '2026-12-06', '2026-12-06 08:00:08', '2026-12-06 08:00:08'),
(736, 56, 1, 30.90, NULL, NULL, '2026-12-06', '2026-12-06 08:00:08', '2026-12-06 08:00:08'),
(737, 76, 1, 93.40, NULL, NULL, '2026-12-06', '2026-12-06 08:00:08', '2026-12-06 08:00:08'),
(738, 57, 1, 23.48, 293.55, 92, '2026-12-06', '2026-12-06 08:00:08', '2026-12-06 08:00:08'),
(739, 58, 1, 52.30, NULL, NULL, '2026-12-06', '2026-12-06 08:00:08', '2026-12-06 08:00:08'),
(740, 59, 1, 43.90, NULL, NULL, '2026-12-06', '2026-12-06 08:00:08', '2026-12-06 08:00:08'),
(741, 60, 1, 92.30, NULL, NULL, '2026-12-06', '2026-12-06 08:00:08', '2026-12-06 08:00:08'),
(742, 61, 1, 78.30, NULL, NULL, '2026-12-06', '2026-12-06 08:00:08', '2026-12-06 08:00:08'),
(743, 35, 1, 42.90, NULL, NULL, '2026-12-06', '2026-12-06 08:00:08', '2026-12-06 08:00:08'),
(744, 62, 1, 162.65, NULL, NULL, '2026-12-06', '2026-12-06 08:00:08', '2026-12-06 08:00:08'),
(745, 63, 1, 54.70, NULL, NULL, '2026-12-06', '2026-12-06 08:00:08', '2026-12-06 08:00:08'),
(746, 64, 1, 85.30, NULL, NULL, '2026-12-06', '2026-12-06 08:00:08', '2026-12-06 08:00:08'),
(747, 66, 1, 34.07, 35.90, 5, '2026-12-06', '2026-12-06 08:00:08', '2026-12-06 08:00:08'),
(748, 67, 1, 108.40, NULL, NULL, '2026-12-06', '2026-12-06 08:00:08', '2026-12-06 08:00:08'),
(749, 68, 1, 115.60, NULL, NULL, '2026-12-06', '2026-12-06 08:00:08', '2026-12-06 08:00:08'),
(750, 38, 1, 45.90, NULL, NULL, '2026-12-06', '2026-12-06 08:00:08', '2026-12-06 08:00:08'),
(751, 69, 1, 33.20, NULL, NULL, '2026-12-06', '2026-12-06 08:00:08', '2026-12-06 08:00:08'),
(752, 1, 1, 137.50, NULL, NULL, '2026-12-06', '2026-12-06 08:00:08', '2026-12-06 08:00:08'),
(753, 2, 1, 137.50, NULL, NULL, '2026-12-06', '2026-12-06 08:00:08', '2026-12-06 08:00:08'),
(754, 71, 1, 38.90, NULL, NULL, '2026-12-06', '2026-12-06 08:00:08', '2026-12-06 08:00:08'),
(755, 74, 1, 107.90, NULL, NULL, '2026-12-06', '2026-12-06 08:00:09', '2026-12-06 08:00:09'),
(756, 13, 1, 35.20, 46.90, 24, '2026-12-06', '2026-12-06 08:00:09', '2026-12-06 08:00:09'),
(757, 65, 1, 42.90, NULL, NULL, '2026-12-06', '2026-12-06 08:00:09', '2026-12-06 08:00:09'),
(758, 75, 1, 96.90, NULL, NULL, '2026-12-06', '2026-12-06 08:00:09', '2026-12-06 08:00:09'),
(759, 70, 1, 57.90, NULL, NULL, '2026-12-06', '2026-12-06 08:00:09', '2026-12-06 08:00:09'),
(760, 77, 1, 57.90, NULL, NULL, '2026-12-06', '2026-12-06 08:00:11', '2026-12-06 08:00:11'),
(761, 79, 1, 79.90, 128.90, 38, '2026-12-06', '2026-12-06 08:00:12', '2026-12-06 08:00:12'),
(762, 80, 1, 97.90, NULL, NULL, '2026-12-06', '2026-12-06 08:00:14', '2026-12-06 08:00:14'),
(763, 81, 1, 52.90, NULL, NULL, '2026-12-06', '2026-12-06 08:00:15', '2026-12-06 08:00:15'),
(764, 82, 1, 61.90, NULL, NULL, '2026-12-06', '2026-12-06 08:00:17', '2026-12-06 08:00:17'),
(765, 83, 1, 29.90, 35.90, 16, '2026-12-06', '2026-12-06 08:00:18', '2026-12-06 08:00:18'),
(766, 84, 1, 28.30, NULL, NULL, '2026-12-06', '2026-12-06 08:00:20', '2026-12-06 08:00:20'),
(767, 85, 1, 37.60, NULL, NULL, '2026-12-06', '2026-12-06 08:00:21', '2026-12-06 08:00:21'),
(768, 86, 1, 14.49, NULL, NULL, '2026-12-06', '2026-12-06 08:00:23', '2026-12-06 08:00:23'),
(769, 87, 1, 79.90, NULL, NULL, '2026-12-06', '2026-12-06 08:00:25', '2026-12-06 08:00:25'),
(770, 77, 2, 39.19, NULL, NULL, '2026-12-06', '2026-12-06 08:00:26', '2026-12-06 08:00:26'),
(771, 79, 2, 128.00, NULL, NULL, '2026-12-06', '2026-12-06 08:00:26', '2026-12-06 08:00:26'),
(772, 80, 2, 54.99, 64.99, 15, '2026-12-06', '2026-12-06 08:00:27', '2026-12-06 08:00:27'),
(773, 81, 2, 54.99, NULL, NULL, '2026-12-06', '2026-12-06 08:00:27', '2026-12-06 08:00:27'),
(774, 82, 2, 54.99, NULL, NULL, '2026-12-06', '2026-12-06 08:00:28', '2026-12-06 08:00:28'),
(775, 83, 2, 32.99, 35.99, 8, '2026-12-06', '2026-12-06 08:00:29', '2026-12-06 08:00:29'),
(776, 84, 2, 28.59, NULL, NULL, '2026-12-06', '2026-12-06 08:00:29', '2026-12-06 08:00:29'),
(777, 85, 2, 40.49, NULL, NULL, '2026-12-06', '2026-12-06 08:00:30', '2026-12-06 08:00:30'),
(778, 86, 2, 15.39, NULL, NULL, '2026-12-06', '2026-12-06 08:00:31', '2026-12-06 08:00:31'),
(779, 87, 2, 87.35, NULL, NULL, '2026-12-06', '2026-12-06 08:00:31', '2026-12-06 08:00:31'),
(785, 83, 3, 34.90, 44.90, 22, '2026-12-06', '2026-12-06 08:51:17', '2026-12-06 08:58:54'),
(786, 7, 1, 21.90, 29.90, 26, '2026-12-07', '2026-12-07 08:27:21', '2026-12-07 08:27:21'),
(787, 8, 1, 46.90, 62.90, 25, '2026-12-07', '2026-12-07 08:27:21', '2026-12-07 08:27:21'),
(788, 9, 1, 60.90, 81.50, 25, '2026-12-07', '2026-12-07 08:27:21', '2026-12-07 08:27:21'),
(789, 10, 1, 13.40, 17.90, 25, '2026-12-07', '2026-12-07 08:27:21', '2026-12-07 08:27:21'),
(790, 11, 1, 44.90, 59.90, 25, '2026-12-07', '2026-12-07 08:27:21', '2026-12-07 08:27:21'),
(791, 12, 1, 80.50, 107.30, 24, '2026-12-07', '2026-12-07 08:27:21', '2026-12-07 08:27:21'),
(792, 14, 1, 35.20, 46.90, 24, '2026-12-07', '2026-12-07 08:27:21', '2026-12-07 08:27:21'),
(793, 15, 1, 36.20, 48.20, 24, '2026-12-07', '2026-12-07 08:27:21', '2026-12-07 08:27:21'),
(794, 17, 1, 37.30, 49.30, 24, '2026-12-07', '2026-12-07 08:27:21', '2026-12-07 08:27:21'),
(795, 18, 1, 47.90, 61.90, 22, '2026-12-07', '2026-12-07 08:27:21', '2026-12-07 08:27:21'),
(796, 19, 1, 68.20, 87.90, 22, '2026-12-07', '2026-12-07 08:27:21', '2026-12-07 08:27:21'),
(797, 20, 1, 68.70, 85.90, 20, '2026-12-07', '2026-12-07 08:27:21', '2026-12-07 08:27:21'),
(798, 21, 1, 27.80, 34.30, 18, '2026-12-07', '2026-12-07 08:27:21', '2026-12-07 08:27:21'),
(799, 22, 1, 42.90, 52.50, 18, '2026-12-07', '2026-12-07 08:27:21', '2026-12-07 08:27:21'),
(800, 23, 1, 16.60, 20.30, 18, '2026-12-07', '2026-12-07 08:27:21', '2026-12-07 08:27:21'),
(801, 24, 1, 107.90, 130.90, 17, '2026-12-07', '2026-12-07 08:27:21', '2026-12-07 08:27:21'),
(802, 25, 1, 102.90, 124.80, 17, '2026-12-07', '2026-12-07 08:27:21', '2026-12-07 08:27:21'),
(803, 26, 1, 65.60, 79.40, 17, '2026-12-07', '2026-12-07 08:27:21', '2026-12-07 08:27:21'),
(804, 27, 1, 41.70, 50.40, 17, '2026-12-07', '2026-12-07 08:27:21', '2026-12-07 08:27:21'),
(805, 28, 1, 69.30, 83.70, 17, '2026-12-07', '2026-12-07 08:27:21', '2026-12-07 08:27:21'),
(806, 29, 1, 24.40, 29.40, 17, '2026-12-07', '2026-12-07 08:27:21', '2026-12-07 08:27:21'),
(807, 30, 1, 43.60, 52.50, 16, '2026-12-07', '2026-12-07 08:27:21', '2026-12-07 08:27:21'),
(808, 31, 1, 22.90, 26.80, 14, '2026-12-07', '2026-12-07 08:27:21', '2026-12-07 08:27:21'),
(809, 32, 1, 21.30, 24.90, 14, '2026-12-07', '2026-12-07 08:27:21', '2026-12-07 08:27:21'),
(810, 33, 1, 23.35, 24.60, 5, '2026-12-07', '2026-12-07 08:27:21', '2026-12-07 08:27:21'),
(811, 34, 1, 29.32, 30.90, 5, '2026-12-07', '2026-12-07 08:27:21', '2026-12-07 08:27:21'),
(812, 5, 1, 43.56, 45.90, 5, '2026-12-07', '2026-12-07 08:27:21', '2026-12-07 08:27:21'),
(813, 6, 1, 43.56, 45.90, 5, '2026-12-07', '2026-12-07 08:27:21', '2026-12-07 08:27:21'),
(814, 36, 1, 39.76, 41.90, 5, '2026-12-07', '2026-12-07 08:27:21', '2026-12-07 08:27:21'),
(815, 37, 1, 50.40, NULL, NULL, '2026-12-07', '2026-12-07 08:27:21', '2026-12-07 08:27:21'),
(816, 39, 1, 26.80, NULL, NULL, '2026-12-07', '2026-12-07 08:27:21', '2026-12-07 08:27:21'),
(817, 40, 1, 23.63, 24.90, 5, '2026-12-07', '2026-12-07 08:27:21', '2026-12-07 08:27:21'),
(818, 78, 1, 86.80, NULL, NULL, '2026-12-07', '2026-12-07 08:27:21', '2026-12-07 08:27:21'),
(819, 41, 1, 49.73, 52.40, 5, '2026-12-07', '2026-12-07 08:27:21', '2026-12-07 08:27:21'),
(820, 42, 1, 50.70, NULL, NULL, '2026-12-07', '2026-12-07 08:27:21', '2026-12-07 08:27:21'),
(821, 72, 1, 42.90, NULL, NULL, '2026-12-07', '2026-12-07 08:27:21', '2026-12-07 08:27:21'),
(822, 73, 1, 42.90, NULL, NULL, '2026-12-07', '2026-12-07 08:27:22', '2026-12-07 08:27:22'),
(823, 43, 1, 24.58, 25.90, 5, '2026-12-07', '2026-12-07 08:27:22', '2026-12-07 08:27:22'),
(824, 44, 1, 50.70, NULL, NULL, '2026-12-07', '2026-12-07 08:27:22', '2026-12-07 08:27:22'),
(825, 48, 1, 64.30, NULL, NULL, '2026-12-07', '2026-12-07 08:27:23', '2026-12-07 08:27:23'),
(826, 47, 1, 58.50, NULL, NULL, '2026-12-07', '2026-12-07 08:27:23', '2026-12-07 08:27:23'),
(827, 45, 1, 31.90, NULL, NULL, '2026-12-07', '2026-12-07 08:27:23', '2026-12-07 08:27:23'),
(828, 46, 1, 49.70, NULL, NULL, '2026-12-07', '2026-12-07 08:27:23', '2026-12-07 08:27:23'),
(829, 16, 1, 22.50, NULL, NULL, '2026-12-07', '2026-12-07 08:27:23', '2026-12-07 08:27:23'),
(830, 49, 1, 32.90, NULL, NULL, '2026-12-07', '2026-12-07 08:27:23', '2026-12-07 08:27:23'),
(831, 50, 1, 125.20, NULL, NULL, '2026-12-07', '2026-12-07 08:27:23', '2026-12-07 08:27:23'),
(832, 51, 1, 89.30, NULL, NULL, '2026-12-07', '2026-12-07 08:27:23', '2026-12-07 08:27:23'),
(833, 52, 1, 16.90, NULL, NULL, '2026-12-07', '2026-12-07 08:27:23', '2026-12-07 08:27:23'),
(834, 53, 1, 141.40, NULL, NULL, '2026-12-07', '2026-12-07 08:27:23', '2026-12-07 08:27:23'),
(835, 54, 1, 126.40, NULL, NULL, '2026-12-07', '2026-12-07 08:27:23', '2026-12-07 08:27:23'),
(836, 55, 1, 43.90, NULL, NULL, '2026-12-07', '2026-12-07 08:27:23', '2026-12-07 08:27:23'),
(837, 3, 1, 45.90, NULL, NULL, '2026-12-07', '2026-12-07 08:27:23', '2026-12-07 08:27:23'),
(838, 4, 1, 45.90, NULL, NULL, '2026-12-07', '2026-12-07 08:27:23', '2026-12-07 08:27:23'),
(839, 56, 1, 30.90, NULL, NULL, '2026-12-07', '2026-12-07 08:27:23', '2026-12-07 08:27:23'),
(840, 76, 1, 93.40, NULL, NULL, '2026-12-07', '2026-12-07 08:27:23', '2026-12-07 08:27:23'),
(841, 57, 1, 23.48, 293.55, 92, '2026-12-07', '2026-12-07 08:27:23', '2026-12-07 08:27:23'),
(842, 58, 1, 52.30, NULL, NULL, '2026-12-07', '2026-12-07 08:27:23', '2026-12-07 08:27:23'),
(843, 59, 1, 43.90, NULL, NULL, '2026-12-07', '2026-12-07 08:27:23', '2026-12-07 08:27:23'),
(844, 60, 1, 92.30, NULL, NULL, '2026-12-07', '2026-12-07 08:27:23', '2026-12-07 08:27:23'),
(845, 61, 1, 78.30, NULL, NULL, '2026-12-07', '2026-12-07 08:27:23', '2026-12-07 08:27:23'),
(846, 35, 1, 42.90, NULL, NULL, '2026-12-07', '2026-12-07 08:27:23', '2026-12-07 08:27:23'),
(847, 62, 1, 162.65, NULL, NULL, '2026-12-07', '2026-12-07 08:27:23', '2026-12-07 08:27:23'),
(848, 63, 1, 54.70, NULL, NULL, '2026-12-07', '2026-12-07 08:27:23', '2026-12-07 08:27:23'),
(849, 64, 1, 85.30, NULL, NULL, '2026-12-07', '2026-12-07 08:27:23', '2026-12-07 08:27:23'),
(850, 66, 1, 34.07, 35.90, 5, '2026-12-07', '2026-12-07 08:27:23', '2026-12-07 08:27:23'),
(851, 68, 1, 115.60, NULL, NULL, '2026-12-07', '2026-12-07 08:27:23', '2026-12-07 08:27:23'),
(852, 38, 1, 45.90, NULL, NULL, '2026-12-07', '2026-12-07 08:27:23', '2026-12-07 08:27:23'),
(853, 69, 1, 33.20, NULL, NULL, '2026-12-07', '2026-12-07 08:27:23', '2026-12-07 08:27:23'),
(854, 1, 1, 137.50, NULL, NULL, '2026-12-07', '2026-12-07 08:27:23', '2026-12-07 08:27:23'),
(855, 2, 1, 137.50, NULL, NULL, '2026-12-07', '2026-12-07 08:27:23', '2026-12-07 08:27:23'),
(856, 71, 1, 38.90, NULL, NULL, '2026-12-07', '2026-12-07 08:27:23', '2026-12-07 08:27:23'),
(857, 74, 1, 107.90, NULL, NULL, '2026-12-07', '2026-12-07 08:27:23', '2026-12-07 08:27:23'),
(858, 13, 1, 35.20, 46.90, 24, '2026-12-07', '2026-12-07 08:27:24', '2026-12-07 08:27:24'),
(859, 65, 1, 42.90, NULL, NULL, '2026-12-07', '2026-12-07 08:27:24', '2026-12-07 08:27:24'),
(860, 67, 1, 108.40, NULL, NULL, '2026-12-07', '2026-12-07 08:27:24', '2026-12-07 08:27:24'),
(861, 75, 1, 96.90, NULL, NULL, '2026-12-07', '2026-12-07 08:27:24', '2026-12-07 08:27:24'),
(862, 70, 1, 57.90, NULL, NULL, '2026-12-07', '2026-12-07 08:27:24', '2026-12-07 08:27:24'),
(863, 77, 1, 57.90, NULL, NULL, '2026-12-07', '2026-12-07 08:27:26', '2026-12-07 08:27:26'),
(864, 79, 1, 79.90, 128.90, 38, '2026-12-07', '2026-12-07 08:27:27', '2026-12-07 08:27:27'),
(865, 80, 1, 97.90, NULL, NULL, '2026-12-07', '2026-12-07 08:27:29', '2026-12-07 08:27:29'),
(866, 81, 1, 52.90, NULL, NULL, '2026-12-07', '2026-12-07 08:27:30', '2026-12-07 08:27:30'),
(867, 82, 1, 61.90, NULL, NULL, '2026-12-07', '2026-12-07 08:27:32', '2026-12-07 08:27:32'),
(868, 83, 1, 29.90, 35.90, 16, '2026-12-07', '2026-12-07 08:27:33', '2026-12-07 08:27:33'),
(869, 84, 1, 28.30, NULL, NULL, '2026-12-07', '2026-12-07 08:27:34', '2026-12-07 08:27:34'),
(870, 85, 1, 37.60, NULL, NULL, '2026-12-07', '2026-12-07 08:27:36', '2026-12-07 08:27:36'),
(871, 86, 1, 14.49, NULL, NULL, '2026-12-07', '2026-12-07 08:27:37', '2026-12-07 08:27:37'),
(872, 87, 1, 79.90, NULL, NULL, '2026-12-07', '2026-12-07 08:27:39', '2026-12-07 08:27:39'),
(873, 77, 2, 39.19, NULL, NULL, '2026-12-07', '2026-12-07 08:27:40', '2026-12-07 08:27:40'),
(874, 79, 2, 128.00, NULL, NULL, '2026-12-07', '2026-12-07 08:27:40', '2026-12-07 08:27:40'),
(875, 80, 2, 54.99, 64.99, 15, '2026-12-07', '2026-12-07 08:27:41', '2026-12-07 08:27:41'),
(876, 81, 2, 54.99, NULL, NULL, '2026-12-07', '2026-12-07 08:27:42', '2026-12-07 08:27:42'),
(877, 82, 2, 54.99, NULL, NULL, '2026-12-07', '2026-12-07 08:27:42', '2026-12-07 08:27:42'),
(878, 83, 2, 32.99, 35.99, 8, '2026-12-07', '2026-12-07 08:27:43', '2026-12-07 08:27:43'),
(879, 84, 2, 28.59, NULL, NULL, '2026-12-07', '2026-12-07 08:27:43', '2026-12-07 08:27:43'),
(880, 85, 2, 40.49, NULL, NULL, '2026-12-07', '2026-12-07 08:27:44', '2026-12-07 08:27:44'),
(881, 86, 2, 15.39, NULL, NULL, '2026-12-07', '2026-12-07 08:27:44', '2026-12-07 08:27:44'),
(882, 87, 2, 87.35, NULL, NULL, '2026-12-07', '2026-12-07 08:27:45', '2026-12-07 08:27:45'),
(883, 83, 3, 34.90, 44.90, 22, '2026-12-07', '2026-12-07 08:27:46', '2026-12-07 08:27:46'),
(884, 72, 1, 28.90, 42.90, 32, '2026-12-09', '2026-12-09 07:04:52', '2026-12-09 07:04:52'),
(885, 73, 1, 28.90, 42.90, 32, '2026-12-09', '2026-12-09 07:04:52', '2026-12-09 07:04:52'),
(886, 62, 1, 119.99, 162.65, 26, '2026-12-09', '2026-12-09 07:04:52', '2026-12-09 07:04:52'),
(887, 8, 1, 46.90, 62.90, 25, '2026-12-09', '2026-12-09 07:04:52', '2026-12-09 07:04:52'),
(888, 61, 1, 58.50, 78.30, 25, '2026-12-09', '2026-12-09 07:04:52', '2026-12-09 07:04:52'),
(889, 48, 1, 48.20, 64.30, 25, '2026-12-09', '2026-12-09 07:04:52', '2026-12-09 07:04:52'),
(890, 14, 1, 35.20, 46.90, 24, '2026-12-09', '2026-12-09 07:04:52', '2026-12-09 07:04:52'),
(891, 60, 1, 69.30, 92.30, 24, '2026-12-09', '2026-12-09 07:04:52', '2026-12-09 07:04:52'),
(892, 17, 1, 37.30, 49.30, 24, '2026-12-09', '2026-12-09 07:04:52', '2026-12-09 07:04:52'),
(893, 39, 1, 20.30, 26.80, 24, '2026-12-09', '2026-12-09 07:04:52', '2026-12-09 07:04:52'),
(894, 37, 1, 39.20, 50.40, 22, '2026-12-09', '2026-12-09 07:04:52', '2026-12-09 07:04:52'),
(895, 76, 1, 72.90, 93.40, 21, '2026-12-09', '2026-12-09 07:04:52', '2026-12-09 07:04:52'),
(896, 34, 1, 24.30, 30.90, 21, '2026-12-09', '2026-12-09 07:04:52', '2026-12-09 07:04:52'),
(897, 58, 1, 41.30, 52.30, 21, '2026-12-09', '2026-12-09 07:04:52', '2026-12-09 07:04:52'),
(898, 35, 1, 34.70, 42.90, 19, '2026-12-09', '2026-12-09 07:04:52', '2026-12-09 07:04:52'),
(899, 49, 1, 26.80, 32.90, 18, '2026-12-09', '2026-12-09 07:04:52', '2026-12-09 07:04:52'),
(900, 46, 1, 40.90, 49.70, 17, '2026-12-09', '2026-12-09 07:04:52', '2026-12-09 07:04:52'),
(901, 64, 1, 70.30, 85.30, 17, '2026-12-09', '2026-12-09 07:04:52', '2026-12-09 07:04:52'),
(902, 54, 1, 104.20, 126.40, 17, '2026-12-09', '2026-12-09 07:04:52', '2026-12-09 07:04:52'),
(903, 75, 1, 79.90, 96.90, 17, '2026-12-09', '2026-12-09 07:04:52', '2026-12-09 07:04:52'),
(904, 33, 1, 20.30, 24.60, 17, '2026-12-09', '2026-12-09 07:04:52', '2026-12-09 07:04:52'),
(905, 56, 1, 25.90, 30.90, 16, '2026-12-09', '2026-12-09 07:04:52', '2026-12-09 07:04:52'),
(906, 52, 1, 14.20, 16.90, 15, '2026-12-09', '2026-12-09 07:04:52', '2026-12-09 07:04:52'),
(907, 66, 1, 30.60, 35.90, 14, '2026-12-09', '2026-12-09 07:04:52', '2026-12-09 07:04:52'),
(908, 74, 1, 92.40, 107.90, 14, '2026-12-09', '2026-12-09 07:04:52', '2026-12-09 07:04:52'),
(909, 23, 1, 19.26, 20.30, 5, '2026-12-09', '2026-12-09 07:04:52', '2026-12-09 07:04:52'),
(910, 15, 1, 50.40, NULL, NULL, '2026-12-09', '2026-12-09 07:04:52', '2026-12-09 07:04:52'),
(911, 5, 1, 43.56, 45.90, 5, '2026-12-09', '2026-12-09 07:04:52', '2026-12-09 07:04:52'),
(912, 6, 1, 43.56, 45.90, 5, '2026-12-09', '2026-12-09 07:04:52', '2026-12-09 07:04:52'),
(913, 36, 1, 30.90, 41.90, 26, '2026-12-09', '2026-12-09 07:04:52', '2026-12-09 07:04:52'),
(914, 22, 1, 52.50, NULL, NULL, '2026-12-09', '2026-12-09 07:04:52', '2026-12-09 07:04:52'),
(915, 40, 1, 23.63, 24.90, 5, '2026-12-09', '2026-12-09 07:04:52', '2026-12-09 07:04:52'),
(916, 78, 1, 86.80, NULL, NULL, '2026-12-09', '2026-12-09 07:04:52', '2026-12-09 07:04:52'),
(917, 41, 1, 49.73, 52.40, 5, '2026-12-09', '2026-12-09 07:04:52', '2026-12-09 07:04:52'),
(918, 42, 1, 50.70, NULL, NULL, '2026-12-09', '2026-12-09 07:04:52', '2026-12-09 07:04:52'),
(919, 43, 1, 24.58, 25.90, 5, '2026-12-09', '2026-12-09 07:04:52', '2026-12-09 07:04:52'),
(920, 27, 1, 50.40, NULL, NULL, '2026-12-09', '2026-12-09 07:04:54', '2026-12-09 07:04:54'),
(921, 44, 1, 50.70, NULL, NULL, '2026-12-09', '2026-12-09 07:04:54', '2026-12-09 07:04:54'),
(922, 47, 1, 58.50, NULL, NULL, '2026-12-09', '2026-12-09 07:04:54', '2026-12-09 07:04:54'),
(923, 45, 1, 31.90, NULL, NULL, '2026-12-09', '2026-12-09 07:04:54', '2026-12-09 07:04:54'),
(924, 18, 1, 61.90, NULL, NULL, '2026-12-09', '2026-12-09 07:04:54', '2026-12-09 07:04:54'),
(925, 16, 1, 32.90, NULL, NULL, '2026-12-09', '2026-12-09 07:04:54', '2026-12-09 07:04:54'),
(926, 21, 1, 32.55, 34.30, 5, '2026-12-09', '2026-12-09 07:04:54', '2026-12-09 07:04:54'),
(927, 50, 1, 125.20, NULL, NULL, '2026-12-09', '2026-12-09 07:04:54', '2026-12-09 07:04:54'),
(928, 51, 1, 89.30, NULL, NULL, '2026-12-09', '2026-12-09 07:04:54', '2026-12-09 07:04:54'),
(929, 7, 1, 29.90, NULL, NULL, '2026-12-09', '2026-12-09 07:04:54', '2026-12-09 07:04:54'),
(930, 53, 1, 141.40, NULL, NULL, '2026-12-09', '2026-12-09 07:04:54', '2026-12-09 07:04:54'),
(931, 29, 1, 29.32, 30.90, 5, '2026-12-09', '2026-12-09 07:04:54', '2026-12-09 07:04:54'),
(932, 20, 1, 87.90, NULL, NULL, '2026-12-09', '2026-12-09 07:04:54', '2026-12-09 07:04:54'),
(933, 9, 1, 85.80, NULL, NULL, '2026-12-09', '2026-12-09 07:04:54', '2026-12-09 07:04:54'),
(934, 55, 1, 43.90, NULL, NULL, '2026-12-09', '2026-12-09 07:04:54', '2026-12-09 07:04:54'),
(935, 3, 1, 45.90, NULL, NULL, '2026-12-09', '2026-12-09 07:04:54', '2026-12-09 07:04:54'),
(936, 4, 1, 45.90, NULL, NULL, '2026-12-09', '2026-12-09 07:04:54', '2026-12-09 07:04:54'),
(937, 19, 1, 89.90, NULL, NULL, '2026-12-09', '2026-12-09 07:04:54', '2026-12-09 07:04:54'),
(938, 57, 1, 23.48, 293.55, 92, '2026-12-09', '2026-12-09 07:04:54', '2026-12-09 07:04:54'),
(939, 12, 1, 112.70, NULL, NULL, '2026-12-09', '2026-12-09 07:04:54', '2026-12-09 07:04:54'),
(940, 59, 1, 43.90, NULL, NULL, '2026-12-09', '2026-12-09 07:04:54', '2026-12-09 07:04:54'),
(941, 11, 1, 63.30, NULL, NULL, '2026-12-09', '2026-12-09 07:04:54', '2026-12-09 07:04:54'),
(942, 24, 1, 130.90, NULL, NULL, '2026-12-09', '2026-12-09 07:04:54', '2026-12-09 07:04:54'),
(943, 25, 1, 124.80, NULL, NULL, '2026-12-09', '2026-12-09 07:04:54', '2026-12-09 07:04:54'),
(944, 30, 1, 52.50, NULL, NULL, '2026-12-09', '2026-12-09 07:04:54', '2026-12-09 07:04:54'),
(945, 67, 1, 108.40, NULL, NULL, '2026-12-09', '2026-12-09 07:04:54', '2026-12-09 07:04:54'),
(946, 26, 1, 79.40, NULL, NULL, '2026-12-09', '2026-12-09 07:04:54', '2026-12-09 07:04:54'),
(947, 68, 1, 115.60, NULL, NULL, '2026-12-09', '2026-12-09 07:04:54', '2026-12-09 07:04:54'),
(948, 38, 1, 45.90, NULL, NULL, '2026-12-09', '2026-12-09 07:04:54', '2026-12-09 07:04:54'),
(949, 32, 1, 23.63, 24.90, 5, '2026-12-09', '2026-12-09 07:04:54', '2026-12-09 07:04:54'),
(950, 69, 1, 33.20, NULL, NULL, '2026-12-09', '2026-12-09 07:04:54', '2026-12-09 07:04:54'),
(951, 1, 1, 137.50, NULL, NULL, '2026-12-09', '2026-12-09 07:04:54', '2026-12-09 07:04:54'),
(952, 2, 1, 137.50, NULL, NULL, '2026-12-09', '2026-12-09 07:04:54', '2026-12-09 07:04:54'),
(953, 71, 1, 38.90, NULL, NULL, '2026-12-09', '2026-12-09 07:04:54', '2026-12-09 07:04:54'),
(954, 10, 1, 16.99, 17.90, 5, '2026-12-09', '2026-12-09 07:04:54', '2026-12-09 07:04:54'),
(955, 31, 1, 27.80, NULL, NULL, '2026-12-09', '2026-12-09 07:04:54', '2026-12-09 07:04:54'),
(956, 28, 1, 83.70, NULL, NULL, '2026-12-09', '2026-12-09 07:04:56', '2026-12-09 07:04:56'),
(957, 63, 1, 54.70, NULL, NULL, '2026-12-09', '2026-12-09 07:04:56', '2026-12-09 07:04:56'),
(958, 77, 1, 57.90, NULL, NULL, '2026-12-09', '2026-12-09 07:04:58', '2026-12-09 07:04:58'),
(959, 79, 1, 141.90, NULL, NULL, '2026-12-09', '2026-12-09 07:05:00', '2026-12-09 07:05:00'),
(960, 80, 1, 97.90, NULL, NULL, '2026-12-09', '2026-12-09 07:05:01', '2026-12-09 07:05:01'),
(961, 81, 1, 52.90, NULL, NULL, '2026-12-09', '2026-12-09 07:05:03', '2026-12-09 07:05:03'),
(962, 82, 1, 61.90, NULL, NULL, '2026-12-09', '2026-12-09 07:05:05', '2026-12-09 07:05:05'),
(963, 83, 1, 29.90, 35.90, 16, '2026-12-09', '2026-12-09 07:05:08', '2026-12-09 07:05:08'),
(964, 84, 1, 28.30, NULL, NULL, '2026-12-09', '2026-12-09 07:05:10', '2026-12-09 07:05:10'),
(965, 85, 1, 36.90, NULL, NULL, '2026-12-09', '2026-12-09 07:05:11', '2026-12-09 07:05:11'),
(966, 86, 1, 14.49, NULL, NULL, '2026-12-09', '2026-12-09 07:05:14', '2026-12-09 07:05:14'),
(967, 87, 1, 74.90, 79.90, 6, '2026-12-09', '2026-12-09 07:05:15', '2026-12-09 07:05:15'),
(968, 77, 2, 39.19, NULL, NULL, '2026-12-09', '2026-12-09 07:05:17', '2026-12-09 07:05:17'),
(969, 79, 2, 128.00, NULL, NULL, '2026-12-09', '2026-12-09 07:05:17', '2026-12-09 07:05:17'),
(970, 80, 2, 54.99, 64.99, 15, '2026-12-09', '2026-12-09 07:05:18', '2026-12-09 07:05:18'),
(971, 81, 2, 54.99, NULL, NULL, '2026-12-09', '2026-12-09 07:05:18', '2026-12-09 07:05:18'),
(972, 82, 2, 54.99, NULL, NULL, '2026-12-09', '2026-12-09 07:05:19', '2026-12-09 07:05:19'),
(973, 83, 2, 32.99, 35.99, 8, '2026-12-09', '2026-12-09 07:05:20', '2026-12-09 07:05:20'),
(974, 84, 2, 28.59, NULL, NULL, '2026-12-09', '2026-12-09 07:05:20', '2026-12-09 07:05:20'),
(975, 85, 2, 40.49, NULL, NULL, '2026-12-09', '2026-12-09 07:05:21', '2026-12-09 07:05:21'),
(976, 86, 2, 15.39, NULL, NULL, '2026-12-09', '2026-12-09 07:05:21', '2026-12-09 07:05:21'),
(977, 87, 2, 87.35, NULL, NULL, '2026-12-09', '2026-12-09 07:05:22', '2026-12-09 07:05:22'),
(978, 83, 3, 34.90, 44.90, 22, '2026-12-09', '2026-12-09 07:05:23', '2026-12-09 07:05:23'),
(979, 77, 3, 45.50, 54.50, 17, '2026-12-09', '2026-12-09 08:44:52', '2026-12-09 08:44:52'),
(980, 79, 3, 112.70, 122.90, 8, '2026-12-09', '2026-12-09 08:44:53', '2026-12-09 08:44:53'),
(981, 80, 3, 8.39, 83.90, 90, '2026-12-09', '2026-12-09 08:44:54', '2026-12-09 08:44:54'),
(982, 81, 3, 70.40, NULL, NULL, '2026-12-09', '2026-12-09 08:44:54', '2026-12-09 08:44:54'),
(983, 82, 3, 33.40, 44.90, 26, '2026-12-09', '2026-12-09 08:44:55', '2026-12-09 08:44:55'),
(984, 84, 3, 47.50, NULL, NULL, '2026-12-09', '2026-12-09 08:44:57', '2026-12-09 08:44:57'),
(985, 85, 3, 49.90, NULL, NULL, '2026-12-09', '2026-12-09 08:44:58', '2026-12-09 08:44:58'),
(986, 86, 3, 1.99, 19.90, 90, '2026-12-09', '2026-12-09 08:44:59', '2026-12-09 08:44:59'),
(987, 87, 3, 8.29, 82.90, 90, '2026-12-09', '2026-12-09 08:44:59', '2026-12-09 08:44:59');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` bigint UNSIGNED NOT NULL,
  `provider_id` bigint UNSIGNED NOT NULL,
  `category_id` bigint UNSIGNED DEFAULT NULL,
  `external_id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(500) COLLATE utf8mb4_unicode_ci NOT NULL,
  `url` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `image_url` varchar(500) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `brand` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `unit` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `silpo_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tavriav_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `provider_id`, `category_id`, `external_id`, `name`, `url`, `image_url`, `brand`, `unit`, `created_at`, `updated_at`, `silpo_url`, `tavriav_url`) VALUES
(1, 1, 2, '23965', 'Печиво 420 г Roshen Lovita здобне з начинкою зі смаком вишні м/уп', 'https://www.atbmarket.com/product/pecivo-420-g-rosen-lovita-zdobne-z-nacinkou-zi-smakom-visni-mup', 'https://src.zakaz.atbmarket.com/cache/photos/29775/catalog_list_29775.jpg', 'Roshen', '/шт', '2026-11-28 10:29:18', '2026-11-28 10:29:18', NULL, NULL),
(2, 1, 2, '23967', 'Печиво 420 г Roshen Lovita здобне з начинкою зі смаком апельсину м/уп', 'https://www.atbmarket.com/product/pecivo-420-g-rosen-lovita-zdobne-z-nacinkou-zi-smakom-apelsinu-mup', 'https://src.zakaz.atbmarket.com/cache/photos/29773/catalog_list_29773.jpg', 'Roshen', '/шт', '2026-11-28 10:29:18', '2026-11-28 10:29:18', NULL, NULL),
(3, 1, 2, '41603', 'Печиво 180 г Roshen Multicake цукрове з начинкою кокос-крем м/уп', 'https://www.atbmarket.com/product/pecivo-180-g-roshen-multicake-cukrove-z-nacinkou-kokos-krem-mup', 'https://src.zakaz.atbmarket.com/cache/photos/91575/catalog_list_91575.jpg', 'Roshen', '/шт', '2026-11-28 10:29:18', '2026-11-28 10:29:18', NULL, NULL),
(4, 1, 2, '41589', 'Печиво 180 г Roshen Multicake цукрове з начинкою лимон-крем м/уп', 'https://www.atbmarket.com/product/pecivo-180-g-roshen-multicake-cukrove-z-nacinkou-limon-krem-mup', 'https://src.zakaz.atbmarket.com/cache/photos/91561/catalog_list_91561.jpg', 'Roshen', '/шт', '2026-11-28 10:29:18', '2026-11-28 10:29:18', NULL, NULL),
(5, 1, 2, '27789', 'Пeчивo 180 г Roshen Multicake цукрoвe з начинкoю пoлуниця-крeм м/уп', 'https://www.atbmarket.com/product/pecivo-180-g-rosen-multicake-cukrove-z-nacinkou-polunica-krem-mup', 'https://src.zakaz.atbmarket.com/cache/photos/86715/catalog_list_86715.jpg', 'Roshen', '/шт', '2026-11-28 10:29:18', '2026-11-28 10:29:18', NULL, NULL),
(6, 1, 2, '7082', 'Печиво 180г Рошен цукрове MULTICAKE з начинкою какао', 'https://www.atbmarket.com/product/pecivo-180g-rosen-cukrove-multicake-z-nacinkou-kakao', 'https://src.zakaz.atbmarket.com/cache/photos/86601/catalog_list_86601.jpg', 'Roshen', '/шт', '2026-11-28 10:29:18', '2026-11-28 10:29:18', NULL, NULL),
(7, 1, 2, '46361', 'Пeчивo 170 г Свoя лiнiя Зooсвiт затяжнe м/уп', 'https://www.atbmarket.com/product/pecivo-170-g-svoa-linia-zoosvit-zatazne-mup', 'https://src.zakaz.atbmarket.com/cache/photos/111497/catalog_list_111497.jpg', 'Своя Лінія', '/шт', '2026-11-28 10:29:18', '2026-11-28 10:29:18', NULL, NULL),
(8, 1, 2, '41417', 'Печиво 300 г День у День Вівсяне Зернове м/уп', 'https://www.atbmarket.com/product/pecivo-300-g-den-u-den-vivsane-zernove-mup', 'https://src.zakaz.atbmarket.com/cache/photos/91389/catalog_list_91389.jpg', 'День у День', '/шт', '2026-11-28 10:29:18', '2026-11-28 10:29:18', NULL, NULL),
(9, 1, 2, '43751', 'Печиво 280 г Своя лінія Амеріканєр здобне к/уп', 'https://www.atbmarket.com/product/pecivo-280-g-svoa-linia-amerikaner-zdobne-kup', 'https://src.zakaz.atbmarket.com/cache/photos/99317/catalog_list_99317.jpg', 'Своя Лінія', '/шт', '2026-11-28 10:29:18', '2026-11-28 10:29:18', NULL, NULL),
(10, 1, 2, '5371', 'Печиво 50г Ani Цімбо Кокоа перешароване зефіром в глазурі', 'https://www.atbmarket.com/product/pecivo-50g-ani-cimbo-kokoa-peresarovane-zefirom-v-glazuri', 'https://src.zakaz.atbmarket.com/cache/photos/4307/catalog_list_4307.jpg', 'Ani', '/шт', '2026-11-28 10:29:18', '2026-11-28 10:29:18', NULL, NULL),
(11, 1, 2, '38757', 'Печиво 300 г День у День Вівсяне зі шматочками шоколаду м/уп', 'https://www.atbmarket.com/product/pecivo-300-g-den-u-den-vivsane-zi-smatockami-sokoladu-mup', 'https://src.zakaz.atbmarket.com/cache/photos/83385/catalog_list_83385.jpg', 'День у День', '/шт', '2026-11-28 10:29:18', '2026-11-28 10:29:18', NULL, NULL),
(12, 1, 2, '38759', 'Печиво 350 г Своя Лінія Tondini з какао та шматочками шоколаду к/уп', 'https://www.atbmarket.com/product/pecivo-350-g-svoa-linia-tondini-z-kakao-ta-smatockami-sokoladu-kup', 'https://src.zakaz.atbmarket.com/cache/photos/88209/catalog_list_88209.jpg', 'Своя Лінія', '/шт', '2026-11-28 10:29:18', '2026-11-28 10:29:18', NULL, NULL),
(13, 1, 2, '31933', 'Печивo 140 г Своя лінія Tondini зі шматoчками шоколаду та апельсину м/уп', 'https://www.atbmarket.com/product/pecivo-140-g-svoa-linia-tondini-zi-smatockami-sokoladu-ta-apelsinu-mup', 'https://src.zakaz.atbmarket.com/cache/photos/88211/catalog_list_88211.jpg', 'Своя Лінія', '/шт', '2026-11-28 10:29:18', '2026-11-28 10:29:18', NULL, NULL),
(14, 1, 2, '32753', 'Печиво 140 г Своя Лінія Tondini здобне з какао та шматочками шоколаду м/уп', 'https://www.atbmarket.com/product/pecivo-140-g-svoa-linia-tondini-zdobne-z-kakao-ta-smatockami-sokoladu-mup', 'https://src.zakaz.atbmarket.com/cache/photos/88207/catalog_list_88207.jpg', 'Своя Лінія', '/шт', '2026-11-28 10:29:18', '2026-11-28 10:29:18', NULL, NULL),
(15, 1, 2, '1765', 'Печиво 300г Розумний вибір Вівсяне', 'https://www.atbmarket.com/product/pecivo-300g-rozumnij-vibir-vivsane', 'https://src.zakaz.atbmarket.com/cache/photos/94083/catalog_list_94083.jpg', 'Розумний вибір', '/шт', '2026-11-28 10:29:18', '2026-11-28 10:29:18', NULL, NULL),
(16, 1, 2, '50549', 'Печиво 130 г Свoя лiнiя з какао та кремовою начинкою ванільного смаку м/уп', 'https://www.atbmarket.com/product/pecivo-130-g-svoa-linia-z-kakao-ta-kremovou-nacinkou-vanilnogo-smaku-mup', 'https://src.zakaz.atbmarket.com/cache/photos/120173/catalog_list_120173.jpg', 'Своя Лінія', '/шт', '2026-11-28 10:29:18', '2026-11-28 10:29:18', NULL, NULL),
(17, 1, 2, '33063', 'Печиво 300 г Розумний Вибір Кукурудзяне м/уп', 'https://www.atbmarket.com/product/pecivo-300-g-rozumnij-vibir-kukurudzane-mup', 'https://src.zakaz.atbmarket.com/cache/photos/64443/catalog_list_64443.jpg', 'Розумний вибір', '/шт', '2026-11-28 10:29:18', '2026-11-28 10:29:18', NULL, NULL),
(18, 1, 2, '36377', 'Печиво 310 г Деліція Джулія цукрове зі смаком пряженого молока м/уп', 'https://www.atbmarket.com/product/pecivo-310-g-delicia-dzulia-cukrove-zi-smakom-prazenogo-moloka-mup', 'https://src.zakaz.atbmarket.com/cache/photos/122999/catalog_list_122999.png', 'Делиция', '/шт', '2026-11-28 10:29:18', '2026-11-28 10:29:18', NULL, NULL),
(19, 1, 2, '40447', 'Печиво 140 г Goplana з карамеллю, кокосом та горіхами в молочному шоколаді м/уп Польща', 'https://www.atbmarket.com/product/pecivo-140-g-goplana-z-karamellu-kokosom-ta-gorihami-v-molocnomu-sokoladi-mup-polsa', 'https://src.zakaz.atbmarket.com/cache/photos/89115/catalog_list_89115.jpg', 'Goplana', '/шт', '2026-11-28 10:29:18', '2026-11-28 10:29:18', NULL, NULL),
(20, 1, 2, '44483', 'Печиво 200 г Cornellis савоярді м/уп Польща', 'https://www.atbmarket.com/product/pecivo-200-g-cornellos-savoardi-mup-polsa', 'https://src.zakaz.atbmarket.com/cache/photos/102025/catalog_list_102025.png', 'Cornellos', '/шт', '2026-11-28 10:29:18', '2026-11-28 10:29:18', NULL, NULL),
(21, 1, 2, '47251', 'Печиво 180 г Свoя лiнiя цукрове з начинкою какао м/уп', 'https://www.atbmarket.com/product/pecivo-180-g-svoa-linia-cukrove-z-nacinkou-kakao-mup', 'https://src.zakaz.atbmarket.com/cache/photos/112679/catalog_list_112679.jpg', 'Своя Лінія', '/шт', '2026-11-28 10:29:18', '2026-11-28 10:29:18', NULL, NULL),
(22, 1, 2, '34347', 'Пряники 300 г Своя Лінія зі смаком вишні м/уп', 'https://www.atbmarket.com/product/praniki-300-g-svoa-linia-zi-smakom-visni-mup', 'https://src.zakaz.atbmarket.com/cache/photos/68811/catalog_list_68811.jpg', 'Своя Лінія', '/шт', '2026-11-28 10:29:18', '2026-11-28 10:29:18', NULL, NULL),
(23, 1, 2, '50449', 'Пeчивo 155 г День у день Марiя затяжнe м/уп', 'https://www.atbmarket.com/product/pecivo-155-g-den-u-den-maria-zatazne-mup', 'https://src.zakaz.atbmarket.com/cache/photos/119899/catalog_list_119899.jpg', 'День у День', '/шт', '2026-11-28 10:29:18', '2026-11-28 10:29:18', NULL, NULL),
(24, 1, 2, '36799', 'Пряник 480г Т Престиж Фамільний глазурований з яблучним повидлом к/уп', 'https://www.atbmarket.com/product/pranik-480g-t-prestiz-familnij-glazurovanij-z-ablucnim-povidlom-kup', 'https://src.zakaz.atbmarket.com/cache/photos/76117/catalog_list_76117.jpg', 'Т Престиж', '/шт', '2026-11-28 10:29:18', '2026-11-28 10:29:18', NULL, NULL),
(25, 1, 2, '34589', 'Печиво 400 г Biscotti Маргаритка здобне з маком к/уп', 'https://www.atbmarket.com/product/pecivo-400-g-biscotti-margaritka-zdobne-z-makom-kup', 'https://src.zakaz.atbmarket.com/cache/photos/69147/catalog_list_69147.jpg', 'BISCOTTI', '/шт', '2026-11-28 10:29:18', '2026-11-28 10:29:18', NULL, NULL),
(26, 1, 2, '33913', 'Печиво 300 г Delicia Мереживо здобне з глазур\'ю к/уп', 'https://www.atbmarket.com/product/pecivo-300-g-delicia-merezivo-zdobne-z-glazuru-kup', 'https://src.zakaz.atbmarket.com/cache/photos/67529/catalog_list_67529.jpg', 'Delicia', '/шт', '2026-11-28 10:29:18', '2026-11-28 10:29:18', NULL, NULL),
(27, 1, 2, '916', 'Пряники 300г Своя лінія зі згущеним молоком з начинкою', 'https://www.atbmarket.com/product/praniki-300g-svoa-linia-zi-zgusenim-molokom-z-nacinkou', 'https://src.zakaz.atbmarket.com/cache/photos/641/catalog_list_641.jpg', 'Своя Лінія', '/шт', '2026-11-28 10:29:18', '2026-11-28 10:29:18', NULL, NULL),
(28, 1, 2, '2054', 'Печиво 450г Розумний Вибір Буратіно цукрове з горіхом', 'https://www.atbmarket.com/product/pecivo-450g-rozumnij-vibir-buratino-cukrove-z-gorihom', 'https://src.zakaz.atbmarket.com/cache/photos/1404/catalog_list_1404.jpg', 'Розумний вибір', '/шт', '2026-11-28 10:29:18', '2026-11-28 10:29:18', NULL, NULL),
(29, 1, 2, '45225', 'Печиво 180 г День у День Лагода з ароматом пряженого молока м/уп', 'https://www.atbmarket.com/product/pecivo-180-g-den-u-den-lagoda-z-aromatom-prazenogo-moloka-mup', 'https://src.zakaz.atbmarket.com/cache/photos/105361/catalog_list_105361.jpg', 'День у День', '/шт', '2026-11-28 10:29:18', '2026-11-28 10:29:18', NULL, NULL),
(30, 1, 2, '34345', 'Пряники 300 г Своя Лінія зі смаком абрикосу м/уп', 'https://www.atbmarket.com/product/praniki-300-g-svoa-linia-zi-smakom-abrikosu-mup', 'https://src.zakaz.atbmarket.com/cache/photos/68809/catalog_list_68809.jpg', 'Своя Лінія', '/шт', '2026-11-28 10:29:18', '2026-11-28 10:29:18', NULL, NULL),
(31, 1, 2, '5515', 'Печиво 100г Своя Лінія Треффі цукрове перешароване начинкою в кондитерській глазурі з арахісом', 'https://www.atbmarket.com/product/pecivo-100g-svoa-linia-treffi-cukrove-peresarovane-nacinkou-v-konditerskij-glazuri-z-arahisom', 'https://src.zakaz.atbmarket.com/cache/photos/3165/catalog_list_3165.jpg', 'Своя Лінія', '/шт', '2026-11-28 10:29:18', '2026-11-28 10:29:18', NULL, NULL),
(32, 1, 2, '17087', 'Печиво 155 г Yarych Марія цільнозернова', 'https://www.atbmarket.com/product/pecivo-155-g-yarych-maria-cilnozernova', 'https://src.zakaz.atbmarket.com/cache/photos/51893/catalog_list_51893.jpg', 'Yarych', '/шт', '2026-11-28 10:29:18', '2026-11-28 10:29:18', NULL, NULL),
(33, 1, 2, '889', 'Печиво 190г Своя лінія цукрове Загора до чаю з ароматом пряженого молока', 'https://www.atbmarket.com/product/pecivo-190g-svoa-linia-cukrove-zagora-do-cau-z-aromatom-prazenogo-moloka', 'https://src.zakaz.atbmarket.com/cache/photos/117853/catalog_list_117853.png', 'Своя Лінія', '/шт', '2026-11-28 10:29:18', '2026-11-28 10:29:18', NULL, NULL),
(34, 1, 2, '48029', 'Пeчивo 215 г День у день Наполеон затяжнe м/уп', 'https://www.atbmarket.com/product/pecivo-215-g-den-u-den-napoleon-zatazne-mup', 'https://src.zakaz.atbmarket.com/cache/photos/113401/catalog_list_113401.jpg', 'День у День', '/шт', '2026-11-28 10:29:18', '2026-11-28 10:29:18', NULL, NULL),
(35, 1, 2, '37881', 'Пряники 300 г Свoя лiнiя заварнi глазурoванi мoлoчнi м/уп', 'https://www.atbmarket.com/product/praniki-300-g-svoa-linia-zavarni-glazurovani-molocni-mup', 'https://src.zakaz.atbmarket.com/cache/photos/80381/catalog_list_80381.jpg', 'Своя Лінія', '/шт', '2026-11-28 10:29:18', '2026-11-28 10:29:18', NULL, NULL),
(36, 1, 2, '34627', 'Пряники 300 г Свoя лiнiя Малюк м/уп', 'https://www.atbmarket.com/product/praniki-300-g-svoa-linia-maluk-mup', 'https://src.zakaz.atbmarket.com/cache/photos/69511/catalog_list_69511.png', 'Своя Лінія', '/шт', '2026-11-28 10:29:18', '2026-11-28 10:29:18', NULL, NULL),
(37, 1, 2, '32651', 'Пряники 300 г Свoя лiнiя Лiтнiй сад з начинкoю м/уп', 'https://www.atbmarket.com/product/praniki-300-g-svoa-linia-litnij-sad-z-nacinkou-mup', 'https://src.zakaz.atbmarket.com/cache/photos/66251/catalog_list_66251.jpg', 'Своя Лінія', '/шт', '2026-11-28 10:29:20', '2026-11-28 10:29:20', NULL, NULL),
(38, 1, 2, '33059', 'Печиво 127 г Roshen Lovita Soft Cream Peanut м/уп', 'https://www.atbmarket.com/product/pecivo-127-g-rosen-lovita-soft-cream-peanut-mup', 'https://src.zakaz.atbmarket.com/cache/photos/64439/catalog_list_64439.jpg', 'Roshen', '/шт', '2026-11-28 10:29:20', '2026-11-28 10:29:20', NULL, NULL),
(39, 1, 2, '872', 'Печиво 100г Своя лінія Треффі цукрове перешароване начинкою в кондитерській глазурі з кокосом', 'https://www.atbmarket.com/product/pecivo-100g-svoa-linia-treffi-cukrove-peresarovane-nacinkou-v-konditerskij-glazuri-z-kokosom', 'https://src.zakaz.atbmarket.com/cache/photos/60865/catalog_list_60865.png', 'Своя Лінія', '/шт', '2026-11-28 10:29:20', '2026-11-28 10:29:20', NULL, NULL),
(40, 1, 2, '7080', 'Печиво 160г Yarych Марія класична', 'https://www.atbmarket.com/product/pecivo-160g-yarych-maria-klasicna', 'https://src.zakaz.atbmarket.com/cache/photos/51867/catalog_list_51867.jpg', 'Yarych', '/шт', '2026-11-28 10:29:20', '2026-11-28 10:29:20', NULL, NULL),
(41, 1, 2, '1891', 'Печиво 370г Рошен До кави з ароматом пряженого молока', 'https://www.atbmarket.com/product/pecivo-370g-rosen-do-kavi-z-aromatom-prazenogo-moloka', 'https://src.zakaz.atbmarket.com/cache/photos/27733/catalog_list_27733.jpg', 'Roshen', '/шт', '2026-11-28 10:29:20', '2026-11-28 10:29:20', NULL, NULL),
(42, 1, 2, '11622', 'Печивo 150 г Рoшен Lovita зі шматoчками глазурі', 'https://www.atbmarket.com/product/pecivo-150-g-rosen-lovita-zi-smatockami-glazuri', 'https://src.zakaz.atbmarket.com/cache/photos/11993/catalog_list_11993.jpg', 'Roshen', '/шт', '2026-11-28 10:29:20', '2026-11-28 10:29:20', NULL, NULL),
(43, 1, 2, '1041', 'Печиво 185г Рошен До кави з ароматом пряженого молока', 'https://www.atbmarket.com/product/pecivo-185g-rosen-do-kavi-z-aromatom-prazenogo-moloka', 'https://src.zakaz.atbmarket.com/cache/photos/742/catalog_list_742.jpg', 'Roshen', '/шт', '2026-11-28 10:29:20', '2026-11-28 10:29:20', NULL, NULL),
(44, 1, 2, '113', 'Печиво 150г Рошен Есмеральда какао зі шматочками глазурі', 'https://www.atbmarket.com/product/pecivo-150g-rosen-esmeralda-kakao-zi-smatockami-glazuri', 'https://src.zakaz.atbmarket.com/cache/photos/83/catalog_list_83.jpg', 'Roshen', '/шт', '2026-11-28 10:29:20', '2026-11-28 10:29:20', NULL, NULL),
(45, 1, 2, '51765', 'Печиво 40г Milka Choco Cow вкрите молочним шоколадом м/уп Польща', 'https://www.atbmarket.com/product/pecivo-40g-milka-choco-cow-vkrite-molocnim-sokoladom-mup-polsa', 'https://src.zakaz.atbmarket.com/cache/photos/125123/catalog_list_125123.png', 'Milka', '/шт', '2026-11-28 10:29:20', '2026-11-28 10:29:20', NULL, NULL),
(46, 1, 2, '12396', 'Печиво 108 г Truff Royal Cookies з солоною карамеллю глазуроване шоколадом (молочним, чорним)', 'https://www.atbmarket.com/product/pecivo-108-g-truff-royal-cookies-z-solonou-karamellu-glazurovane-sokoladom-molocnim-cornim', 'https://src.zakaz.atbmarket.com/cache/photos/121067/catalog_list_121067.png', 'TruffRoyal', '/шт', '2026-11-28 10:29:20', '2026-11-28 10:29:20', NULL, NULL),
(47, 1, 2, '50753', 'Пeчивo 200 г Рoзумний вибiр Чик-Чик здoбнe м/уп', 'https://www.atbmarket.com/product/pecivo-200-g-rozumnij-vibir-cik-cik-zdobne-mup', 'https://src.zakaz.atbmarket.com/cache/photos/125631/catalog_list_125631.jpg', 'Розумний вибір', '/шт', '2026-11-28 10:29:20', '2026-12-02 11:11:34', NULL, NULL),
(48, 1, 2, '50709', 'Печиво 200 г Розумний вибір здобне з вареним згущеним молоком м/уп', 'https://www.atbmarket.com/product/pecivo-200-g-rozumnij-vibir-zdobne-z-varenim-zgusenim-molokom-mup', 'https://src.zakaz.atbmarket.com/cache/photos/125633/catalog_list_125633.jpg', 'Розумний вибір', '/шт', '2026-11-28 10:29:20', '2026-12-02 11:11:34', NULL, NULL),
(49, 1, 2, '47679', 'Пeчивo 180 г Свoя лiнiя цукрoвe з начинкoю пoлуниця м/уп', 'https://www.atbmarket.com/product/pecivo-180-g-svoa-linia-cukrove-z-nacinkou-polunica-mup', 'https://src.zakaz.atbmarket.com/cache/photos/112677/catalog_list_112677.jpg', 'Своя Лінія', '/шт', '2026-11-28 10:29:20', '2026-11-28 10:29:20', NULL, NULL),
(50, 1, 2, '46699', 'Печиво 325 г Delicia Делімікс к/уп', 'https://www.atbmarket.com/product/pecivo-325-g-delicia-delimiks-kup', 'https://src.zakaz.atbmarket.com/cache/photos/112587/catalog_list_112587.jpg', 'Delicia', '/шт', '2026-11-28 10:29:20', '2026-11-28 10:29:20', NULL, NULL),
(51, 1, 2, '33915', 'Печиво 300 г Delicia Супер-Міні здобне п/уп', 'https://www.atbmarket.com/product/pecivo-300-g-delicia-super-mini-zdobne-pup', 'https://src.zakaz.atbmarket.com/cache/photos/112579/catalog_list_112579.jpg', 'Delicia', '/шт', '2026-11-28 10:29:20', '2026-11-28 10:29:20', NULL, NULL),
(52, 1, 2, '6543', 'Печиво-сендвіч 75г Лагода \"ТЕТ-А-ТЕТ\" з ароматом згущеного молока', 'https://www.atbmarket.com/product/pecivo-75g-zagora-tet-a-tet-cukrove-z-aromatom-zgusenogo-moloka', 'https://src.zakaz.atbmarket.com/cache/photos/109873/catalog_list_109873.jpg', 'Лагода', '/шт', '2026-11-28 10:29:20', '2026-11-28 10:29:20', NULL, NULL),
(53, 1, 2, '45917', 'Печивo 355 г Biscotti Мікс к/уп', 'https://www.atbmarket.com/product/pecivo-355-g-biscotti-miks-kup', 'https://src.zakaz.atbmarket.com/cache/photos/106975/catalog_list_106975.jpg', 'BISCOTTI', '/шт', '2026-11-28 10:29:20', '2026-11-28 10:29:20', NULL, NULL),
(54, 1, 2, '45915', 'Печивo 350 г Biscotti Абрічелла к/уп', 'https://www.atbmarket.com/product/pecivo-350-g-biscotti-abricella-kup', 'https://src.zakaz.atbmarket.com/cache/photos/106973/catalog_list_106973.jpg', 'BISCOTTI', '/шт', '2026-11-28 10:29:20', '2026-11-28 10:29:20', NULL, NULL),
(55, 1, 2, '43749', 'Печиво 120 г Своя лінія Lucciani з полуничною начинкою м/уп', 'https://www.atbmarket.com/product/pecivo-120-g-svoa-linia-lucciani-z-polunicnou-nacinkou-mup', 'https://src.zakaz.atbmarket.com/cache/photos/99315/catalog_list_99315.jpg', 'Своя Лінія', '/шт', '2026-11-28 10:29:20', '2026-11-28 10:29:20', NULL, NULL),
(56, 1, 2, '41169', 'Печиво 170 г Своя Лінія Моя Пані з ароматом пряженого молока м/уп', 'https://www.atbmarket.com/product/pecivo-170-g-svoa-linia-moa-pani-z-aromatom-prazenogo-moloka-mup', 'https://src.zakaz.atbmarket.com/cache/photos/90375/catalog_list_90375.jpg', 'Своя Лінія', '/шт', '2026-11-28 10:29:20', '2026-11-28 10:29:20', NULL, NULL),
(57, 1, 2, '4373', 'Печиво Житомирські ласощі Бабусина випічка затяжне з родзинками', 'https://www.atbmarket.com/product/pecivo-zitomirski-lasosi-babusina-vipicka-zatazne-z-rodzinkami', 'https://src.zakaz.atbmarket.com/cache/photos/88539/catalog_list_88539.jpg', 'Житомирські ласощі', '/кг', '2026-11-28 10:29:20', '2026-11-28 10:29:20', NULL, NULL),
(58, 1, 2, '29425', 'Печиво 140 г Своя Лінія Брауні здобне м/уп', 'https://www.atbmarket.com/product/pecivo-140-g-svoa-linia-brauni-zdobne-mup', 'https://src.zakaz.atbmarket.com/cache/photos/88205/catalog_list_88205.jpg', 'Своя Лінія', '/шт', '2026-11-28 10:29:20', '2026-11-28 10:29:20', NULL, NULL),
(59, 1, 2, '34437', 'Печиво 120 г Своя Лінія Lucciani з какао та начинкою зі смаком вишні м/уп', 'https://www.atbmarket.com/product/pecivo-120-g-svoa-linia-lucciani-z-kakao-ta-nacinkou-zi-smakom-visni-mup', 'https://src.zakaz.atbmarket.com/cache/photos/88203/catalog_list_88203.jpg', 'Своя Лінія', '/шт', '2026-11-28 10:29:20', '2026-11-28 10:29:20', NULL, NULL),
(60, 1, 2, '17703', 'Печиво 300 г Своя Лінія Родзинка здобне', 'https://www.atbmarket.com/product/pecivo-300-g-svoa-linia-izuminka-zdobne', 'https://src.zakaz.atbmarket.com/cache/photos/88201/catalog_list_88201.jpg', 'Своя Лінія', '/шт', '2026-11-28 10:29:20', '2026-11-28 10:29:20', NULL, NULL),
(61, 1, 2, '25123', 'Печиво 250 г Своя Лінія здобне з ароматом молока м/уп', 'https://www.atbmarket.com/product/pecivo-250-g-svoa-linia-zdobne-z-aromatom-moloka-mup', 'https://src.zakaz.atbmarket.com/cache/photos/88197/catalog_list_88197.jpg', 'Своя Лінія', '/шт', '2026-11-28 10:29:20', '2026-11-28 10:29:20', NULL, NULL),
(62, 1, 2, '37869', 'Печиво Розумний вибір Napoleon Принц затяжне вагове', 'https://www.atbmarket.com/product/pecivo-rozumnij-vibir-napoleon-princ-zatazne-vagove', 'https://src.zakaz.atbmarket.com/cache/photos/80367/catalog_list_80367.jpg', 'Розумний вибір', '/кг', '2026-11-28 10:29:20', '2026-11-28 10:29:20', NULL, NULL),
(63, 1, 2, '36807', 'Печиво 250 г Корнетті здобне з цукром к/уп', 'https://www.atbmarket.com/product/pecivo-250-g-kornetti-zdobne-z-cukrom-kup', 'https://src.zakaz.atbmarket.com/cache/photos/76125/catalog_list_76125.jpg', 'Delicia', '/шт', '2026-11-28 10:29:20', '2026-11-28 10:29:20', NULL, NULL),
(64, 1, 2, '36797', 'Печиво 350г Т Престиж Зернове здобне листкове к/уп', 'https://www.atbmarket.com/product/pecivo-350g-t-prestiz-zernove-zdobne-listkove-kup', 'https://src.zakaz.atbmarket.com/cache/photos/76115/catalog_list_76115.jpg', 'Т Престиж', '/шт', '2026-11-28 10:29:20', '2026-11-28 10:29:20', NULL, NULL),
(65, 1, 2, '34629', 'Пряники 300 г Своя лінія Запoрiзькi м/уп', 'https://www.atbmarket.com/product/praniki-300-g-svoa-linia-zaporizki-mup', 'https://src.zakaz.atbmarket.com/cache/photos/69473/catalog_list_69473.png', 'Своя Лінія', '/шт', '2026-11-28 10:29:20', '2026-11-28 10:29:20', NULL, NULL),
(66, 1, 2, '33949', 'Печиво 200 г Yarych Матусине затяжне м/уп', 'https://www.atbmarket.com/product/pecivo-200-g-yarych-matusine-zatazne-mup', 'https://src.zakaz.atbmarket.com/cache/photos/67565/catalog_list_67565.jpg', 'Yarych', '/шт', '2026-11-28 10:29:20', '2026-11-28 10:29:20', NULL, NULL),
(67, 1, 2, '33921', 'Пряники 300 г Delicia Баварські заварні к/уп', 'https://www.atbmarket.com/product/praniki-300-g-delicia-bavarski-zavarni-kup', 'https://src.zakaz.atbmarket.com/cache/photos/67537/catalog_list_67537.jpg', 'Delicia', '/шт', '2026-11-28 10:29:20', '2026-11-28 10:29:20', NULL, NULL),
(68, 1, 2, '33909', 'Печиво 300 г Delicia Деліція здобне зі смаком вишні к/уп', 'https://www.atbmarket.com/product/pecivo-300-g-delicia-delicia-zdobne-zi-smakom-visni-kup', 'https://src.zakaz.atbmarket.com/cache/photos/67525/catalog_list_67525.jpg', 'Delicia', '/шт', '2026-11-28 10:29:20', '2026-11-28 10:29:20', NULL, NULL),
(69, 1, 2, '11933', 'Пeчивo 100 г Кoнті Супeр-Кoнтiк сeндвiч з начинкoю зi смакoм мoлoка', 'https://www.atbmarket.com/product/pecivo-100-g-konti-super-kontik-sendvic-z-nacinkou-zi-smakom-moloka', 'https://src.zakaz.atbmarket.com/cache/photos/31655/catalog_list_31655.jpg', 'Конті', '/шт', '2026-11-28 10:29:20', '2026-11-28 10:29:20', NULL, NULL),
(70, 1, 2, '23941', 'Печиво 110 г Oрео з какао та кремовою начинкою ванільного смаку м/уп', 'https://www.atbmarket.com/product/pecivo-110-g-oreo-z-kakao-ta-kremovou-nacinkou-vanilnogo-smaku-mup', 'https://src.zakaz.atbmarket.com/cache/photos/29837/catalog_list_29837.jpg', 'Oreo', '/шт', '2026-11-28 10:29:20', '2026-11-28 10:29:20', NULL, NULL),
(71, 1, 2, '16953', 'Печиво 270 г Житомирські ласощі Марія затяжне', 'https://www.atbmarket.com/product/pecivo-270-g-zitomirski-lasosi-maria-zatazne', 'https://src.zakaz.atbmarket.com/cache/photos/22637/catalog_list_22637.jpg', 'ZHYTOMYR LASOSHCHI', '/шт', '2026-11-28 10:29:20', '2026-11-28 10:29:20', NULL, NULL),
(72, 1, 2, '8479', 'Печиво 135 г Рошен Lovita здобне с желейною начинкою зі смаком апельсину м/уп', 'https://www.atbmarket.com/product/pecivo-135-g-rosen-karolina-zdobne-s-zelejnou-nacinkou-zi-smakom-apelsinu', 'https://src.zakaz.atbmarket.com/cache/photos/7727/catalog_list_7727.jpg', 'Roshen', '/шт', '2026-11-28 10:29:20', '2026-11-28 10:29:20', NULL, NULL),
(73, 1, 2, '8478', 'Печиво 135 г Рошен Lovita здобне с желейною начинкою зі смаком малини м/уп', 'https://www.atbmarket.com/product/pecivo-135-g-rosen-karolina-zdobne-s-zelejnou-nacinkou-zi-smakom-malini', 'https://src.zakaz.atbmarket.com/cache/photos/7726/catalog_list_7726.jpg', 'Roshen', '/шт', '2026-11-28 10:29:21', '2026-11-28 10:29:21', NULL, NULL),
(74, 1, 2, '3047', 'Печиво цукрове 270г Конти Артемон глазуроване', 'https://www.atbmarket.com/product/pecivo-cukrove-270g-konti-artemon-glazurovane', 'https://src.zakaz.atbmarket.com/cache/photos/3441/catalog_list_3441.jpg', 'Конті', '/шт', '2026-11-28 10:29:21', '2026-11-28 10:29:21', NULL, NULL),
(75, 1, 2, '33917', 'Печиво 400 г Delicia Шале цукрове з глазур\'ю к/уп', 'https://www.atbmarket.com/product/pecivo-400-g-delicia-sale-cukrove-z-glazuru-kup', 'https://src.zakaz.atbmarket.com/cache/photos/67533/catalog_list_67533.jpg', 'Delicia', '/шт', '2026-11-28 10:29:21', '2026-11-28 10:29:21', NULL, NULL),
(76, 1, 2, '40579', 'Печиво 260 г Lazzaroni злакове м/уп Італія', 'https://www.atbmarket.com/product/pecivo-260-g-lazzaroni-zlakove-mup-italia', 'https://src.zakaz.atbmarket.com/cache/photos/89599/catalog_list_89599.jpg', 'Lazzaroni', '/шт', '2026-11-30 08:10:41', '2026-11-30 08:10:41', NULL, NULL),
(77, 1, 179, '35771', 'Яйце куряче 10 шт Своя лінія 1 категорія фас', 'https://www.atbmarket.com/product/ajce-kurace-10-st-svoa-linia-1-kategoria-fas', 'https://src.zakaz.atbmarket.com/cache/photos/72941/catalog_product_gal_mob_72941.jpg', 'Своя Лінія', '/шт', '2026-11-30 11:39:52', '2026-12-09 08:39:59', 'yaitsia-vid-dobroi-kurky-svizhist-s1-833420', 'яиця-курячі-7-10-шт-с2-1617347'),
(78, 1, 2, '23943', 'Печиво 176 г Oрео з какао та кремовою начинкою ванільного смаку м/уп', 'https://www.atbmarket.com/product/pecivo-176-g-oreo-z-kakao-ta-kremovou-nacinkou-vanilnogo-smaku-mup', 'https://src.zakaz.atbmarket.com/cache/photos/29795/catalog_list_29795.jpg', 'Oreo', '/шт', '2026-12-02 10:50:49', '2026-12-02 10:50:49', NULL, NULL),
(79, 1, 179, '20663', 'Масло 180 г Молокія солодковершкове Экстра 82%', 'https://www.atbmarket.com/product/maslo-180-g-molokia-solodkoverskove-ekstra-82', 'https://src.zakaz.atbmarket.com/cache/photos/99803/catalog_product_gal_mob_99803.jpg', 'Молокія', '/шт', '2026-12-02 12:53:52', '2026-12-09 08:43:16', 'maslo-solodkovershkove-premiia-ekstra-82-1044974', 'масло-burynko-180-г-82-солодковершкове-1720997'),
(80, 1, 179, '224', 'Крупа 1 кг Розумний вибір гречана', 'https://www.atbmarket.com/product/krupa-1-kg-rozumnij-vibir-grecana', 'https://src.zakaz.atbmarket.com/cache/photos/173/catalog_product_gal_mob_173.jpg', 'Розумний вибір', '/шт', '2026-12-02 14:14:30', '2026-12-09 08:44:08', 'krupa-grechana-premiia-iadrytsia-shvydkorozvariuvana-343667', 'крупа-гречана-ваг-за-100-гр-39412'),
(81, 1, 179, '6524', 'Крупа 1 кг Розумний вибір рис подрібнений', 'https://www.atbmarket.com/product/krupa-1-kg-rozumnij-vibir-ris-podribnenij', 'https://src.zakaz.atbmarket.com/cache/photos/5263/catalog_product_gal_mob_5263.jpg', 'Розумний вибір', '/шт', '2026-12-03 09:16:49', '2026-12-09 08:40:37', 'rys-povna-chasha-kruglyi-961212', 'крупа-комірка-рис-1-кг-круглозернистии-1725086'),
(82, 1, 179, '1681', 'Крупа 0,5 кг Trapeza вівсяна плющена', 'https://www.atbmarket.com/product/krupa-05-kg-trapeza-vivsana-plusena', 'https://src.zakaz.atbmarket.com/cache/photos/81067/catalog_product_gal_mob_81067.png', 'Trapeza', '/шт', '2026-12-03 09:31:21', '2026-12-09 08:40:49', 'krupa-vivsiana-skvyrianka-pliushchena-667744', 'пластівці-єврогруп-500-г-пак-вівсяні-дрібного-помолу-1671039'),
(83, 1, 179, '15031', 'Цукор 1 кг', 'https://www.atbmarket.com/product/cukor-1-kg-fasovanij-pisok', 'https://src.zakaz.atbmarket.com/cache/photos/81069/catalog_product_gal_mob_81069.jpg', 'Розумний вибір', '/шт', '2026-12-03 09:34:55', '2026-12-03 09:34:55', 'tsukor-povna-chasha-bilyi-krystalichnyi-961206', 'цукор-diamant-1-кг-паперовии-пакет-1725277'),
(84, 1, 179, '32459', 'Хліб 0,5 кг Кулиничі Гетьманський нарізаний пш п/ет', 'https://www.atbmarket.com/product/hlib-05-kg-kulinici-getmanskij-narizanij-ps-pet', 'https://src.zakaz.atbmarket.com/cache/photos/62147/catalog_product_gal_mob_62147.jpg', 'Кулиничі', '/шт', '2026-12-03 09:39:13', '2026-12-09 08:41:05', 'khlib-formula-smaku-z-vysivkamy-narizanyi-961816', 'хліб-нд-домашніи-вґ-500-г-упак-наріз-1157974'),
(85, 1, 179, '927', 'Мак.вир. 1 кг Розумний вибір Мушля', 'https://www.atbmarket.com/product/makvir-1-kg-rozumnij-vibir-musla', 'https://src.zakaz.atbmarket.com/cache/photos/70241/catalog_product_gal_mob_70241.jpg', 'Розумний вибір', '/шт', '2026-12-03 09:41:48', '2026-12-09 08:41:13', 'vyroby-makaronni-povna-chasha-mushli-971900', 'макарони-киів-мікс-1кг-спіральки-839790'),
(86, 1, 179, '38', 'Картопля', 'https://www.atbmarket.com/product/kartopla-1-gat', 'https://src.zakaz.atbmarket.com/cache/photos/27/catalog_product_gal_mob_27.png', 'Україна', '/кг', '2026-12-03 09:45:30', '2026-12-09 08:41:24', 'kartoplia-bila-531296', 'картопля-украіна-львів-вагова-за-100-гр-28063'),
(87, 1, 179, '15097', 'Банан', 'https://www.atbmarket.com/product/banan-1-gat', 'https://src.zakaz.atbmarket.com/cache/photos/18797/catalog_product_gal_mob_18797.jpg', 'Еквадор', '/кг', '2026-12-03 10:01:38', '2026-12-09 08:43:36', 'banan-32485', 'банан-ваговии-кавендіш-за-100-гр-10528');

-- --------------------------------------------------------

--
-- Table structure for table `providers`
--

CREATE TABLE `providers` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `website` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `providers`
--

INSERT INTO `providers` (`id`, `name`, `slug`, `website`, `created_at`, `updated_at`) VALUES
(1, 'ATB', 'atb', 'https://www.atbmarket.com', '2026-11-28 09:49:09', '2026-11-28 09:49:09'),
(2, 'Сільпо', 'silpo', 'https://silpo.ua', '2026-11-30 11:00:41', '2026-11-30 11:00:41'),
(3, 'Таврия', 'tavriav', 'https://www.tavriav.ua/', '2026-12-06 10:35:05', '2026-12-06 10:35:12');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('DYSvzrNFr6a0URCzvHmP2PzXcFNH1NCAXpnHh0f1', 1, '172.31.0.1', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiJNR2ZhOGVUZmxvWlhmck90bld3MUl2MDZneU5oQkx0OHBoWE9OTGI1IiwiZmlsYW1lbnQiOnsibm90aWZpY2F0aW9ucyI6eyJtYWlsYm94IjoiUkpWdmpWZFdOM00yRlRPcmx5N1hBWUdja1pDREk4aFU2N2xkYjFaQSJ9LCJ0YWJsZXMiOnsiMWNjZmU3YWU5MDlhZGUxZjNmZWQyMTY5ZTJlYjJmZTgxNWEyMDhjOGNlOTAwMTkxMzZlMjQ1NWQwYTM1NjZlNSI6eyJjb2x1bW5zIjpbeyJ0eXBlIjoiY29sdW1uIiwibmFtZSI6InByb3ZpZGVyLm5hbWUiLCJsYWJlbCI6Ilx1MDQxY1x1MDQzMFx1MDQzM1x1MDQzMFx1MDQzN1x1MDQzOFx1MDQzZCIsImlzSGlkZGVuIjpmYWxzZSwiaXNUb2dnbGVkIjp0cnVlLCJpc1RvZ2dsZWFibGUiOmZhbHNlLCJpc1RvZ2dsZWRIaWRkZW5CeURlZmF1bHQiOm51bGx9LHsidHlwZSI6ImNvbHVtbiIsIm5hbWUiOiJjYXRlZ29yeS5uYW1lIiwibGFiZWwiOiJcdTA0MWFcdTA0MzBcdTA0NDJcdTA0MzVcdTA0MzNcdTA0M2VcdTA0NDBcdTA0MzhcdTA0NGYiLCJpc0hpZGRlbiI6ZmFsc2UsImlzVG9nZ2xlZCI6dHJ1ZSwiaXNUb2dnbGVhYmxlIjpmYWxzZSwiaXNUb2dnbGVkSGlkZGVuQnlEZWZhdWx0IjpudWxsfSx7InR5cGUiOiJjb2x1bW4iLCJuYW1lIjoiZXh0ZXJuYWxfaWQiLCJsYWJlbCI6IklEIiwiaXNIaWRkZW4iOmZhbHNlLCJpc1RvZ2dsZWQiOnRydWUsImlzVG9nZ2xlYWJsZSI6ZmFsc2UsImlzVG9nZ2xlZEhpZGRlbkJ5RGVmYXVsdCI6bnVsbH0seyJ0eXBlIjoiY29sdW1uIiwibmFtZSI6Im5hbWUiLCJsYWJlbCI6Ilx1MDQxZFx1MDQzMFx1MDQzN1x1MDQzMlx1MDQzMFx1MDQzZFx1MDQzOFx1MDQzNSIsImlzSGlkZGVuIjpmYWxzZSwiaXNUb2dnbGVkIjp0cnVlLCJpc1RvZ2dsZWFibGUiOmZhbHNlLCJpc1RvZ2dsZWRIaWRkZW5CeURlZmF1bHQiOm51bGx9LHsidHlwZSI6ImNvbHVtbiIsIm5hbWUiOiJicmFuZCIsImxhYmVsIjoiXHUwNDExXHUwNDQwXHUwNDM1XHUwNDNkXHUwNDM0IiwiaXNIaWRkZW4iOmZhbHNlLCJpc1RvZ2dsZWQiOnRydWUsImlzVG9nZ2xlYWJsZSI6ZmFsc2UsImlzVG9nZ2xlZEhpZGRlbkJ5RGVmYXVsdCI6bnVsbH0seyJ0eXBlIjoiY29sdW1uIiwibmFtZSI6InVuaXQiLCJsYWJlbCI6Ilx1MDQyMFx1MDQzMFx1MDQzN1x1MDQzY1x1MDQzNVx1MDQ0MCIsImlzSGlkZGVuIjpmYWxzZSwiaXNUb2dnbGVkIjp0cnVlLCJpc1RvZ2dsZWFibGUiOmZhbHNlLCJpc1RvZ2dsZWRIaWRkZW5CeURlZmF1bHQiOm51bGx9LHsidHlwZSI6ImNvbHVtbiIsIm5hbWUiOiJjcmVhdGVkX2F0IiwibGFiZWwiOiJcdTA0MjFcdTA0M2VcdTA0MzdcdTA0MzRcdTA0MzBcdTA0M2QiLCJpc0hpZGRlbiI6ZmFsc2UsImlzVG9nZ2xlZCI6ZmFsc2UsImlzVG9nZ2xlYWJsZSI6dHJ1ZSwiaXNUb2dnbGVkSGlkZGVuQnlEZWZhdWx0Ijp0cnVlfSx7InR5cGUiOiJjb2x1bW4iLCJuYW1lIjoidXBkYXRlZF9hdCIsImxhYmVsIjoiXHUwNDFlXHUwNDMxXHUwNDNkXHUwNDNlXHUwNDMyXHUwNDNiXHUwNDUxXHUwNDNkIiwiaXNIaWRkZW4iOmZhbHNlLCJpc1RvZ2dsZWQiOmZhbHNlLCJpc1RvZ2dsZWFibGUiOnRydWUsImlzVG9nZ2xlZEhpZGRlbkJ5RGVmYXVsdCI6dHJ1ZX1dLCJwZXJfcGFnZSI6IjEwIn0sIjZhMTUzNzdiYjlkN2IwMWM3MjViZjU4MmVhMDU4NzQ0MGNmMmY5MzlkNmZhNmY3YzUzOTYzNDM0Mjc5ZWIxN2EiOnsiY29sdW1ucyI6W3sidHlwZSI6ImNvbHVtbiIsIm5hbWUiOiJuYW1lIiwibGFiZWwiOiJcdTA0MWRcdTA0MzBcdTA0MzdcdTA0MzJcdTA0MzBcdTA0M2RcdTA0MzhcdTA0MzUiLCJpc0hpZGRlbiI6ZmFsc2UsImlzVG9nZ2xlZCI6dHJ1ZSwiaXNUb2dnbGVhYmxlIjpmYWxzZSwiaXNUb2dnbGVkSGlkZGVuQnlEZWZhdWx0IjpudWxsfSx7InR5cGUiOiJjb2x1bW4iLCJuYW1lIjoic2x1ZyIsImxhYmVsIjoiXHUwNDFhXHUwNDNlXHUwNDM0IiwiaXNIaWRkZW4iOmZhbHNlLCJpc1RvZ2dsZWQiOnRydWUsImlzVG9nZ2xlYWJsZSI6ZmFsc2UsImlzVG9nZ2xlZEhpZGRlbkJ5RGVmYXVsdCI6bnVsbH0seyJ0eXBlIjoiY29sdW1uIiwibmFtZSI6IndlYnNpdGUiLCJsYWJlbCI6Ilx1MDQyMVx1MDQzMFx1MDQzOVx1MDQ0MiIsImlzSGlkZGVuIjpmYWxzZSwiaXNUb2dnbGVkIjp0cnVlLCJpc1RvZ2dsZWFibGUiOmZhbHNlLCJpc1RvZ2dsZWRIaWRkZW5CeURlZmF1bHQiOm51bGx9LHsidHlwZSI6ImNvbHVtbiIsIm5hbWUiOiJjcmVhdGVkX2F0IiwibGFiZWwiOiJDcmVhdGVkIGF0IiwiaXNIaWRkZW4iOmZhbHNlLCJpc1RvZ2dsZWQiOmZhbHNlLCJpc1RvZ2dsZWFibGUiOnRydWUsImlzVG9nZ2xlZEhpZGRlbkJ5RGVmYXVsdCI6dHJ1ZX0seyJ0eXBlIjoiY29sdW1uIiwibmFtZSI6InVwZGF0ZWRfYXQiLCJsYWJlbCI6IlVwZGF0ZWQgYXQiLCJpc0hpZGRlbiI6ZmFsc2UsImlzVG9nZ2xlZCI6ZmFsc2UsImlzVG9nZ2xlYWJsZSI6dHJ1ZSwiaXNUb2dnbGVkSGlkZGVuQnlEZWZhdWx0Ijp0cnVlfV19LCIyNzY0ODNlYWE2MDI4ZTE0NmEzMjI0YmRlMTgxNDYxZmM3MTNjNTUxZmRjYjhjODQ2ZjFmOGJhNmU0NjA5ZTk4Ijp7ImNvbHVtbnMiOlt7InR5cGUiOiJjb2x1bW4iLCJuYW1lIjoibmFtZSIsImxhYmVsIjoiXHUwNDE4XHUwNDNjXHUwNDRmIiwiaXNIaWRkZW4iOmZhbHNlLCJpc1RvZ2dsZWQiOnRydWUsImlzVG9nZ2xlYWJsZSI6ZmFsc2UsImlzVG9nZ2xlZEhpZGRlbkJ5RGVmYXVsdCI6bnVsbH0seyJ0eXBlIjoiY29sdW1uIiwibmFtZSI6ImVtYWlsIiwibGFiZWwiOiJcdTA0MWJcdTA0M2VcdTA0MzNcdTA0MzhcdTA0M2QiLCJpc0hpZGRlbiI6ZmFsc2UsImlzVG9nZ2xlZCI6dHJ1ZSwiaXNUb2dnbGVhYmxlIjpmYWxzZSwiaXNUb2dnbGVkSGlkZGVuQnlEZWZhdWx0IjpudWxsfSx7InR5cGUiOiJjb2x1bW4iLCJuYW1lIjoiY3JlYXRlZF9hdCIsImxhYmVsIjoiXHUwNDIxXHUwNDNlXHUwNDM3XHUwNDM0XHUwNDMwXHUwNDNkIiwiaXNIaWRkZW4iOmZhbHNlLCJpc1RvZ2dsZWQiOnRydWUsImlzVG9nZ2xlYWJsZSI6ZmFsc2UsImlzVG9nZ2xlZEhpZGRlbkJ5RGVmYXVsdCI6bnVsbH1dfX19LCJfcHJldmlvdXMiOnsidXJsIjoiaHR0cDpcL1wvZm9vZF9wcmljZXNfYXBwLmQyLmxvY2FsXC9hZG1pblwvcHJvZHVjdHM/ZmlsdGVycyU1QmNhdGVnb3J5X2lkJTVEJTVCdmFsdWUlNUQ9MTc5Iiwicm91dGUiOiJmaWxhbWVudC5hZG1pbi5yZXNvdXJjZXMucHJvZHVjdHMuaW5kZXgifSwiX2ZsYXNoIjp7Im9sZCI6W10sIm5ldyI6W119LCJ1cmwiOltdLCJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI6MSwicGFzc3dvcmRfaGFzaF93ZWIiOiI0NmU5ZmE4OTg2OTBlZGJkMjBkNmQwZjlmZDNjMjRiMTE4NWNhMTc5ZmMwYjI0MGUxMjZmNTc3OWFlMThjZTExIn0=', 1796811896),
('MPT8NcohGYgLYusomZ7DmnYw9sb6bH6VWU4riMAq', NULL, '172.31.0.1', 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/159.0.0.0 Safari/537.36', 'eyJfdG9rZW4iOiI5SDJuSTVYVmRycVJBcEdnSWtURnEzNXo4VFo4aGJ3NjUwUWtLM3lXIiwiZmlsYW1lbnQiOnsibm90aWZpY2F0aW9ucyI6eyJtYWlsYm94IjoiMTYxMTExMDU4ZTk2MTFkZmU3MGIxOGQzOTg4NmRiMGUxMjYzYTNmNzBiNzY3YTZmMDRlYjMyYzQ4MzNkZWU3YyJ9fSwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cL2Zvb2RfcHJpY2VzX2FwcC5kMi5sb2NhbFwvcHJvZHVjdHNcLzg2XC9oaXN0b3J5XC90YXZyaWF2Iiwicm91dGUiOiJwcm9kdWN0cy5oaXN0b3J5In0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfX0=', 1796899890);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'alex85', 'alex85', NULL, '$2y$12$.dzAj7bQ3Poyb0ibplMFfePv1YC7fsy/KflQj7.FMu0Vc05Y87hou', NULL, '2026-12-09 07:56:28', '2026-12-09 07:56:28');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Indexes for table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `categories_provider_id_slug_unique` (`provider_id`,`slug`),
  ADD KEY `categories_parent_id_foreign` (`parent_id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`),
  ADD KEY `failed_jobs_connection_queue_failed_at_index` (`connection`,`queue`,`failed_at`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `prices`
--
ALTER TABLE `prices`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `prices_product_provider_recorded_on_unique` (`product_id`,`provider_id`,`recorded_on`),
  ADD KEY `prices_recorded_on_index` (`recorded_on`),
  ADD KEY `prices_provider_id_foreign` (`provider_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `products_provider_id_external_id_unique` (`provider_id`,`external_id`),
  ADD KEY `products_category_id_foreign` (`category_id`),
  ADD KEY `products_silpo_id_index` (`silpo_url`);

--
-- Indexes for table `providers`
--
ALTER TABLE `providers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `providers_slug_unique` (`slug`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=180;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `prices`
--
ALTER TABLE `prices`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=988;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=88;

--
-- AUTO_INCREMENT for table `providers`
--
ALTER TABLE `providers`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `categories`
--
ALTER TABLE `categories`
  ADD CONSTRAINT `categories_parent_id_foreign` FOREIGN KEY (`parent_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `categories_provider_id_foreign` FOREIGN KEY (`provider_id`) REFERENCES `providers` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `prices`
--
ALTER TABLE `prices`
  ADD CONSTRAINT `prices_product_id_foreign` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `prices_provider_id_foreign` FOREIGN KEY (`provider_id`) REFERENCES `providers` (`id`);

--
-- Constraints for table `products`
--
ALTER TABLE `products`
  ADD CONSTRAINT `products_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `products_provider_id_foreign` FOREIGN KEY (`provider_id`) REFERENCES `providers` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
