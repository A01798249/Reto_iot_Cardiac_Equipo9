-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 01-12-2026 a las 05:34:27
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
-- Base de datos: `cardiac_equipo9`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `alerta`
--

CREATE TABLE `alerta` (
  `idalerta` int(11) NOT NULL,
  `idtemperatura` int(11) DEFAULT NULL,
  `idpulso` int(11) DEFAULT NULL,
  `idoxigenacion` int(11) DEFAULT NULL,
  `idmovimiento` int(11) DEFAULT NULL,
  `creada_en` datetime NOT NULL,
  `criterio` varchar(60) NOT NULL,
  `umbral` decimal(9,0) NOT NULL,
  `canal` varchar(20) NOT NULL,
  `estado` varchar(20) NOT NULL,
  `enviada_en` datetime NOT NULL
) ;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `brazalete`
--

CREATE TABLE `brazalete` (
  `mac` varchar(17) NOT NULL,
  `fecha_alta` datetime NOT NULL DEFAULT current_timestamp(),
  `ubicacion` varchar(100) NOT NULL,
  `estado` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `movimiento`
--

CREATE TABLE `movimiento` (
  `idmovimiento` int(11) NOT NULL,
  `idsesion` int(11) NOT NULL,
  `instante` datetime NOT NULL,
  `ax` varchar(5) NOT NULL,
  `ay` varchar(5) NOT NULL,
  `az` varchar(5) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `oxigenacion`
--

CREATE TABLE `oxigenacion` (
  `idoxigenacion` int(11) NOT NULL,
  `idsesion` int(11) NOT NULL,
  `instante` datetime NOT NULL,
  `valor` decimal(10,0) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pulso`
--

CREATE TABLE `pulso` (
  `idpulso` int(11) NOT NULL,
  `idsesion` int(11) NOT NULL,
  `instante` datetime NOT NULL,
  `valor(lpm)` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sesion`
--

CREATE TABLE `sesion` (
  `idsesion` int(11) NOT NULL,
  `idusuario` int(11) NOT NULL,
  `mac` varchar(17) NOT NULL,
  `inicio` datetime NOT NULL,
  `fin` datetime DEFAULT NULL,
  `actividad` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `temperatura`
--

CREATE TABLE `temperatura` (
  `idtemperatura` int(11) NOT NULL,
  `idsesion` int(11) NOT NULL,
  `instante` datetime NOT NULL,
  `valor(°C)` decimal(10,0) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuario`
--

CREATE TABLE `usuario` (
  `idusuario` int(11) NOT NULL,
  `nombreCompleto` varchar(50) NOT NULL,
  `correo` varchar(30) NOT NULL,
  `perfil` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `alerta`
--
ALTER TABLE `alerta`
  ADD PRIMARY KEY (`idalerta`),
  ADD KEY `idtemperatura` (`idtemperatura`,`idpulso`,`idoxigenacion`,`idmovimiento`),
  ADD KEY `fk_alerta_pulso` (`idpulso`),
  ADD KEY `fk_alerta_oxigenacion` (`idoxigenacion`),
  ADD KEY `fk_alerta_movimiento` (`idmovimiento`);

--
-- Indices de la tabla `brazalete`
--
ALTER TABLE `brazalete`
  ADD PRIMARY KEY (`mac`);

--
-- Indices de la tabla `movimiento`
--
ALTER TABLE `movimiento`
  ADD PRIMARY KEY (`idmovimiento`),
  ADD KEY `idsesion` (`idsesion`);

--
-- Indices de la tabla `oxigenacion`
--
ALTER TABLE `oxigenacion`
  ADD PRIMARY KEY (`idoxigenacion`),
  ADD KEY `idsesion` (`idsesion`);

--
-- Indices de la tabla `pulso`
--
ALTER TABLE `pulso`
  ADD PRIMARY KEY (`idpulso`),
  ADD KEY `idsesion` (`idsesion`);

--
-- Indices de la tabla `sesion`
--
ALTER TABLE `sesion`
  ADD PRIMARY KEY (`idsesion`),
  ADD KEY `idusuario` (`idusuario`,`mac`),
  ADD KEY `fk_sesion_brazalete` (`mac`);

--
-- Indices de la tabla `temperatura`
--
ALTER TABLE `temperatura`
  ADD PRIMARY KEY (`idtemperatura`),
  ADD KEY `idsesion` (`idsesion`);

--
-- Indices de la tabla `usuario`
--
ALTER TABLE `usuario`
  ADD PRIMARY KEY (`idusuario`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `alerta`
--
ALTER TABLE `alerta`
  MODIFY `idalerta` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `movimiento`
--
ALTER TABLE `movimiento`
  MODIFY `idmovimiento` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `oxigenacion`
--
ALTER TABLE `oxigenacion`
  MODIFY `idoxigenacion` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `pulso`
--
ALTER TABLE `pulso`
  MODIFY `idpulso` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `sesion`
--
ALTER TABLE `sesion`
  MODIFY `idsesion` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `temperatura`
--
ALTER TABLE `temperatura`
  MODIFY `idtemperatura` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de la tabla `usuario`
--
ALTER TABLE `usuario`
  MODIFY `idusuario` int(11) NOT NULL AUTO_INCREMENT;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `alerta`
--
ALTER TABLE `alerta`
  ADD CONSTRAINT `fk_alerta_movimiento` FOREIGN KEY (`idmovimiento`) REFERENCES `movimiento` (`idmovimiento`),
  ADD CONSTRAINT `fk_alerta_oxigenacion` FOREIGN KEY (`idoxigenacion`) REFERENCES `oxigenacion` (`idoxigenacion`),
  ADD CONSTRAINT `fk_alerta_pulso` FOREIGN KEY (`idpulso`) REFERENCES `pulso` (`idpulso`),
  ADD CONSTRAINT `fk_alerta_temperatura` FOREIGN KEY (`idtemperatura`) REFERENCES `temperatura` (`idtemperatura`);

--
-- Filtros para la tabla `movimiento`
--
ALTER TABLE `movimiento`
  ADD CONSTRAINT `fk_movimiento_sesion` FOREIGN KEY (`idsesion`) REFERENCES `sesion` (`idsesion`) ON UPDATE CASCADE;

--
-- Filtros para la tabla `oxigenacion`
--
ALTER TABLE `oxigenacion`
  ADD CONSTRAINT `fk_oxigenacion_sesion` FOREIGN KEY (`idsesion`) REFERENCES `sesion` (`idsesion`) ON UPDATE CASCADE;

--
-- Filtros para la tabla `pulso`
--
ALTER TABLE `pulso`
  ADD CONSTRAINT `fk_pulso_sesion` FOREIGN KEY (`idsesion`) REFERENCES `sesion` (`idsesion`) ON UPDATE CASCADE;

--
-- Filtros para la tabla `sesion`
--
ALTER TABLE `sesion`
  ADD CONSTRAINT `fk_sesion_brazalete` FOREIGN KEY (`mac`) REFERENCES `brazalete` (`mac`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_sesion_usuario` FOREIGN KEY (`idusuario`) REFERENCES `usuario` (`idusuario`) ON UPDATE CASCADE,
  ADD CONSTRAINT `sesion_ibfk_1` FOREIGN KEY (`idusuario`) REFERENCES `usuario` (`idusuario`);

--
-- Filtros para la tabla `temperatura`
--
ALTER TABLE `temperatura`
  ADD CONSTRAINT `fk_temperatura_sesion` FOREIGN KEY (`idsesion`) REFERENCES `sesion` (`idsesion`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
