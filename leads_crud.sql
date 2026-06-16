-- =============================================
-- CRUD SQL - Sistema de Gestión de Leads
-- Base de datos: db_leads
-- =============================================

-- CREAR TABLA
CREATE TABLE IF NOT EXISTS leads (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre_completo VARCHAR(100) NOT NULL,
    correo_electronico VARCHAR(100) NOT NULL UNIQUE,
    telefono VARCHAR(20) NOT NULL,
    interes_servicio VARCHAR(100) NOT NULL,
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- INSERT - Registrar un nuevo lead
INSERT INTO leads (nombre_completo, correo_electronico, telefono, interes_servicio)
VALUES ('Juan Pérez', 'juan@empresa.com', '+51999888777', 'Desarrollo Web');

-- SELECT - Ver todos los leads
SELECT * FROM leads;

-- SELECT - Buscar lead por correo
SELECT * FROM leads WHERE correo_electronico = 'juan@empresa.com';

-- UPDATE - Actualizar datos de un lead
UPDATE leads 
SET nombre_completo = 'Juan Pérez García',
    telefono = '+51999000111'
WHERE id = 1;

-- DELETE - Eliminar un lead
DELETE FROM leads WHERE id = 1;01~-- =============================================
-- CRUD SQL - Sistema de Gestión de Leads
-- Base de datos: db_leads
-- =============================================

-- CREAR TABLA
CREATE TABLE IF NOT EXISTS leads (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre_completo VARCHAR(100) NOT NULL,
    correo_electronico VARCHAR(100) NOT NULL UNIQUE,
    telefono VARCHAR(20) NOT NULL,
    interes_servicio VARCHAR(100) NOT NULL,
    fecha_registro TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- INSERT - Registrar un nuevo lead
INSERT INTO leads (nombre_completo, correo_electronico, telefono, interes_servicio)
VALUES ('Juan Pérez', 'juan@empresa.com', '+51999888777', 'Desarrollo Web');

-- SELECT - Ver todos los leads
SELECT * FROM leads;

-- SELECT - Buscar lead por correo
SELECT * FROM leads WHERE correo_electronico = 'juan@empresa.com';

-- UPDATE - Actualizar datos de un lead
UPDATE leads 
SET nombre_completo = 'Juan Pérez García',
    telefono = '+51999000111'
WHERE id = 1;

-- DELETE - Eliminar un lead
DELETE FROM leads WHERE id = 1;
