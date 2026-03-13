-- ============================================================
-- Base de Datos: UNTEC Biblioteca Digital
-- Motor: MariaDB
-- ============================================================

CREATE DATABASE IF NOT EXISTS biblioteca_untec
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE biblioteca_untec;

-- Tabla de Usuarios (lectores y administradores)
CREATE TABLE IF NOT EXISTS usuarios (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    nombre      VARCHAR(100) NOT NULL,
    email       VARCHAR(150) NOT NULL UNIQUE,
    contrasena  VARCHAR(255) NOT NULL,
    rut         VARCHAR(12)  NOT NULL UNIQUE,
    telefono    VARCHAR(15),
    rol         ENUM('ADMIN','USUARIO') NOT NULL DEFAULT 'USUARIO',
    activo      TINYINT(1) NOT NULL DEFAULT 1,
    creado_en   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- Tabla de Libros
CREATE TABLE IF NOT EXISTS libros (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    titulo      VARCHAR(200) NOT NULL,
    autor       VARCHAR(150) NOT NULL,
    genero      VARCHAR(80)  NOT NULL,
    estado      ENUM('DISPONIBLE','PRESTADO') NOT NULL DEFAULT 'DISPONIBLE',
    creado_en   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- Tabla de Préstamos
CREATE TABLE IF NOT EXISTS prestamos (
    id                  INT AUTO_INCREMENT PRIMARY KEY,
    libro_id            INT NOT NULL,
    usuario_id          INT NOT NULL,
    fecha_prestamo      DATE NOT NULL DEFAULT (CURRENT_DATE),
    fecha_devolucion    DATE,
    estado              ENUM('ACTIVO','DEVUELTO') NOT NULL DEFAULT 'ACTIVO',
    CONSTRAINT fk_prestamo_libro   FOREIGN KEY (libro_id)   REFERENCES libros(id),
    CONSTRAINT fk_prestamo_usuario FOREIGN KEY (usuario_id) REFERENCES usuarios(id)
) ENGINE=InnoDB;

-- ============================================================
-- Datos iniciales
-- ============================================================

-- Administrador por defecto
-- Email: admin@untec.cl  |  Contraseña: admin123
-- (hash BCrypt de "admin123")
INSERT INTO usuarios (nombre, email, contrasena, rut, telefono, rol) VALUES
('Administrador UNTEC', 'admin@untec.cl',
 '$2a$10$N9qo8uLOickgx2ZMRZoMyeIjZAgcfl7p92ldGxad68LPVd64YI2cm',
 '11111111-1', '+56911111111', 'ADMIN');

-- Usuario de prueba
-- Email: usuario@untec.cl  |  Contraseña: user123
INSERT INTO usuarios (nombre, email, contrasena, rut, telefono, rol) VALUES
('Juan Pérez', 'usuario@untec.cl',
 '$2a$10$8K1p/a0dL1LXMIgoEDFrwOfMQkLmDZwqqBCOuaRZUQzAezb1Drv9K',
 '22222222-2', '+56922222222', 'USUARIO');

-- Libros de muestra
INSERT INTO libros (titulo, autor, genero, estado) VALUES
('Cien años de soledad',     'Gabriel García Márquez', 'Realismo Mágico', 'DISPONIBLE'),
('Don Quijote de la Mancha', 'Miguel de Cervantes',    'Clásico',         'DISPONIBLE'),
('El Principito',            'Antoine de Saint-Exupéry','Ficción',        'DISPONIBLE'),
('1984',                     'George Orwell',           'Distopía',       'DISPONIBLE'),
('Rayuela',                  'Julio Cortázar',          'Novela',         'DISPONIBLE'),
('Pablo Neruda: Poesías',    'Pablo Neruda',            'Poesía',         'DISPONIBLE');
