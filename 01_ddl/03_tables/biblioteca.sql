-- =========================
-- TABLA AUTOR
-- =========================
CREATE TABLE autor (
    id_autor SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    nacionalidad VARCHAR(50)
);

-- =========================
-- TABLA LIBRO
-- =========================
CREATE TABLE libro (
    id_libro SERIAL PRIMARY KEY,
    titulo VARCHAR(150) NOT NULL,
    anio_publicacion INT,
    id_autor INT NOT NULL,
    FOREIGN KEY (id_autor) REFERENCES autor(id_autor)
);

-- =========================
-- TABLA PRESTAMO
-- =========================
CREATE TABLE prestamo (
    id_prestamo SERIAL PRIMARY KEY,
    fecha_prestamo DATE NOT NULL,
    fecha_devolucion DATE,
    id_libro INT NOT NULL,
    FOREIGN KEY (id_libro) REFERENCES libro(id_libro)
);