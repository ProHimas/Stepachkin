-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Хост: 127.0.0.1:3307
-- Время создания: Дек 17 2026 г., 17:44
-- Версия сервера: 8.4.6
-- Версия PHP: 8.4.13

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- База данных: `up7_hr`
--

-- --------------------------------------------------------

--
-- Структура таблицы `document_request`
--

CREATE TABLE `document_request` (
  `document_request_id` int UNSIGNED NOT NULL,
  `employee_id` int UNSIGNED NOT NULL,
  `hr_officer_id` int UNSIGNED NOT NULL,
  `requested_on` date NOT NULL,
  `status` varchar(25) NOT NULL DEFAULT 'принят'
) ;

--
-- Дамп данных таблицы `document_request`
--

INSERT INTO `document_request` (`document_request_id`, `employee_id`, `hr_officer_id`, `requested_on`, `status`) VALUES
(1, 1, 1, '2027-01-11', 'принят'),
(2, 2, 2, '2027-01-12', 'исполнен'),
(3, 1, 3, '2027-01-14', 'отменён'),
(4, 3, 1, '2027-01-17', 'принят'),
(5, 4, 2, '2027-01-20', 'исполнен'),
(6, 2, 1, '2027-01-23', 'принят');

-- --------------------------------------------------------

--
-- Структура таблицы `document_type`
--

CREATE TABLE `document_type` (
  `document_type_id` int UNSIGNED NOT NULL,
  `type_name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `document_type`
--

INSERT INTO `document_type` (`document_type_id`, `type_name`) VALUES
(2, 'Выписка из приказа'),
(3, 'Копия договора'),
(1, 'Справка о работе');

-- --------------------------------------------------------

--
-- Структура таблицы `employee`
--

CREATE TABLE `employee` (
  `employee_id` int UNSIGNED NOT NULL,
  `personnel_no` varchar(14) NOT NULL,
  `display_name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `employee`
--

INSERT INTO `employee` (`employee_id`, `personnel_no`, `display_name`) VALUES
(1, 'U14-001', 'Сотрудник Е-01'),
(2, 'U14-002', 'Сотрудник Е-02'),
(3, 'U14-003', 'Сотрудник Е-03'),
(4, 'U14-004', 'Сотрудник Е-04'),
(5, 'U14-005', 'Сотрудник Е-05');

-- --------------------------------------------------------

--
-- Структура таблицы `employee_contact`
--

CREATE TABLE `employee_contact` (
  `employee_id` int UNSIGNED NOT NULL,
  `preferred_channel` varchar(40) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `employee_contact`
--

INSERT INTO `employee_contact` (`employee_id`, `preferred_channel`) VALUES
(1, 'лично'),
(2, 'внутренняя почта'),
(3, 'лично'),
(4, 'внутренняя почта'),
(5, 'лично');

-- --------------------------------------------------------

--
-- Структура таблицы `hr_officer`
--

CREATE TABLE `hr_officer` (
  `hr_officer_id` int UNSIGNED NOT NULL,
  `display_name` varchar(100) NOT NULL,
  `department_name` varchar(80) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Дамп данных таблицы `hr_officer`
--

INSERT INTO `hr_officer` (`hr_officer_id`, `display_name`, `department_name`) VALUES
(1, 'Кадровик К-01', 'Оформление'),
(2, 'Кадровик К-02', 'Архив'),
(3, 'Кадровик К-03', 'Кадровый учёт');

-- --------------------------------------------------------

--
-- Структура таблицы `request_document`
--

CREATE TABLE `request_document` (
  `document_request_id` int UNSIGNED NOT NULL,
  `document_type_id` int UNSIGNED NOT NULL,
  `page_count` smallint UNSIGNED NOT NULL
) ;

--
-- Дамп данных таблицы `request_document`
--

INSERT INTO `request_document` (`document_request_id`, `document_type_id`, `page_count`) VALUES
(1, 1, 2),
(1, 2, 1),
(2, 2, 3),
(2, 3, 5),
(3, 1, 2),
(4, 3, 4),
(5, 2, 2),
(6, 1, 1);

-- --------------------------------------------------------

--
-- Дублирующая структура для представления `v_work_queue`
-- (См. Ниже фактическое представление)
--
CREATE TABLE `v_work_queue` (
`document_request_id` int unsigned
,`requested_on` date
,`status` varchar(25)
,`subject_name` varchar(100)
,`staff_name` varchar(100)
);

--
-- Индексы сохранённых таблиц
--

--
-- Индексы таблицы `document_request`
--
ALTER TABLE `document_request`
  ADD PRIMARY KEY (`document_request_id`),
  ADD KEY `fk_14_subject` (`employee_id`),
  ADD KEY `fk_14_staff` (`hr_officer_id`);

--
-- Индексы таблицы `document_type`
--
ALTER TABLE `document_type`
  ADD PRIMARY KEY (`document_type_id`),
  ADD UNIQUE KEY `uq_14_item` (`type_name`);

--
-- Индексы таблицы `employee`
--
ALTER TABLE `employee`
  ADD PRIMARY KEY (`employee_id`),
  ADD UNIQUE KEY `uq_14_code` (`personnel_no`);

--
-- Индексы таблицы `employee_contact`
--
ALTER TABLE `employee_contact`
  ADD PRIMARY KEY (`employee_id`);

--
-- Индексы таблицы `hr_officer`
--
ALTER TABLE `hr_officer`
  ADD PRIMARY KEY (`hr_officer_id`);

--
-- Индексы таблицы `request_document`
--
ALTER TABLE `request_document`
  ADD PRIMARY KEY (`document_request_id`,`document_type_id`),
  ADD KEY `fk_14_catalog` (`document_type_id`);

--
-- AUTO_INCREMENT для сохранённых таблиц
--

--
-- AUTO_INCREMENT для таблицы `document_request`
--
ALTER TABLE `document_request`
  MODIFY `document_request_id` int UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `document_type`
--
ALTER TABLE `document_type`
  MODIFY `document_type_id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT для таблицы `employee`
--
ALTER TABLE `employee`
  MODIFY `employee_id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT для таблицы `hr_officer`
--
ALTER TABLE `hr_officer`
  MODIFY `hr_officer_id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

-- --------------------------------------------------------

--
-- Структура для представления `v_work_queue`
--
DROP TABLE IF EXISTS `v_work_queue`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY INVOKER VIEW `v_work_queue`  AS SELECT `a`.`document_request_id` AS `document_request_id`, `a`.`requested_on` AS `requested_on`, `a`.`status` AS `status`, `b`.`display_name` AS `subject_name`, `c`.`display_name` AS `staff_name` FROM ((`document_request` `a` join `employee` `b` on((`b`.`employee_id` = `a`.`employee_id`))) join `hr_officer` `c` on((`c`.`hr_officer_id` = `a`.`hr_officer_id`))) ;

--
-- Ограничения внешнего ключа сохраненных таблиц
--

--
-- Ограничения внешнего ключа таблицы `document_request`
--
ALTER TABLE `document_request`
  ADD CONSTRAINT `fk_14_staff` FOREIGN KEY (`hr_officer_id`) REFERENCES `hr_officer` (`hr_officer_id`),
  ADD CONSTRAINT `fk_14_subject` FOREIGN KEY (`employee_id`) REFERENCES `employee` (`employee_id`);

--
-- Ограничения внешнего ключа таблицы `employee_contact`
--
ALTER TABLE `employee_contact`
  ADD CONSTRAINT `fk_14_profile` FOREIGN KEY (`employee_id`) REFERENCES `employee` (`employee_id`);

--
-- Ограничения внешнего ключа таблицы `request_document`
--
ALTER TABLE `request_document`
  ADD CONSTRAINT `fk_14_catalog` FOREIGN KEY (`document_type_id`) REFERENCES `document_type` (`document_type_id`),
  ADD CONSTRAINT `fk_14_parent` FOREIGN KEY (`document_request_id`) REFERENCES `document_request` (`document_request_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
