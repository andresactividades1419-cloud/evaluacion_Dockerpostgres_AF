-- SCRIPT DE INSERCIÓN DE DATOS 
-- PROYECTO: Sistema Básico de Biblioteca Académica
-- AUTOR: Andres Fernandez

INSERT INTO categorias (id_categoria, nombre_categoria) VALUES
(1, 'Bases de Datos y Sistemas'),
(2, 'Ingeniería de Software'),
(3, 'Ciencia de la Computación'),
(4, 'Divulgación Científica'),
(5, 'Literatura y Ficción');

INSERT INTO autores (id_autor, nombre_autor) VALUES
(1, 'Donald Knuth'),
(2, 'Martin Fowler'),
(3, 'Robert C. Martin'),
(4, 'Carl Sagan'),
(5, 'Yuval Noah Harari');

INSERT INTO usuarios (id_usuario, nombre_usuario, correo_usuario, fecha_registro) VALUES
(1, 'Andrea Gómez', 'andrea.gomez@biblioteca.edu', '2026-05-01'),
(2, 'Carlos Restrepo', 'carlos.restrepo@biblioteca.edu', '2026-05-02'),
(3, 'Daniela Mendoza', 'daniela.mendoza@biblioteca.edu', '2026-05-03'),
(4, 'Mateo Restrepo', 'mateo.restrepo@biblioteca.edu', '2026-05-04'),
(5, 'Sofía Castro', 'sofia.castro@biblioteca.edu', '2026-05-05');

INSERT INTO libros (id_libro, isbn, titulo, id_categoria, id_autor) VALUES
(1, '978-0132350884', 'Clean Code', 2, 3),
(2, '978-0201896831', 'The Art of Computer Programming', 3, 1),
(3, '978-0321127426', 'Patterns of Enterprise Application Architecture', 2, 2),
(4, '978-0345539434', 'Cosmos', 4, 4),
(5, '978-0062316097', 'Sapiens: A Brief History of Humankind', 5, 5),
(6, '978-0201633610', 'Refactoring', 2, 2),
(7, '978-0262510875', 'Structure and Interpretation of Computer Programs', 3, 1),
(8, '978-0073523309', 'Database System Concepts', 1, 3);

INSERT INTO prestamos (id_prestamo, id_usuario, id_libro, fecha_prestamo, fecha_esperada_devolucion, fecha_real_devolucion, estado) VALUES
(1, 1, 1, '2026-05-01', '2026-05-08', '2026-05-07', 'DEVUELTO'),
(2, 1, 4, '2026-05-15', '2026-05-25', NULL, 'ACTIVO'),
(3, 2, 3, '2026-05-01', '2026-05-10', NULL, 'VENCIDO'),
(4, 2, 7, '2026-05-18', '2026-05-28', NULL, 'ACTIVO'),
(5, 3, 6, '2026-05-02', '2026-05-09', '2026-05-12', 'DEVUELTO'),
(6, 3, 5, '2026-05-05', '2026-05-12', NULL, 'VENCIDO'),
(7, 4, 1, '2026-05-19', '2026-05-26', NULL, 'ACTIVO'),
(8, 4, 8, '2026-05-10', '2026-05-17', '2026-05-16', 'DEVUELTO'),
(9, 5, 6, '2026-05-13', '2026-05-20', '2026-05-20', 'DEVUELTO'),
(10, 5, 5, '2026-05-02', '2026-05-09', NULL, 'VENCIDO');
