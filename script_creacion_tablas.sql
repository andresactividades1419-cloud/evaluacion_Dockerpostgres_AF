-- SCRIPT DE CREACIÓN DE TABLAS 
-- PROYECTO: Sistema Básico de Biblioteca Académica
-- AUTOR: Andres Fernandez

-- 1. LIMPIEZA DE TABLAS PREEXISTENTES 
DROP TABLE IF EXISTS prestamos CASCADE;
DROP TABLE IF EXISTS libros CASCADE;
DROP TABLE IF EXISTS usuarios CASCADE;
DROP TABLE IF EXISTS autores CASCADE;
DROP TABLE IF EXISTS categorias CASCADE;

-- 2. TABLA CATEGORIAS
CREATE TABLE categorias (
    id_categoria INT PRIMARY KEY,
    nombre_categoria VARCHAR(100) NOT NULL UNIQUE
);

-- 3. TABLA AUTORES
CREATE TABLE autores (
    id_autor INT PRIMARY KEY,
    nombre_autor VARCHAR(150) NOT NULL
);

-- 4. TABLA USUARIOS
CREATE TABLE usuarios (
    id_usuario INT PRIMARY KEY,
    nombre_usuario VARCHAR(150) NOT NULL,
    correo_usuario VARCHAR(255) NOT NULL UNIQUE,
    fecha_registro DATE DEFAULT CURRENT_DATE
);

-- 5. TABLA LIBROS
CREATE TABLE libros (
    id_libro INT PRIMARY KEY,
    isbn VARCHAR(20) NOT NULL UNIQUE,
    titulo VARCHAR(255) NOT NULL,
    id_categoria INT REFERENCES categorias(id_categoria),
    id_autor INT REFERENCES autores(id_autor)
);

-- 6. TABLA PRESTAMOS
CREATE TABLE prestamos (
    id_prestamo INT PRIMARY KEY,
    id_usuario INT REFERENCES usuarios(id_usuario),
    id_libro INT REFERENCES libros(id_libro),
    fecha_prestamo DATE DEFAULT CURRENT_DATE,
    fecha_esperada_devolucion DATE NOT NULL,
    fecha_real_devolucion DATE,
    estado VARCHAR(15) DEFAULT 'ACTIVO',
    
    -- Restricciones de validación 
    CHECK (fecha_esperada_devolucion >= fecha_prestamo),
    CHECK (estado IN ('ACTIVO', 'DEVUELTO', 'VENCIDO'))
);
