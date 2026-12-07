-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 07, 2026 at 03:19 AM
-- Server version: 10.11.16-MariaDB
-- PHP Version: 8.5.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `vitaliagym`
--

-- --------------------------------------------------------

--
-- Table structure for table `membresia`
--

CREATE TABLE `membresia` (
  `id_membresia` int(11) NOT NULL,
  `codigo` varchar(7) NOT NULL,
  `socio_id` int(11) NOT NULL,
  `plan_id` int(11) NOT NULL,
  `fecha_inicio` date NOT NULL,
  `duracion_meses` int(11) NOT NULL,
  `fecha_vencimiento` date NOT NULL,
  `estado` enum('Pendiente de pago','Activa','Suspendida','Vencida','Cancelada') NOT NULL DEFAULT 'Pendiente de pago',
  `valor_total` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `membresia`
--

INSERT INTO `membresia` (`id_membresia`, `codigo`, `socio_id`, `plan_id`, `fecha_inicio`, `duracion_meses`, `fecha_vencimiento`, `estado`, `valor_total`) VALUES
(1, 'MEM0001', 1, 3, '2026-12-06', 3, '2027-03-06', 'Pendiente de pago', 105000);

-- --------------------------------------------------------

--
-- Table structure for table `pago`
--

CREATE TABLE `pago` (
  `id_pago` int(11) NOT NULL,
  `membresia_id` int(11) NOT NULL,
  `fecha_pago` date NOT NULL,
  `monto` int(11) NOT NULL,
  `metodo_pago` enum('Efectivo','Transferencia','Tarjeta') NOT NULL,
  `estado_pago` enum('Pendiente','Pagado','Rechazado') NOT NULL DEFAULT 'Pendiente'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `plan`
--

CREATE TABLE `plan` (
  `id_plan` int(11) NOT NULL,
  `nombre` varchar(20) NOT NULL,
  `precio_mensual` int(11) NOT NULL,
  `dias_acceso` varchar(30) NOT NULL,
  `horario` varchar(20) NOT NULL,
  `clases_grupales` tinyint(1) NOT NULL DEFAULT 0,
  `entrenador_personalizado` tinyint(1) NOT NULL DEFAULT 0,
  `capacidad_maxima` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `plan`
--

INSERT INTO `plan` (`id_plan`, `nombre`, `precio_mensual`, `dias_acceso`, `horario`, `clases_grupales`, `entrenador_personalizado`, `capacidad_maxima`) VALUES
(1, 'Basica', 15000, 'Lunes a viernes', 'Manana o tarde', 0, 0, 100),
(2, 'Full', 25000, 'Lunes a domingo', 'Libre', 0, 0, 80),
(3, 'Premium', 35000, 'Lunes a domingo', 'Libre', 1, 1, 50);

-- --------------------------------------------------------

--
-- Table structure for table `socio`
--

CREATE TABLE `socio` (
  `id_socio` int(11) NOT NULL,
  `rut` varchar(12) NOT NULL,
  `nombre_completo` varchar(60) NOT NULL,
  `telefono` char(9) NOT NULL,
  `correo` varchar(100) NOT NULL,
  `fecha_nacimiento` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `socio`
--

INSERT INTO `socio` (`id_socio`, `rut`, `nombre_completo`, `telefono`, `correo`, `fecha_nacimiento`) VALUES
(1, '12345678-5', 'Juan Perez Gonzalez', '912345678', 'juan@gmail.com', '2000-05-15');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `membresia`
--
ALTER TABLE `membresia`
  ADD PRIMARY KEY (`id_membresia`),
  ADD UNIQUE KEY `codigo` (`codigo`),
  ADD KEY `fk_membresia_socio` (`socio_id`),
  ADD KEY `fk_membresia_plan` (`plan_id`);

--
-- Indexes for table `pago`
--
ALTER TABLE `pago`
  ADD PRIMARY KEY (`id_pago`),
  ADD KEY `fk_pago_membresia` (`membresia_id`);

--
-- Indexes for table `plan`
--
ALTER TABLE `plan`
  ADD PRIMARY KEY (`id_plan`),
  ADD UNIQUE KEY `nombre` (`nombre`);

--
-- Indexes for table `socio`
--
ALTER TABLE `socio`
  ADD PRIMARY KEY (`id_socio`),
  ADD UNIQUE KEY `rut` (`rut`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `membresia`
--
ALTER TABLE `membresia`
  MODIFY `id_membresia` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `pago`
--
ALTER TABLE `pago`
  MODIFY `id_pago` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `plan`
--
ALTER TABLE `plan`
  MODIFY `id_plan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `socio`
--
ALTER TABLE `socio`
  MODIFY `id_socio` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `membresia`
--
ALTER TABLE `membresia`
  ADD CONSTRAINT `fk_membresia_plan` FOREIGN KEY (`plan_id`) REFERENCES `plan` (`id_plan`),
  ADD CONSTRAINT `fk_membresia_socio` FOREIGN KEY (`socio_id`) REFERENCES `socio` (`id_socio`);

--
-- Constraints for table `pago`
--
ALTER TABLE `pago`
  ADD CONSTRAINT `fk_pago_membresia` FOREIGN KEY (`membresia_id`) REFERENCES `membresia` (`id_membresia`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
