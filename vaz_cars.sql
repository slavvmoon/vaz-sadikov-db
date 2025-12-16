-- phpMyAdmin SQL Dump
-- version 5.1.1
-- https://www.phpmyadmin.net/
--
-- Хост: 127.0.0.1:3306
-- Время создания: Дек 16 2025 г., 18:55
-- Версия сервера: 8.0.24
-- Версия PHP: 7.1.33

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- База данных: `vaz_cars`
--

-- --------------------------------------------------------

--
-- Структура таблицы `cars`
--

CREATE TABLE `cars` (
  `id` int NOT NULL,
  `model_key` varchar(50) NOT NULL,
  `name` varchar(100) NOT NULL,
  `production_date` varchar(100) DEFAULT NULL,
  `image_path` varchar(255) DEFAULT NULL,
  `engine` varchar(100) DEFAULT NULL,
  `transmission` varchar(100) DEFAULT NULL,
  `drive_type` varchar(50) DEFAULT NULL,
  `max_speed` varchar(50) DEFAULT NULL,
  `sold_count` varchar(50) DEFAULT NULL,
  `release_period` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `cars`
--

INSERT INTO `cars` (`id`, `model_key`, `name`, `production_date`, `image_path`, `engine`, `transmission`, `drive_type`, `max_speed`, `sold_count`, `release_period`) VALUES
(1, 'ваз-2101', 'ВАЗ-2101', '19 апреля 1970г.', 'img/ваз-2101.jpg', '1.2л, 77 л.с.', '4-ступенчатая МКПП', 'Задний', '142 км/ч', '4.8 млн', 'с 1970 по 1988гг.'),
(2, 'ваз-2102', 'ВАЗ-2102', '21 сентября 1971г.', 'img/ваз-2102.jpg', '1.2л, 77 л.с.', '4-ступенчатая МКПП', 'Задний', '140 км/ч', '666 тыс.', 'с 1971 по 1986гг.'),
(3, 'ваз-2103', 'ВАЗ-2103', '1 сентября 1972г.', 'img/ваз-2103.jpg', '1.5л, 85 л.с.', '4-ступенчатая МКПП', 'Задний', '152 км/ч', '1.3 млн', 'с 1972 по 1984гг.'),
(4, 'ваз-2104', 'ВАЗ-2104', '2 июля 1984г.', 'img/ваз-2104.jpg', '1.3л, 80 л.с.', '4-ступенчатая МКПП', 'Задний', '145 км/ч', '1.1 млн', 'с 1984 по 2012гг.'),
(5, 'ваз-2105', 'ВАЗ-2105', '14 мая 1980г.', 'img/ваз-2105.jpg', '1.3л, 80 л.с.', '4-ступенчатая МКПП', 'Задний', '145 км/ч', '2.1 млн', 'с 1980 по 2010гг.'),
(6, 'ваз-2106', 'ВАЗ-2106', '21 февраля 1976г.', 'img/ваз-2106.jpg', '1.6л, 85 л.с.', '4-ступенчатая МКПП', 'Задний', '152 км/ч', '4.3 млн', 'с 1976 по 2006гг.'),
(7, 'ваз-2107', 'ВАЗ-2107', '11 марта 1982г.', 'img/ваз-2107.jpg', '1.5л, 85 л.с.', '4-ступенчатая МКПП', 'Задний', '150 км/ч', '2.8 млн', 'с 1982 по 2014гг.'),
(8, 'ваз-2108', 'ВАЗ-2108', '22 декабря 1984г.', 'img/ваз-2108.jpg', '1.3л, 80 л.с.', '5-ступенчатая МКПП', 'Передний', '155 км/ч', '980 тыс.', 'с 1984 по 2004гг.'),
(9, 'ваз-2109', 'ВАЗ-2109', '1987 год', 'img/ваз-2109.jpg', '1.3л, 80 л.с.', '5-ступенчатая МКПП', 'Передний', '155 км/ч', '1.2 млн', 'с 1987 по 2004гг.'),
(10, 'ваз-2110', 'ВАЗ-2110', '27 июня 1995 год', 'img/ваз-2110.jpg', '1.5л, 92 л.с.', '5-ступенчатая МКПП', 'Передний', '165 км/ч', '890 тыс.', 'с 1995 по 2007гг.');

--
-- Индексы сохранённых таблиц
--

--
-- Индексы таблицы `cars`
--
ALTER TABLE `cars`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `model_key` (`model_key`);

--
-- AUTO_INCREMENT для сохранённых таблиц
--

--
-- AUTO_INCREMENT для таблицы `cars`
--
ALTER TABLE `cars`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
