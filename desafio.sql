SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";

--
-- Banco de dados: `desafio`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `BUILDING`
--

CREATE TABLE `BUILDING` (
  `id` int NOT NULL,
  `name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `BUILDING`
--

INSERT INTO `BUILDING` (`id`, `name`) VALUES
(1, 'Prédio Principal'),
(2, 'Prédio de Ciências'),
(3, 'Ginásio de Esportes'),
(4, 'Laboratórios');

-- --------------------------------------------------------

--
-- Estrutura para tabela `CLASS`
--

CREATE TABLE `CLASS` (
  `id` int NOT NULL,
  `subject_id` int NOT NULL,
  `year` int NOT NULL,
  `semester` int NOT NULL,
  `code` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `CLASS`
--

INSERT INTO `CLASS` (`id`, `subject_id`, `year`, `semester`, `code`) VALUES
(1, 1, 2024, 1, 'MAT101-A'),
(2, 1, 2024, 1, 'MAT101-B'),
(3, 4, 2024, 1, 'HIS101-A'),
(4, 6, 2024, 1, 'CIE101-A'),
(5, 9, 2024, 1, 'LIT101-A'),
(6, 11, 2024, 1, 'EDF101-A'),
(7, 11, 2024, 1, 'EDF101-B'),
(8, 2, 2024, 2, 'MAT201-A'),
(9, 3, 2024, 2, 'MAT301-A'),
(10, 5, 2024, 2, 'HIS201-A'),
(11, 7, 2024, 2, 'CIE201-A'),
(12, 8, 2024, 2, 'CIE301-A'),
(13, 10, 2024, 2, 'LIT201-A');

-- --------------------------------------------------------

--
-- Estrutura para tabela `CLASS_SCHEDULE`
--

CREATE TABLE `CLASS_SCHEDULE` (
  `id` int NOT NULL,
  `class_id` int NOT NULL,
  `room_id` int NOT NULL,
  `day_of_week` int NOT NULL,
  `start_time` time NOT NULL,
  `end_time` time NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `CLASS_SCHEDULE`
--

INSERT INTO `CLASS_SCHEDULE` (`id`, `class_id`, `room_id`, `day_of_week`, `start_time`, `end_time`) VALUES
(1, 1, 101, 2, '07:00:00', '08:00:00'),
(2, 1, 101, 2, '08:00:00', '09:00:00'),
(3, 3, 102, 2, '07:00:00', '08:00:00'),
(4, 4, 201, 2, '09:00:00', '10:00:00'),
(5, 6, 301, 2, '10:00:00', '11:00:00'),
(6, 8, 103, 2, '14:00:00', '15:00:00'),
(7, 11, 202, 2, '15:00:00', '16:00:00'),
(8, 2, 101, 3, '07:00:00', '08:00:00'),
(9, 2, 101, 3, '08:00:00', '09:00:00'),
(10, 5, 104, 3, '09:00:00', '10:00:00'),
(11, 7, 301, 3, '10:00:00', '11:00:00'),
(12, 9, 105, 3, '14:00:00', '15:00:00'),
(13, 12, 401, 3, '15:00:00', '16:00:00'),
(14, 1, 101, 4, '07:00:00', '08:00:00'),
(15, 3, 102, 4, '08:00:00', '09:00:00'),
(16, 4, 201, 4, '09:00:00', '10:00:00'),
(17, 6, 301, 4, '10:00:00', '11:00:00'),
(18, 10, 103, 4, '14:00:00', '15:00:00'),
(19, 13, 104, 4, '15:00:00', '16:00:00'),
(20, 2, 101, 5, '07:00:00', '08:00:00'),
(21, 5, 104, 5, '08:00:00', '09:00:00'),
(22, 7, 301, 5, '09:00:00', '10:00:00'),
(23, 8, 103, 5, '14:00:00', '15:00:00'),
(24, 11, 202, 5, '15:00:00', '16:00:00'),
(25, 12, 401, 5, '16:00:00', '17:00:00'),
(26, 9, 105, 6, '07:00:00', '08:00:00'),
(27, 10, 103, 6, '08:00:00', '09:00:00'),
(28, 11, 202, 6, '09:00:00', '10:00:00'),
(29, 13, 104, 6, '10:00:00', '11:00:00'),
(30, 6, 301, 6, '14:00:00', '15:00:00'),
(31, 7, 301, 6, '15:00:00', '16:00:00');

-- --------------------------------------------------------

--
-- Estrutura para tabela `DEPARTMENT`
--

CREATE TABLE `DEPARTMENT` (
  `id` int NOT NULL,
  `name` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `DEPARTMENT`
--

INSERT INTO `DEPARTMENT` (`id`, `name`) VALUES
(1, 'Matemática'),
(2, 'História'),
(3, 'Ciências'),
(4, 'Literatura'),
(5, 'Educação Física');

-- --------------------------------------------------------

--
-- Estrutura para tabela `PROFESSOR`
--

CREATE TABLE `PROFESSOR` (
  `id` int NOT NULL,
  `department_id` int NOT NULL,
  `title_id` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `PROFESSOR`
--

INSERT INTO `PROFESSOR` (`id`, `department_id`, `title_id`) VALUES
(1, 1, 3),
(2, 2, 2),
(3, 3, 1),
(4, 4, 2),
(5, 5, 1),
(6, 1, 1),
(7, 3, 2);

-- --------------------------------------------------------

--
-- Estrutura para tabela `ROOM`
--

CREATE TABLE `ROOM` (
  `id` int NOT NULL,
  `building_id` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `ROOM`
--

INSERT INTO `ROOM` (`id`, `building_id`) VALUES
(101, 1),
(102, 1),
(103, 1),
(104, 1),
(105, 1),
(201, 2),
(202, 2),
(203, 2),
(301, 3),
(401, 4),
(402, 4);

-- --------------------------------------------------------

--
-- Estrutura para tabela `SUBJECT`
--

CREATE TABLE `SUBJECT` (
  `id` int NOT NULL,
  `subject_id` varchar(10) NOT NULL,
  `code` varchar(20) NOT NULL,
  `name` varchar(100) NOT NULL,
  `taught_by` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `SUBJECT`
--

INSERT INTO `SUBJECT` (`id`, `subject_id`, `code`, `name`, `taught_by`) VALUES
(1, 'MAT001', 'MAT-101', 'Matemática Básica', 1),
(2, 'MAT002', 'MAT-201', 'Álgebra', 1),
(3, 'MAT003', 'MAT-301', 'Geometria', 6),
(4, 'HIS001', 'HIS-101', 'História do México', 2),
(5, 'HIS002', 'HIS-201', 'História Mundial', 2),
(6, 'CIE001', 'CIE-101', 'Ciências Naturais', 3),
(7, 'CIE002', 'CIE-201', 'Biologia', 3),
(8, 'CIE003', 'CIE-301', 'Química', 7),
(9, 'LIT001', 'LIT-101', 'Literatura Clássica', 4),
(10, 'LIT002', 'LIT-201', 'Literatura Moderna', 4),
(11, 'EDF001', 'EDF-101', 'Educação Física', 5);

-- --------------------------------------------------------

--
-- Estrutura para tabela `SUBJECT_PREREQUISITE`
--

CREATE TABLE `SUBJECT_PREREQUISITE` (
  `id` int NOT NULL,
  `subject_id` int NOT NULL,
  `prerequisited` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `SUBJECT_PREREQUISITE`
--

INSERT INTO `SUBJECT_PREREQUISITE` (`id`, `subject_id`, `prerequisited`) VALUES
(1, 2, 1),
(2, 3, 1),
(3, 5, 4),
(4, 7, 6),
(5, 8, 6),
(6, 10, 9);

-- --------------------------------------------------------

--
-- Estrutura para tabela `TITLE`
--

CREATE TABLE `TITLE` (
  `id` int NOT NULL,
  `name` varchar(50) NOT NULL,
  `has_prerequisite` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Despejando dados para a tabela `TITLE`
--

INSERT INTO `TITLE` (`id`, `name`, `has_prerequisite`) VALUES
(1, 'Professor', NULL),
(2, 'Professor Doutor', 1),
(3, 'Professor Titular', 2);

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `BUILDING`
--
ALTER TABLE `BUILDING`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `CLASS`
--
ALTER TABLE `CLASS`
  ADD PRIMARY KEY (`id`),
  ADD KEY `subject_id` (`subject_id`);

--
-- Índices de tabela `CLASS_SCHEDULE`
--
ALTER TABLE `CLASS_SCHEDULE`
  ADD PRIMARY KEY (`id`),
  ADD KEY `class_id` (`class_id`),
  ADD KEY `room_id` (`room_id`);

--
-- Índices de tabela `DEPARTMENT`
--
ALTER TABLE `DEPARTMENT`
  ADD PRIMARY KEY (`id`);

--
-- Índices de tabela `PROFESSOR`
--
ALTER TABLE `PROFESSOR`
  ADD PRIMARY KEY (`id`),
  ADD KEY `department_id` (`department_id`);

--
-- Índices de tabela `ROOM`
--
ALTER TABLE `ROOM`
  ADD PRIMARY KEY (`id`),
  ADD KEY `building_id` (`building_id`);

--
-- Índices de tabela `SUBJECT`
--
ALTER TABLE `SUBJECT`
  ADD PRIMARY KEY (`id`),
  ADD KEY `taught_by` (`taught_by`);

--
-- Índices de tabela `SUBJECT_PREREQUISITE`
--
ALTER TABLE `SUBJECT_PREREQUISITE`
  ADD PRIMARY KEY (`id`),
  ADD KEY `subject_id` (`subject_id`),
  ADD KEY `prerequisited` (`prerequisited`);

--
-- Índices de tabela `TITLE`
--
ALTER TABLE `TITLE`
  ADD PRIMARY KEY (`id`),
  ADD KEY `has_prerequisite` (`has_prerequisite`);

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `CLASS`
--
ALTER TABLE `CLASS`
  ADD CONSTRAINT `CLASS_ibfk_1` FOREIGN KEY (`subject_id`) REFERENCES `SUBJECT` (`id`);

--
-- Restrições para tabelas `CLASS_SCHEDULE`
--
ALTER TABLE `CLASS_SCHEDULE`
  ADD CONSTRAINT `CLASS_SCHEDULE_ibfk_1` FOREIGN KEY (`class_id`) REFERENCES `CLASS` (`id`),
  ADD CONSTRAINT `CLASS_SCHEDULE_ibfk_2` FOREIGN KEY (`room_id`) REFERENCES `ROOM` (`id`);

--
-- Restrições para tabelas `PROFESSOR`
--
ALTER TABLE `PROFESSOR`
  ADD CONSTRAINT `PROFESSOR_ibfk_1` FOREIGN KEY (`department_id`) REFERENCES `DEPARTMENT` (`id`);

--
-- Restrições para tabelas `ROOM`
--
ALTER TABLE `ROOM`
  ADD CONSTRAINT `ROOM_ibfk_1` FOREIGN KEY (`building_id`) REFERENCES `BUILDING` (`id`);

--
-- Restrições para tabelas `SUBJECT`
--
ALTER TABLE `SUBJECT`
  ADD CONSTRAINT `SUBJECT_ibfk_1` FOREIGN KEY (`taught_by`) REFERENCES `PROFESSOR` (`id`);

--
-- Restrições para tabelas `SUBJECT_PREREQUISITE`
--
ALTER TABLE `SUBJECT_PREREQUISITE`
  ADD CONSTRAINT `SUBJECT_PREREQUISITE_ibfk_1` FOREIGN KEY (`subject_id`) REFERENCES `SUBJECT` (`id`),
  ADD CONSTRAINT `SUBJECT_PREREQUISITE_ibfk_2` FOREIGN KEY (`prerequisited`) REFERENCES `SUBJECT` (`id`);

--
-- Restrições para tabelas `TITLE`
--
ALTER TABLE `TITLE`
  ADD CONSTRAINT `TITLE_ibfk_1` FOREIGN KEY (`has_prerequisite`) REFERENCES `TITLE` (`id`);
COMMIT;
