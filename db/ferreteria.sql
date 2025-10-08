-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: localhost: 3307
-- Tiempo de generación: 25-09-2025 a las 02:06:12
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
-- Base de datos: `ferreteria`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `clientes`
--

CREATE TABLE `clientes` (
  `id` int(11) NOT NULL,
  `nombre` varchar(24) DEFAULT NULL,
  `contacto` bigint(20) DEFAULT NULL,
  `correo` varchar(24) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `clientes`
--

INSERT INTO `clientes` (`id`, `nombre`, `contacto`, `correo`) VALUES
(1, 'Juan Jose', 3113212121, 'juanjose@gmail.com'),
(2, 'Ajala', 311232453, 'ajala@gmail.com'),
(3, 'jefferson', 38594585, 'jefferson@gmail.com');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `detalle_venta`
--

CREATE TABLE `detalle_venta` (
  `id` int(11) NOT NULL,
  `id_venta` int(11) NOT NULL,
  `id_producto` int(11) NOT NULL,
  `cantidad` int(11) NOT NULL,
  `precio_unitario` decimal(10,2) NOT NULL,
  `subtotal` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `detalle_venta`
--

INSERT INTO `detalle_venta` (`id`, `id_venta`, `id_producto`, `cantidad`, `precio_unitario`, `subtotal`) VALUES
(1, 17, 2, 1, 7000.00, 7000.00),
(2, 17, 3, 1, 15000.00, 15000.00),
(3, 18, 3, 1, 15000.00, 15000.00),
(4, 18, 10, 10, 15000.00, 150000.00),
(5, 18, 12, 1, 5500.00, 5500.00),
(6, 19, 2, 1, 7000.00, 7000.00),
(7, 19, 4, 20, 600.00, 12000.00),
(8, 19, 11, 2, 10000.00, 20000.00);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `productos`
--

CREATE TABLE `productos` (
  `id` int(11) NOT NULL,
  `nombre` varchar(16) DEFAULT NULL,
  `precio` decimal(10,2) DEFAULT NULL,
  `cantidad` int(11) DEFAULT 0,
  `proveedor_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `productos`
--

INSERT INTO `productos` (`id`, `nombre`, `precio`, `cantidad`, `proveedor_id`) VALUES
(2, 'Alicate', 7000.00, 5, NULL),
(3, 'Martillo', 15000.00, 26, NULL),
(4, 'Tornillos', 600.00, 77, NULL),
(5, 'Tuercas', 700.00, 150, NULL),
(9, 'Puntillas', 200.00, 400, NULL),
(10, 'Varillas', 15000.00, 390, NULL),
(11, 'Seguetas', 10000.00, 94, NULL),
(12, 'Tubo PVC 1/2', 5500.00, 94, NULL),
(13, 'Destornillador ', 12000.00, 99, NULL),
(16, 'Teja', 25000.00, 29, NULL),
(17, 'Taladro', 50000.00, 100, 1),
(18, 'Pinzas', 6000.00, 50, NULL),
(19, 'Cables UTP', 5000.00, 40, NULL);


-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `proveedores`
--

CREATE TABLE `proveedores` (
  `id` int(11) NOT NULL,
  `nombre` varchar(24) NOT NULL,
  `contacto` varchar(32) DEFAULT NULL,
  `productoSuministra` varchar(32) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `proveedores`
--

INSERT INTO `proveedores` (`id`, `nombre`, `contacto`, `productoSuministra`) VALUES
(1, 'Homecenter', 'homecenter@gmail.com', 'Tornillos , Puntillas'),
(2, 'ContructoresLlano', 'constructoresllano@llanosas.com', 'Varillas'),
(3, 'Arepas El Poblado', 'arepaspoblado@gmail.com', 'Teja'),
(4, 'Ferritodo', 'ferritodo@gmail.com', 'Tornillos , Puntillas, Tejas'),
(5, 'danilo ', '2569643253', 'Pinzas'),
(6, 'jhon', '284478373', 'Cables UTP');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ventas`
--

CREATE TABLE `ventas` (
  `id` int(11) NOT NULL,
  `id_cliente` int(11) DEFAULT NULL,
  `total_pagar` decimal(10,2) DEFAULT NULL,
  `fecha_venta` date DEFAULT NULL,
  `metodo_pago` varchar(16) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `ventas`
--

INSERT INTO `ventas` (`id`, `id_cliente`, `total_pagar`, `fecha_venta`, `metodo_pago`) VALUES
(8, 1, 7000.00, '2025-05-19', 'Efectivo'),
(9, 2, 180000.00, '2025-05-20', 'Efectivo'),
(10, 2, 525000.00, '2025-05-19', 'Efectivo'),
(11, 1, 180000.00, '2025-05-20', 'Efectivo'),
(12, 1, 84000.00, '2025-05-20', 'Efectivo'),
(13, 1, 180000.00, '2025-05-23', 'Efectivo'),
(17, 1, 22000.00, '2025-05-29', 'Efectivo'),
(18, 1, 170500.00, '2025-05-29', 'Efectivo'),
(19, 1, 39000.00, '2025-05-30', 'Efectivo'),
(20, 2, 1800.00, '2025-09-08', 'Efectivo'),
(21, 1, 27500.00, '2025-09-08', 'Tarjeta'),
(22, 3, 40000.00, '2025-09-08', 'Efectivo'),
(23, 1, 50000.00, '2025-09-08', 'Efectivo');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `clientes`
--
ALTER TABLE `clientes`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `detalle_venta`
--
ALTER TABLE `detalle_venta`
  ADD PRIMARY KEY (`id`),
  ADD KEY `id_venta` (`id_venta`),
  ADD KEY `id_producto` (`id_producto`);

--
-- Indices de la tabla `productos`
--
ALTER TABLE `productos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nombre` (`nombre`),
  ADD KEY `fk_proveedor_producto` (`proveedor_id`);

--
-- Indices de la tabla `proveedores`
--
ALTER TABLE `proveedores`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `ventas`
--
ALTER TABLE `ventas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_ventas_clientes` (`id_cliente`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `clientes`
--
ALTER TABLE `clientes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `detalle_venta`
--
ALTER TABLE `detalle_venta`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de la tabla `productos`
--
ALTER TABLE `productos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT de la tabla `proveedores`
--
ALTER TABLE `proveedores`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `ventas`
--
ALTER TABLE `ventas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `detalle_venta`
--
ALTER TABLE `detalle_venta`
  ADD CONSTRAINT `detalle_venta_ibfk_1` FOREIGN KEY (`id_venta`) REFERENCES `ventas` (`id`),
  ADD CONSTRAINT `detalle_venta_ibfk_2` FOREIGN KEY (`id_producto`) REFERENCES `productos` (`id`);

--
-- Filtros para la tabla `productos`
--
ALTER TABLE `productos`
  ADD CONSTRAINT `fk_proveedor_producto` FOREIGN KEY (`proveedor_id`) REFERENCES `proveedores` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Filtros para la tabla `ventas`
--
ALTER TABLE `ventas`
  ADD CONSTRAINT `fk_ventas_clientes` FOREIGN KEY (`id_cliente`) REFERENCES `clientes` (`id`),
  ADD CONSTRAINT `ventas_ibfk_1` FOREIGN KEY (`id_cliente`) REFERENCES `clientes` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
