-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 14/07/2026 às 01:24
-- Versão do servidor: 10.4.32-MariaDB
-- Versão do PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `turma2`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `aluno`
--

CREATE TABLE `aluno` (
  `ID` bigint(20) NOT NULL,
  `Nome` varchar(100) DEFAULT NULL,
  `Email` varchar(200) DEFAULT NULL,
  `CPF` bigint(20) DEFAULT NULL,
  `Telefone` varchar(20) DEFAULT NULL,
  `Endereco` varchar(255) DEFAULT NULL,
  `Data_Nascimento` date DEFAULT NULL,
  `Data_Ingresso` date DEFAULT NULL,
  `Status` varchar(20) DEFAULT NULL,
  `ID_Matricula` bigint(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `aluno`
--

INSERT INTO `aluno` (`ID`, `Nome`, `Email`, `CPF`, `Telefone`, `Endereco`, `Data_Nascimento`, `Data_Ingresso`, `Status`, `ID_Matricula`) VALUES
(1, 'João Silva', 'joao@email.com', 11122233344, '11-99999-0001', 'Rua A, 100', '2000-05-15', '2023-01-10', 'Ativo', 1),
(2, 'Maria Souza', 'maria@email.com', 98765432100, '1188888888', 'Rua B, 456', '1999-08-20', '2023-01-15', 'Ativo', 1),
(3, 'Pedro Costa', 'pedro@email.com', 11122233344, '1177777777', 'Rua C, 789', '2001-12-01', '2023-02-20', 'Inativo', 2),
(4, 'Ana Paula', 'ana@email.com', 44455566677, '1166666666', 'Rua D, 101', '2000-03-15', '2023-03-10', 'Ativo', 3),
(5, 'Carlos Lima', 'carlos@email.com', 77788899900, '1155555555', 'Rua E, 202', '1998-07-07', '2023-04-01', 'Ativo', NULL);

-- --------------------------------------------------------

--
-- Estrutura para tabela `matricula`
--

CREATE TABLE `matricula` (
  `ID_Matricula` bigint(20) NOT NULL,
  `Data_Matricula` date DEFAULT NULL,
  `Situacao` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `matricula`
--

INSERT INTO `matricula` (`ID_Matricula`, `Data_Matricula`, `Situacao`) VALUES
(1, '2023-01-15', 'Ativa'),
(2, '2023-02-20', 'Trancada'),
(3, '2023-03-10', 'Concluída'),
(4, '2023-03-02', 'Ativa'),
(5, '2023-03-15', 'Ativa');

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `aluno`
--
ALTER TABLE `aluno`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `FK_Aluno_Matricula` (`ID_Matricula`);

--
-- Índices de tabela `matricula`
--
ALTER TABLE `matricula`
  ADD PRIMARY KEY (`ID_Matricula`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `aluno`
--
ALTER TABLE `aluno`
  MODIFY `ID` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de tabela `matricula`
--
ALTER TABLE `matricula`
  MODIFY `ID_Matricula` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Restrições para tabelas despejadas
--

--
-- Restrições para tabelas `aluno`
--
ALTER TABLE `aluno`
  ADD CONSTRAINT `FK_Aluno_Matricula` FOREIGN KEY (`ID_Matricula`) REFERENCES `matricula` (`ID_Matricula`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
