-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 01-10-2025 a las 02:09:33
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
-- Base de datos: `condominios`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `depto`
--

CREATE TABLE `depto` (
  `codigo` int(10) NOT NULL,
  `nombre` varchar(45) NOT NULL,
  `director` varchar(45) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `depto`
--

INSERT INTO `depto` (`codigo`, `nombre`, `director`) VALUES
(159487, 'Las Americas', 'Angel'),
(456321, 'Benito Juarez', 'Saul'),
(758456, 'Los pinos', 'Juan'),
(798456, 'Jardinez', 'Ernesto'),
(963012, 'Santa Cruz', 'Jeniffer');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `empleados`
--

CREATE TABLE `empleados` (
  `Curp` int(10) NOT NULL,
  `NombreE` varchar(45) NOT NULL,
  `Cat` varchar(45) NOT NULL,
  `Ded` varchar(45) NOT NULL,
  `Codigo1` int(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `empleados`
--

INSERT INTO `empleados` (`Curp`, `NombreE`, `Cat`, `Ded`, `Codigo1`) VALUES
(1238520, 'Ana', 'Director', 'Administrativo', 963012),
(2006030, 'Juan', 'Ingeniero', 'Electrico', 456321),
(5489630, 'Lucia', 'Ayudante', 'Recaudador de facturas', 963012),
(7890215, 'Sergio', 'Secretario', 'Auxiliar', 798456),
(8527408, 'Jorge', 'Administrativo', 'Gerente de servicios', 159487);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `depto`
--
ALTER TABLE `depto`
  ADD PRIMARY KEY (`codigo`);

--
-- Indices de la tabla `empleados`
--
ALTER TABLE `empleados`
  ADD PRIMARY KEY (`Curp`),
  ADD KEY `Codigo1` (`Codigo1`);

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `empleados`
--
ALTER TABLE `empleados`
  ADD CONSTRAINT `empleados_ibfk_1` FOREIGN KEY (`Codigo1`) REFERENCES `depto` (`codigo`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
