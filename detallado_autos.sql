-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 27-06-2026 a las 09:42:26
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
-- Base de datos: `detallado_autos`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `citas`
--

CREATE TABLE `citas` (
  `id_cita` int(11) NOT NULL,
  `id_cliente` int(11) NOT NULL,
  `tipo_servicio` varchar(100) NOT NULL,
  `fecha` date NOT NULL,
  `hora` time NOT NULL,
  `estado` varchar(30) NOT NULL,
  `costo` decimal(10,2) NOT NULL,
  `observaciones` text NOT NULL,
  `fecha_creacion` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `citas`
--

INSERT INTO `citas` (`id_cita`, `id_cliente`, `tipo_servicio`, `fecha`, `hora`, `estado`, `costo`, `observaciones`, `fecha_creacion`) VALUES
(1212, 2314, 'lavado premium', '2026-06-06', '28:31:00', 'confirmada', 350.00, 'porfavor bien aspirado', '2026-06-11 01:14:29'),
(43546, 54645646, 'lavado basico', '2026-06-10', '01:28:51', 'pendiente', 450.00, 'bien limpio de los rines ', '2026-06-12 01:28:51'),
(5464564, 34354345, 'lavado interior', '2026-06-03', '01:29:34', 'confirmada', 800.00, 'bien seco', '2026-06-17 01:29:34');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `clientes`
--

CREATE TABLE `clientes` (
  `id_cliente` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `telefono` varchar(15) NOT NULL,
  `correo` varchar(100) NOT NULL,
  `domicilio` varchar(200) NOT NULL,
  `modelo_auto` varchar(80) NOT NULL,
  `anio_auto` year(4) NOT NULL,
  `fecha_registro` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `clientes`
--

INSERT INTO `clientes` (`id_cliente`, `nombre`, `telefono`, `correo`, `domicilio`, `modelo_auto`, `anio_auto`, `fecha_registro`) VALUES
(2314, 'Juan Perez', '4495385821', 'ita@tecnm.mx', 'municipio libre', 'audi s3', '2016', '2026-06-09'),
(87786, 'martin', '3433333333', 'awdadsadawd@adsdads.com', 'sociedad 109', 'audi k9', '2015', '2026-06-04'),
(456456, 'gdrggdrddgfgrdfgrf', '2345555223', 'eeeeewrwewr@aguascalientes.com', 'awdsssadwa', 'audi g6', '2016', '2026-06-10'),
(345345345, 'cristian', '32213231312', 'asdaqwdsdwadcadw@asdsadad.com', 'awdasdawsw', 'awdasdwsdaw ', '0000', '2026-06-11'),
(456765446, 'fernando', '345344443', 'masdjnjwd@asdnaw.com', 'sociedad 109', 'seat dupo', '2028', '2026-06-11');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `citas`
--
ALTER TABLE `citas`
  ADD PRIMARY KEY (`id_cita`),
  ADD KEY `id_cliente` (`id_cliente`);

--
-- Indices de la tabla `clientes`
--
ALTER TABLE `clientes`
  ADD PRIMARY KEY (`id_cliente`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `citas`
--
ALTER TABLE `citas`
  MODIFY `id_cita` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5464565;

--
-- AUTO_INCREMENT de la tabla `clientes`
--
ALTER TABLE `clientes`
  MODIFY `id_cliente` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=456765447;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
