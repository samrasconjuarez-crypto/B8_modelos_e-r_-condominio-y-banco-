-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 01-10-2025 a las 02:26:17
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `sistemadebanco`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `clientes`
--

CREATE TABLE `clientes` (
  `Docidcl` int(10) NOT NULL,
  `Numcll` int(15) NOT NULL,
  `ApeCli` varchar(50) NOT NULL,
  `CiudCli` varchar(50) NOT NULL,
  `CeluCli` int(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `clientes`
--

INSERT INTO `clientes` (`Docidcl`, `Numcll`, `ApeCli`, `CiudCli`, `CeluCli`) VALUES
(12, 1, 'Santiago Vasquez', 'Veracruz', 2031561230),
(13, 2, 'Sanjuan Martinez', 'Tlaxiaco', 103456568),
(14, 3, 'Lopez Lita', 'Miami', 2017895236),
(15, 4, 'Lopez Reyes', 'Huajuapan', 1238569741),
(16, 5, 'Reyes Salazar', 'Tlaxiaco', 1034565869);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cuentas`
--

CREATE TABLE `cuentas` (
  `NumCta` int(10) NOT NULL,
  `SaldoCta` int(15) NOT NULL,
  `Docidcl01` int(15) NOT NULL,
  `Dircli` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `cuentas`
--

INSERT INTO `cuentas` (`NumCta`, `SaldoCta`, `Docidcl01`, `Dircli`) VALUES
(123456, 1200, 14, 'Miami'),
(456852, 3200, 13, 'Tlaxiaco'),
(741258, 789520, 15, 'Huajuapan'),
(789520, 5200, 16, 'Tlaxiaco'),
(951253, 2400, 12, 'Veracruz');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `clientes`
--
ALTER TABLE `clientes`
  ADD PRIMARY KEY (`Docidcl`);

--
-- Indices de la tabla `cuentas`
--
ALTER TABLE `cuentas`
  ADD PRIMARY KEY (`NumCta`),
  ADD KEY `Docidcl01` (`Docidcl01`);

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `cuentas`
--
ALTER TABLE `cuentas`
  ADD CONSTRAINT `cuentas_ibfk_1` FOREIGN KEY (`Docidcl01`) REFERENCES `clientes` (`Docidcl`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
