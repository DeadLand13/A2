-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 10/12/2025 às 01:06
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
-- Banco de dados: `banco2`
--

-- --------------------------------------------------------

--
-- Estrutura para tabela `lancamento`
--

CREATE TABLE `lancamento` (
  `valor` float NOT NULL,
  `codigo` int(11) NOT NULL,
  `tipo` int(11) NOT NULL,
  `descricao` text NOT NULL,
  `data` date NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `lancamento`
--

INSERT INTO `lancamento` (`valor`, `codigo`, `tipo`, `descricao`, `data`) VALUES
(10000, 1, 0, 'Salário Outubro/2025', '2025-11-11'),
(487.45, 2, 1, 'Supermercado', '2025-11-11'),
(123, 3, 1, 'teste', '2025-11-11'),
(160, 4, 1, 'Ingresso para show do Alok', '2025-11-11');

-- --------------------------------------------------------

--
-- Estrutura para tabela `titulo`
--

CREATE TABLE `titulo` (
  `idtitulo` int(11) NOT NULL,
  `categoria` varchar(100) NOT NULL,
  `descricao` varchar(100) NOT NULL,
  `vencimento` date NOT NULL,
  `valor` float NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Despejando dados para a tabela `titulo`
--

INSERT INTO `titulo` (`idtitulo`, `categoria`, `descricao`, `vencimento`, `valor`) VALUES
(2, 'Educação', 'hzsdfgh', '2025-12-09', 500);

--
-- Índices para tabelas despejadas
--

--
-- Índices de tabela `lancamento`
--
ALTER TABLE `lancamento`
  ADD PRIMARY KEY (`codigo`);

--
-- Índices de tabela `titulo`
--
ALTER TABLE `titulo`
  ADD PRIMARY KEY (`idtitulo`);

--
-- AUTO_INCREMENT para tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `lancamento`
--
ALTER TABLE `lancamento`
  MODIFY `codigo` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT de tabela `titulo`
--
ALTER TABLE `titulo`
  MODIFY `idtitulo` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
