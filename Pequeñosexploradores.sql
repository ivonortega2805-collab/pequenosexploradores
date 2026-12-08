USE defaultdb;

-- 1. TABLA DE TUTORES / PADRES DE FAMILIA
CREATE TABLE IF NOT EXISTS tutores (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    telefono VARCHAR(20),
    fecha_registro DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- 2. TABLA DE NIÑOS / EXPLORADORES
CREATE TABLE IF NOT EXISTS ninos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    tutor_id INT NOT NULL,
    nombre VARCHAR(100) NOT NULL,
    edad INT,
    grado_escolar VARCHAR(50),
    genero VARCHAR(20),
    estrellas INT DEFAULT 0,
    nivel INT DEFAULT 1,
    codigo_qr VARCHAR(100) NOT NULL UNIQUE,
    avatar VARCHAR(50) DEFAULT 'astronauta',
    fecha_creacion DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (tutor_id) REFERENCES tutores(id) ON DELETE CASCADE
);

-- 3. TABLA DE HÁBITOS Y RETOS DIARIOS
CREATE TABLE IF NOT EXISTS habitos_nino (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nino_id INT NOT NULL,
    habito_clave VARCHAR(50) NOT NULL,
    fecha DATE NOT NULL,
    completado TINYINT(1) DEFAULT 0,
    FOREIGN KEY (nino_id) REFERENCES ninos(id) ON DELETE CASCADE,
    UNIQUE KEY uq_habito_dia (nino_id, habito_clave, fecha)
);

-- 4. TABLA DE RECOMPENSAS Y PREMIOS CANJEADOS
CREATE TABLE IF NOT EXISTS recompensas_nino (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nino_id INT NOT NULL,
    recompensa_id VARCHAR(50) NOT NULL,
    fecha_desbloqueo DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (nino_id) REFERENCES ninos(id) ON DELETE CASCADE
);

USE defaultdb;

-- 1. REGISTROS PARA LA TABLA TUTORES (10 Registros)
INSERT INTO tutores (nombre, email, password_hash, telefono) VALUES
('Carlos Mendoza', 'carlos.mendoza@email.com', '$2b$10$e8T7Qz1XmY9vK2L3P4O5uO6V7W8X9Y0Z1A2B3C4D5E6F7G8H9I0J1', '+525512345678'),
('Ana María López', 'ana.lopez@email.com', '$2b$10$a1B2C3D4E5F6G7H8I9J0k1L2M3N4O5P6Q7R8S9T0U1V2W3X4Y5Z6', '+525523456789'),
('Roberto Gómez', 'roberto.gomez@email.com', '$2b$10$z9Y8X7W6V5U4T3S2R1Q0p9O8N7M6L5K4J3I2H1G0F9E8D7C6B5A4', '+525534567890'),
('Laura Fernández', 'laura.f@email.com', '$2b$10$q1W2E3R4T5Y6U7I8O9P0a1S2D3F4G5H6J7K8L9M0N1B2V3C4X5Z6', '+525545678901'),
('Miguel Ángel Torres', 'miguel.torres@email.com', '$2b$10$p0O9I8U7Y6T5R4E3W2Q1m0N9B8V7C6X5Z4A3S2D1F0G9H8J7K6L5', '+525556789012'),
('Sofia Castillo', 'sofia.castillo@email.com', '$2b$10$l1K2J3H4G5F6D7S8A9P0o9I8U7Y6T5R4E3W2Q1m0N9B8V7C6X5Z4', '+525567890123'),
('Javier Hernández', 'j.hernandez@email.com', '$2b$10$x1Y2Z3A4B5C6D7E8F9G0h1I2J3K4L5M6N7O8P9Q0R1S2T3U4V5W6', '+525578901234'),
('Patricia Ramírez', 'paty.ramirez@email.com', '$2b$10$m9N8B7V6C5X4Z3A2S1D0f9G8H7J6K5L4M3N2O1P0Q9R8S7T6U5V4', '+525589012345'),
('Diego Morales', 'diego.morales@email.com', '$2b$10$k0J9H8G7F6D5S4A3P2O1i0U9Y8T7R6E5W4Q3M2N1B0V9C8X7Z6A5', '+525590123456'),
('Elena Vargas', 'elena.vargas@email.com', '$2b$10$c1V2B3N4M5K6L7J8H9G0f1D2S3A4P5O6I7U8Y9T0R1E2W3Q4Z5X6', '+525501234567');


-- 2. REGISTROS PARA LA TABLA NINOS (10 Registros)
-- Asociados a los tutores recién creados (tutor_id del 1 al 10)
INSERT INTO ninos (tutor_id, nombre, edad, grado_escolar, genero, estrellas, nivel, codigo_qr, avatar) VALUES
(1, 'Leo Mendoza', 8, '3° Primaria', 'Masculino', 45, 3, 'QR-LEO-001', 'astronauta'),
(1, 'Mia Mendoza', 6, '1° Primaria', 'Femenino', 20, 2, 'QR-MIA-002', 'exploradora'),
(2, 'Mateo López', 9, '4° Primaria', 'Masculino', 60, 4, 'QR-MAT-003', 'superheroe'),
(3, 'Sofia Gómez', 7, '2° Primaria', 'Femenino', 15, 1, 'QR-SOF-004', 'dinosaurio'),
(4, 'Lucas Fernández', 10, '5° Primaria', 'Masculino', 80, 5, 'QR-LUC-005', 'robot'),
(5, 'Camila Torres', 5, 'Kínder 3', 'Femenino', 10, 1, 'QR-CAM-006', 'unicornio'),
(6, 'Daniel Castillo', 11, '6° Primaria', 'Masculino', 110, 6, 'QR-DAN-007', 'cientifico'),
(7, 'Emma Hernández', 8, '3° Primaria', 'Femenino', 35, 2, 'QR-EMM-008', 'pirata'),
(8, 'Santiago Ramírez', 7, '2° Primaria', 'Masculino', 50, 3, 'QR-SAN-009', 'ninja'),
(9, 'Valentina Morales', 9, '4° Primaria', 'Femenino', 95, 5, 'QR-VAL-010', 'maga');


-- 3. REGISTROS PARA LA TABLA HABITOS_NINO (10 Registros)
-- Asociados a los niños (nino_id del 1 al 10)
INSERT INTO habitos_nino (nino_id, habito_clave, fecha, completado) VALUES
(1, 'cepillar_dientes', '2026-11-05', 1),
(1, 'hacer_tarea', '2026-11-05', 1),
(2, 'ordenar_juguetes', '2026-11-05', 1),
(3, 'leer_15_min', '2026-11-05', 0),
(4, 'beber_agua', '2026-11-05', 1),
(5, 'hacer_tarea', '2026-11-05', 1),
(6, 'dormir_temprano', '2026-11-05', 0),
(7, 'cepillar_dientes', '2026-11-05', 1),
(8, 'comer_verduras', '2026-11-05', 1),
(9, 'hacer_ejercicio', '2026-11-05', 1);


-- 4. REGISTROS PARA LA TABLA RECOMPENSAS_NINO (10 Registros)
-- Asociados a los niños (nino_id del 1 al 10)
INSERT INTO recompensas_nino (nino_id, recompensa_id, fecha_desbloqueo) VALUES
(1, 'skin_casco_dorado', '2026-11-01 10:30:00'),
(1, 'tiempo_pantalla_30min', '2026-11-04 18:15:00'),
(2, 'avatar_exploradora_rosa', '2026-11-02 12:00:00'),
(3, 'salida_al_parque', '2026-11-03 16:45:00'),
(5, 'insignia_super_lector', '2026-10-28 09:10:00'),
(6, 'elegir_postre', '2026-11-01 20:00:00'),
(7, 'skin_robot_neon', '2026-10-30 14:20:00'),
(8, 'libro_de_cuentos', '2026-11-04 11:00:00'),
(9, 'juego_de_mesa_noche', '2026-11-02 19:30:00'),
(10, 'avatar_mago_supremo', '2026-10-29 15:50:00');

SHOW TABLES;