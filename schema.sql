-- --------------------------------------------------------
-- Host:                         asidb.cle8qc2ek8bq.us-east-2.rds.amazonaws.com
-- Server version:               11.4.8-MariaDB-log - managed by https://aws.amazon.com/rds/
-- Server OS:                    Linux
-- HeidiSQL Version:             12.13.0.7147
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Dumping database structure for asidb
CREATE DATABASE IF NOT EXISTS `asidb` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_uca1400_ai_ci */;
USE `asidb`;

-- Dumping structure for table asidb.Alumno
CREATE TABLE IF NOT EXISTS `Alumno` (
  `idAlumno` int(11) NOT NULL AUTO_INCREMENT,
  `nombresAlumno` varchar(255) NOT NULL,
  `apellidosAlumno` varchar(255) NOT NULL,
  `dni` varchar(20) NOT NULL,
  `genero` varchar(50) DEFAULT NULL,
  `fechaNacimiento` date DEFAULT NULL,
  `codigo` varchar(50) DEFAULT NULL,
  `carrera` varchar(255) DEFAULT NULL,
  `curso` varchar(255) DEFAULT NULL,
  `id_profesor_a_cargo` int(11) DEFAULT NULL,
  `correoElectronico` varchar(255) NOT NULL,
  `contrasena` varchar(255) NOT NULL,
  PRIMARY KEY (`idAlumno`),
  UNIQUE KEY `dni` (`dni`),
  UNIQUE KEY `correoElectronico` (`correoElectronico`),
  KEY `FK_Alumno_Profesor` (`id_profesor_a_cargo`) USING BTREE,
  CONSTRAINT `FK_Alumno_Profesor` FOREIGN KEY (`id_profesor_a_cargo`) REFERENCES `Profesor` (`idProfesor`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table asidb.Alumno: ~3 rows (approximately)
DELETE FROM `Alumno`;
INSERT INTO `Alumno` (`idAlumno`, `nombresAlumno`, `apellidosAlumno`, `dni`, `genero`, `fechaNacimiento`, `codigo`, `carrera`, `curso`, `id_profesor_a_cargo`, `correoElectronico`, `contrasena`) VALUES
	(17, 'Ana', 'García López', '34532414', 'Femenino', '2002-04-10', '23204918', 'Ingeniería de Sistemas', 'Estadística I', 8, 'ana.garcia@unmsm.edu.pe', '$argon2id$v=19$m=65536,t=2,p=1$3FpJKz7FnRc78FdaGKtqgg$INT6K4c26J2A9+Rb/hbVqJz2h2E5ThCUIhwZ+T6ZvJU'),
	(20, 'Camila', 'Pérez Soto', '74567891', 'Femenino', '2002-03-14', '18201234', 'Ingeniería de Software', 'Inteligencia Artificial', 8, 'camila.perez@unmsm.edu.pe', '$argon2id$v=19$m=65536,t=2,p=1$d8+a0VOZgSntJH3ZeBNmnw$xFyv4QTZgsPucoXYsj0zRpSlwRzvSWEZMOxDHiPRke8'),
	(21, 'Andres', 'Guerrero', '77777777', 'Masculino', '2001-01-03', '19200018', 'Ingeniería de Sistemas', 'POO', 4, 'andres.guerrero@unmsm.edu.pe', '$argon2id$v=19$m=65536,t=2,p=1$eBATwdue7srbA6fyEjQVJA$aNUFLsKsOV3C22id7/+k+4KjSeApkDXz0Vx+ihXFNNk');

-- Dumping structure for table asidb.Contrato
CREATE TABLE IF NOT EXISTS `Contrato` (
  `idContrato` int(11) NOT NULL AUTO_INCREMENT,
  `idAlumno` int(11) NOT NULL,
  `idOferta` int(11) NOT NULL,
  `fechaInicio` date DEFAULT NULL,
  `fechaFin` date DEFAULT NULL,
  `estadoContrato` varchar(50) DEFAULT NULL,
  `documentoContrato` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`idContrato`),
  KEY `idAlumno` (`idAlumno`),
  KEY `idOferta` (`idOferta`) USING BTREE,
  CONSTRAINT `Contrato_ibfk_1` FOREIGN KEY (`idAlumno`) REFERENCES `Alumno` (`idAlumno`),
  CONSTRAINT `FK_Contrato_Oferta` FOREIGN KEY (`idOferta`) REFERENCES `Oferta` (`idOferta`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table asidb.Contrato: ~4 rows (approximately)
DELETE FROM `Contrato`;
INSERT INTO `Contrato` (`idContrato`, `idAlumno`, `idOferta`, `fechaInicio`, `fechaFin`, `estadoContrato`, `documentoContrato`) VALUES
	(8, 20, 7, '2025-12-09', '2025-12-31', 'Rechazado', 'https://drive.google.com/file/d/1KkhthVSJ0DoIuwzl0Rjz-6uhu2PVncJZ/view?usp=drivesdk'),
	(10, 20, 8, '2025-12-09', '2026-01-01', 'Pendiente', 'https://drive.google.com/file/d/1d2v6K-ESQvuivWHYtbvY_Ca30iYNnDRI/view?usp=drivesdk'),
	(11, 20, 11, '2025-12-10', '2026-01-10', 'Aceptado', 'https://drive.google.com/file/d/1x42I5JCA2LT8rVh0wfzVIBhVIbRFaJwK/view?usp=drivesdk'),
	(12, 20, 13, '2025-12-10', '2025-12-10', 'Rechazado', 'https://drive.google.com/file/d/1RZzUm4rE3tpBpIaZQda5-i35GPkc6Ri4/view?usp=drivesdk');

-- Dumping structure for table asidb.EmpleadoEmpresa
CREATE TABLE IF NOT EXISTS `EmpleadoEmpresa` (
  `idEmpleado` int(11) NOT NULL AUTO_INCREMENT,
  `nombreCompleto` varchar(255) DEFAULT NULL,
  `nombreEmpresa` varchar(255) DEFAULT NULL,
  `correoCorporativo` varchar(255) DEFAULT NULL,
  `telefono` varchar(45) DEFAULT NULL,
  `ruc` varchar(11) DEFAULT NULL,
  `contrasena` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`idEmpleado`),
  UNIQUE KEY `correoInstitucional` (`correoCorporativo`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table asidb.EmpleadoEmpresa: ~4 rows (approximately)
DELETE FROM `EmpleadoEmpresa`;
INSERT INTO `EmpleadoEmpresa` (`idEmpleado`, `nombreCompleto`, `nombreEmpresa`, `correoCorporativo`, `telefono`, `ruc`, `contrasena`) VALUES
	(1, 'Juan Pérez', 'Tech Solutions S.A.C.', 'juan.perez@techsolutions.com', '987654321', '20100100101', '$argon2id$v=19$m=65536,t=2,p=1$APKczODqOzo5cF9Rj/z5/g$YBSqMW3OCdvHZxsHIkUHrUNRu4E34vdkntww8l4b/Zs'),
	(2, 'María Rodríguez', 'Inversiones Globales', 'm.rodriguez@iglobales.pe', '912345678', '20555555551', '$argon2id$v=19$m=65536,t=2,p=1$o+jZu/pR9axxzzKAuZ89oQ$Oe3MUoBWBDGFZOV3wKM3uDlOge4fQ0h9Bqr7dCiaqVI'),
	(3, 'Isabel Montolla', 'Digital Nexus', 'isabel.m@nexus.com', '987654321', '20104814650', '$argon2id$v=19$m=65536,t=2,p=1$n0RLymwpl3k0kzWxTxQ72g$MX4KkLzADW47KzNF67ASEPrIj2CAAXmQtoC9qSqBpVk'),
	(4, 'Bruce', 'BancoDeLaNacion', 'brucecordova02@gmail.com', '55500000', '10101010', '$argon2id$v=19$m=65536,t=2,p=1$sOHTXWxUyQ/RdNtcffsALw$cEWdoomuT5ndiJdGPiXq/QO4u5u+Qfp1oskDe5WLFB0');

-- Dumping structure for table asidb.Informe
CREATE TABLE IF NOT EXISTS `Informe` (
  `idInforme` int(11) NOT NULL AUTO_INCREMENT,
  `archivo` varchar(255) DEFAULT NULL,
  `fechaEnvio` datetime DEFAULT current_timestamp(),
  `calificacion` decimal(4,2) DEFAULT NULL,
  `comentariosProfesor` text DEFAULT NULL,
  PRIMARY KEY (`idInforme`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table asidb.Informe: ~0 rows (approximately)
DELETE FROM `Informe`;

-- Dumping structure for table asidb.Oferta
CREATE TABLE IF NOT EXISTS `Oferta` (
  `idOferta` int(11) NOT NULL AUTO_INCREMENT,
  `nombreEmpresa` varchar(255) DEFAULT NULL,
  `descripcionPerfil` text DEFAULT NULL,
  `puestoPractica` varchar(255) DEFAULT NULL,
  `requisitos` text DEFAULT NULL,
  `fechaInicio` date DEFAULT NULL,
  `fechaFin` date DEFAULT NULL,
  `modalidad` varchar(100) DEFAULT NULL,
  `habilidadesCompetencias` text DEFAULT NULL,
  `area` varchar(100) DEFAULT NULL,
  `distrito` varchar(100) DEFAULT NULL,
  `beneficios` text DEFAULT NULL,
  `consultas` text DEFAULT NULL,
  `empleadoID` int(11) DEFAULT NULL,
  PRIMARY KEY (`idOferta`),
  KEY `id_empleado` (`empleadoID`),
  CONSTRAINT `id_empleado` FOREIGN KEY (`empleadoID`) REFERENCES `EmpleadoEmpresa` (`idEmpleado`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table asidb.Oferta: ~9 rows (approximately)
DELETE FROM `Oferta`;
INSERT INTO `Oferta` (`idOferta`, `nombreEmpresa`, `descripcionPerfil`, `puestoPractica`, `requisitos`, `fechaInicio`, `fechaFin`, `modalidad`, `habilidadesCompetencias`, `area`, `distrito`, `beneficios`, `consultas`, `empleadoID`) VALUES
	(1, 'Innovatech Solutions', 'Desarrollo de nuevas funcionalidades para nuestra plataforma de e-commerce.', 'Desarrollador Frontend', 'Estudiante de 7mo ciclo en adelante de Ing. de Software o afines. Conocimiento de JavaScript, HTML, CSS y algún framework (Vue.js, React).', '2025-12-01', '2026-06-01', 'Remoto', 'JavaScript, Vue.js, Git, API REST', 'Desarrollo Movil', 'Miraflores', 'Seguro FOLA, Horario flexible, Mentoría constante', 'Enviar CV a rrhh@innovatech.com', 1),
	(2, 'DataSystem Peru', 'Apoyo en el mantenimiento de servicios backend y optimización de consultas a la base de datos.', 'Desarrollador Backend', 'Estudiante de Ing. de Sistemas. Conocimiento de Java 11+, Spring Boot, SQL (MariaDB/MySQL).', '2025-12-15', '2026-06-15', 'Híbrido', 'Java, Spring Boot, MariaDB, Git', 'Desarollo Movil', 'San Isidro', 'Subvención económica acorde a ley, Línea de carrera', 'Postular a través de nuestra web: datasystem.pe/carreras', 2),
	(3, 'Analitika SAC', 'Extracción y análisis de datos de clientes para generar reportes de inteligencia de negocios.', 'Programador Junior', 'Conocimiento de SQL para consultas, Excel avanzado y manejo de Power BI o Tableau.', '2026-01-05', '2026-07-05', 'Presencial', 'SQL, Power BI, Excel', 'Base de Datos', 'Miraflores', 'Seguro FOLA, Capacitaciones, Grato ambiente laboral', 'Contacto: Sra. Ana Ramirez (ana.ramirez@analitika.com)', 1),
	(5, 'Innovatech Solutions', 'Diseño y ejecución de casos de prueba para nuevas funcionalidades. Reporte de bugs.', 'Practicante QA', 'Estudiante de Ing. de Software o afines. Conocimiento de metodologías de testing, SQL básico.', '2026-01-02', '2026-07-02', 'Híbrido', 'Jira, SQL, Metodologías Ágiles (Scrum)', 'Calidad de Software', 'Surco', 'Seguro FOLA, Posibilidad de contratación', 'Enviar CV a rrhh@innovatech.com', 3),
	(7, 'Banco Sur', 'Soporte en la plataforma de atención al cliente, resolución de incidencias de nivel 1 y escalamiento de casos.', 'Programador Junior', 'Estudiante de Ing. de Sistemas o Redes. Conocimiento básico de redes y SO Windows. Buena comunicación.', '2026-01-15', '2026-07-15', 'Híbrido', 'Soporte Técnico, Redes, Windows Server', 'Soporte TI', 'La Victoria', 'Línea de carrera, Seguro FOLA, Capacitaciones', 'seleccion@bancosur.pe', 3),
	(8, 'DataSystem Peru', 'Desarrollo de componentes visuales e integración con API REST para proyecto de cliente del sector retail.', 'Desarrollador Frontend', 'Estudiante de 8vo ciclo en adelante. Experiencia de 6 meses en Vue.js (proyectos personales o universitarios).', '2026-02-01', '2026-08-01', 'Virtual', 'Vue.js, Vue Router, Pinia/Vuex, Git, API REST', 'Desarrollo Web', 'San Miguel', 'Horario flexible, Trabajo 100% remoto, Mentoría', 'Postular a través de nuestra web: datasystem.pe/carreras', 3),
	(10, 'Tech Solutions S.A.C.', 'Buscamos estudiantes de últimos ciclos de Ingeniería de Sistemas apasionados por el desarrollo web', 'Desarrollador Web', 'HTML, CSS, JavaScript, React, Disponibilidad de 30 horas semanales', '2025-01-15', '2025-07-16', 'Virtual', 'Trabajo en equipo, proactividad, resolución de problemas', 'Desarrollo Web', 'Miraflores', 'Seguro FOLA, horarios flexibles, capacitaciones constantes', 'contacto@techsolutions.com', 3),
	(11, 'BancoDeLaNacion', 'Estudiante de últimos ciclos de Ing. de Sistemas/Software, proactivo y con ganas de aprender sobre la gestión y desarrollo de plataformas transaccionales.', 'Programador Junior', 'Pertenecer al tercio superiorManejo de inglés técnicoDisponibilidad de 30 horas semanales', '2025-12-10', '2025-12-14', 'Híbrido', 'Java, Spring Boot, SQL, Git, Metodologías Ágiles (Scrum).', 'Desarrollo Web', 'Callao', 'Seguro de practicanteRemuneración acorde al mercadoAcceso a cursos de la plataforma interna', 'Enviar CV y constancia de notas a: rrhh.banco@email.com', 4),
	(13, 'RetailTech S.A.C.', 'Joven con conocimientos en ensamblaje y mantenimiento de equipos informáticos, con excelente vocación de servicio y resolución de problemas.', 'Desarrollador Backend', '"Estudiante de 7mo ciclo en adelante, Manejo de herramientas de ticketing, Disponibilidad para trabajar en turnos rotativos"', '2025-12-10', '2025-12-10', 'Presencial', 'Diagnóstico de Hardware y Software, Soporte a Usuarios (Mesa de Ayuda), Redes básicas, Windows y Office.', 'Calidad de Software', 'La Molina', '"Subvención económica mensual, Almuerzo cubierto, Certificado de prácticas al finalizar"', 'Preguntar por el área de Talento Humano. Teléfono: 999-000-111', 4);

-- Dumping structure for table asidb.password_token
CREATE TABLE IF NOT EXISTS `password_token` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `tipo_usuario` varchar(50) DEFAULT NULL,
  `id_usuario` int(11) DEFAULT NULL,
  `token` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- Dumping data for table asidb.password_token: ~3 rows (approximately)
DELETE FROM `password_token`;
INSERT INTO `password_token` (`id`, `tipo_usuario`, `id_usuario`, `token`) VALUES
	(1, 'ALUMNO', 21, '303810'),
	(2, 'EMPRESA', 4, '213213'),
	(3, 'EMPRESA', 4, '455059');

-- Dumping structure for table asidb.Postulacion
CREATE TABLE IF NOT EXISTS `Postulacion` (
  `idPostulacion` int(11) NOT NULL AUTO_INCREMENT,
  `idAlumno` int(11) NOT NULL,
  `idOferta` int(11) NOT NULL,
  `fechaPostulacion` datetime DEFAULT current_timestamp(),
  `requisitoLink` varchar(255) DEFAULT NULL,
  `estado` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`idPostulacion`),
  KEY `idAlumno` (`idAlumno`),
  KEY `idOferta` (`idOferta`),
  CONSTRAINT `Postulacion_ibfk_1` FOREIGN KEY (`idAlumno`) REFERENCES `Alumno` (`idAlumno`),
  CONSTRAINT `Postulacion_ibfk_2` FOREIGN KEY (`idOferta`) REFERENCES `Oferta` (`idOferta`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table asidb.Postulacion: ~6 rows (approximately)
DELETE FROM `Postulacion`;
INSERT INTO `Postulacion` (`idPostulacion`, `idAlumno`, `idOferta`, `fechaPostulacion`, `requisitoLink`, `estado`) VALUES
	(7, 20, 5, '2025-12-07 00:00:00', 'https://drive.google.com/file/d/1M-T2qIIrwxiP98qi7jVGW5KVPl-vFURR/view?usp=drivesdk', 'Aceptado'),
	(8, 20, 7, '2025-12-07 00:00:00', 'https://drive.google.com/file/d/1RAI7eoHM5YFje1R9BRU7yJnmO0FzQkYw/view?usp=drivesdk', 'Aceptado'),
	(9, 20, 10, '2025-12-07 00:00:00', 'https://drive.google.com/file/d/1VpDyoZUDWUvVRgO2HtbjpZ_QmxtGyK1W/view?usp=drivesdk', 'Rechazado'),
	(10, 20, 8, '2025-12-08 00:00:00', 'https://drive.google.com/file/d/1eDs_zMSCAdqhOgDKZRXMbcHahc3iWj76/view?usp=drivesdk', 'Aceptado'),
	(12, 20, 11, '2025-12-10 00:00:00', 'https://drive.google.com/file/d/1l0-SXuwLqSjBBgAi8mOkRq0CZJ2xcshg/view?usp=drivesdk', 'Aceptado'),
	(13, 20, 13, '2025-12-10 00:00:00', 'https://drive.google.com/file/d/1M1UUC3wU3Ar_uMnSJOezCW4Qrmt1jtcO/view?usp=drivesdk', 'Aceptado');

-- Dumping structure for table asidb.Profesor
CREATE TABLE IF NOT EXISTS `Profesor` (
  `idProfesor` int(11) NOT NULL AUTO_INCREMENT,
  `nombresProfesor` varchar(255) DEFAULT NULL,
  `apellidosProfesor` varchar(255) NOT NULL,
  `dni` varchar(20) DEFAULT NULL,
  `codigoCurso` varchar(100) DEFAULT NULL,
  `nombreCurso` varchar(255) DEFAULT NULL,
  `carrera` varchar(255) DEFAULT NULL,
  `correoInstitucional` varchar(255) NOT NULL,
  `contrasena` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`idProfesor`),
  UNIQUE KEY `correoInstitucional` (`correoInstitucional`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- Dumping data for table asidb.Profesor: ~4 rows (approximately)
DELETE FROM `Profesor`;
INSERT INTO `Profesor` (`idProfesor`, `nombresProfesor`, `apellidosProfesor`, `dni`, `codigoCurso`, `nombreCurso`, `carrera`, `correoInstitucional`, `contrasena`) VALUES
	(4, 'Patricia', 'Castillo Flores', '76543210', 'FIS-101', 'Física General', 'Ingeniería Civil', 'pcastillo@universidad.edu.pe', 'fisicaPass'),
	(5, 'Miguel', 'Salazar Paredes', '23456789', 'ADM-405', 'Gerencia Estratégica', 'Administración de Empresas', 'msalazar@universidad.edu.pe', 'adminProfe'),
	(7, 'juan', 'areaga', '23232123', '21333', 'calculo', 'Ingeniería de Sistemas', 'juabn@gmail.com', '1234'),
	(8, 'Elena', 'Quispe Mamani', '10293847', 'IA-101', 'Inteligencia Artificial', 'Ingeniería de Software', 'equispe@unmsm.edu.pe', '$argon2id$v=19$m=65536,t=2,p=1$8vnyRLI1P5Zl0Nal2+heAA$hJuC8nDhFogyNtgIJcrkzsjHteA3MGYy3ox3uH7Qrng');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
