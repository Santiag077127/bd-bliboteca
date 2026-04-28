-- =========================
-- AUTORES
-- =========================
INSERT INTO autor (nombre, nacionalidad) VALUES
('Gabriel García Márquez', 'Colombiano'),
('J.K. Rowling', 'Británica'),
('George Orwell', 'Británico');

-- =========================
-- LIBROS
-- =========================
INSERT INTO libro (titulo, anio_publicacion, id_autor) VALUES
('Cien años de soledad', 1967, 1),
('Harry Potter y la piedra filosofal', 1997, 2),
('1984', 1949, 3);

-- =========================
-- PRESTAMOS
-- =========================
INSERT INTO prestamo (fecha_prestamo, fecha_devolucion, id_libro) VALUES
('2026-04-01', '2026-04-10', 1),
('2026-04-05', '2026-04-12', 2),
('2026-04-08', NULL, 3);