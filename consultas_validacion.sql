-- CONSULTAS DE VALIDACIÓN
-- PROYECTO: Sistema Básico de Biblioteca Académica
-- AUTOR: Andres Fernandez

-- 1. Listar todos los libros con su autor y categoría.
SELECT 
    l.isbn,
    l.titulo,
    a.nombre_autor AS autor,
    c.nombre_categoria AS categoria
FROM libros l
INNER JOIN autores a ON l.id_autor = a.id_autor
INNER JOIN categorias c ON l.id_categoria = c.id_categoria
ORDER BY l.titulo ASC;


-- 2. Listar todos los préstamos activos.
SELECT 
    p.id_prestamo,
    u.nombre_usuario AS usuario,
    l.titulo AS libro,
    p.fecha_prestamo,
    p.fecha_esperada_devolucion
FROM prestamos p
INNER JOIN usuarios u ON p.id_usuario = u.id_usuario
INNER JOIN libros l ON p.id_libro = l.id_libro
WHERE p.estado = 'ACTIVO';


-- 3. Consultar los préstamos de un usuario específico.
SELECT 
    p.id_prestamo,
    l.titulo AS libro,
    p.fecha_prestamo,
    p.fecha_esperada_devolucion,
    p.fecha_real_devolucion,
    p.estado
FROM prestamos p
INNER JOIN usuarios u ON p.id_usuario = u.id_usuario
INNER JOIN libros l ON p.id_libro = l.id_libro
WHERE u.correo_usuario = 'andrea.gomez@biblioteca.edu';


-- 4. Identificar libros que no tienen préstamos activos.
SELECT 
    isbn,
    titulo
FROM libros
WHERE id_libro NOT IN (
    SELECT id_libro 
    FROM prestamos 
    WHERE estado = 'ACTIVO'
)
ORDER BY titulo ASC;

-- 5. Contar cuántos préstamos tiene cada usuario.
SELECT 
    u.nombre_usuario,
    u.correo_usuario,
    COUNT(p.id_prestamo) AS total_prestamos
FROM usuarios u
LEFT JOIN prestamos p ON u.id_usuario = p.id_usuario
GROUP BY u.nombre_usuario, u.correo_usuario
ORDER BY u.nombre_usuario ASC;


-- 6. Consultar préstamos vencidos según una fecha de referencia.
SELECT 
    p.id_prestamo,
    u.nombre_usuario AS usuario,
    l.titulo AS libro,
    p.fecha_prestamo,
    p.fecha_esperada_devolucion,
    p.estado
FROM prestamos p
INNER JOIN usuarios u ON p.id_usuario = u.id_usuario
INNER JOIN libros l ON p.id_libro = l.id_libro
WHERE p.fecha_esperada_devolucion < '2026-05-20' 
  AND p.fecha_real_devolucion IS NULL;


-- 7. Mostrar libros prestados junto con la fecha esperada de devolución.
SELECT 
    l.titulo AS libro,
    u.nombre_usuario AS usuario,
    p.fecha_esperada_devolucion,
    p.estado
FROM prestamos p
INNER JOIN libros l ON p.id_libro = l.id_libro
INNER JOIN usuarios u ON p.id_usuario = u.id_usuario
WHERE p.estado = 'ACTIVO' OR p.estado = 'VENCIDO'
ORDER BY p.fecha_esperada_devolucion ASC;


-- 8. Mostrar usuarios ordenados por cantidad de préstamos.
SELECT 
    u.nombre_usuario,
    u.correo_usuario,
    COUNT(p.id_prestamo) AS total_prestamos
FROM usuarios u
LEFT JOIN prestamos p ON u.id_usuario = p.id_usuario
GROUP BY u.nombre_usuario, u.correo_usuario
ORDER BY total_prestamos DESC;
