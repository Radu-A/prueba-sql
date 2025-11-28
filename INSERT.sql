INSERT INTO alumno (nombre, primer_apellido, segundo_apellido, f_nacimiento, activo, email) VALUES
('Ana', 'García', 'López', '2008-05-15', TRUE, 'ana.garcial@email.com'),
('Luis', 'Martínez', 'Sánchez', '2008-11-20', TRUE, 'luis.martinezs@email.com'),
('Sofía', 'Rodríguez', 'Pérez', '2001-08-01', FALSE, 'sofia.rodriguezp@email.com'),
('Javier', 'Fernández', 'Ruiz', '2002-03-10', TRUE, 'javier.fernandezr@email.com'),
('Elena', 'Díaz', 'Gómez', '2000-01-25', TRUE, 'elena.diazg@email.com'),
('Pablo', 'Hernández', 'Jiménez', '2008-07-30', FALSE, 'pablo.hernandezj@email.com'),
('Carmen', 'Álvarez', 'Moreno', '2001-04-12', TRUE, 'carmen.alvarezm@email.com'),
('David', 'Romero', 'Vega', '2003-09-05', TRUE, 'david.romerov@email.com'),
('Lucía', 'Torres', 'Navarro', '2008-12-03', TRUE, 'lucia.torresn@email.com'),
('Hugo', 'Vázquez', 'Gil', '2000-06-18', TRUE, 'hugo.vazquezg@email.com');

INSERT INTO profesor (nombre, telefono, tipo) VALUES
('Marta Pérez', '601234567', 'titular'),
('Carlos Soria', '', 'interino'),
('Laura Gómez', '603456789', 'sustituto'),
('Antonio Ruiz', '', 'titular'),
('Beatriz Cano', '605678901', 'interino');

INSERT INTO asignatura (id_profesor, nombre, horas) VALUES
(1, 'Bases de Datos', 60),      -- Asignada al Profesor con ID 1 (Marta Pérez)
(2, 'Programación Web', 90),     -- Asignada al Profesor con ID 2 (Carlos Soria)
(3, 'Sistemas Operativos', 75),  -- Asignada al Profesor con ID 3 (Laura Gómez)
(4, 'Algoritmia', 60),           -- Asignada al Profesor con ID 4 (Antonio Ruiz)
(1, 'Redes y Comunicación', 45), -- Asignada al Profesor con ID 5 (Beatriz Cano)
(1, 'Análisis de Datos', 90),    -- Asignada al Profesor con ID 1
(2, 'Seguridad Informática', 75),-- Asignada al Profesor con ID 2
(3, 'Cálculo Avanzado', 60),     -- Asignada al Profesor con ID 3
(4, 'Inglés Técnico', 30),       -- Asignada al Profesor con ID 4
(2, 'Diseño Gráfico', 45);      -- Asignada al Profesor con ID 5

INSERT INTO matricula (id_alumno, id_asignatura, nota) VALUES
-- Alumno 1 (Ana García)
(1, 1, 3.50), (1, 2, 7.25), (1, 5, 9.00), (1, 4, 4.50),
-- Alumno 2 (Luis Martínez)
(2, 5, 3.00), (2, 6, 7.80), (2, 7, 8.90), (2, 8, 3.50),
-- Alumno 3 (Sofía Rodríguez) (sin asignaturas)
-- Alumno 4 (Javier Fernández)
(4, 7, 4.80), (4, 4, 9.20), (4, 5, 3.75), (4, 6, 8.10),
-- Alumno 5 (Elena Díaz)
(5, 7, 9.80), (5, 8, 5.00), (5, 9, 6.75), (5, 10, 7.40),
-- Alumno 6 (Pablo Hernández)
(6, 1, 4.60), (6, 2, 8.40), (6, 5, 9.10), (6, 7, 6.20),
-- Alumno 7 (Carmen Álvarez)
(7, 2, 5.90), (7, 4, 7.30), (7, 6, 8.70), (7, 8, 3.40),
-- Alumno 8 (David Romero)
(8, 9, 8.80), (8, 1, 6.10), (8, 2, 2.90), (8, 5, 9.60),
-- Alumno 9 (Lucía Torres)
(9, 2, 9.30), (9, 4, 6.60), (9, 6, 7.00), (9, 8, 8.20),
-- Alumno 10 (Hugo Vázquez)
(10, 10, 7.50), (10, 9, 1.30), (10, 8, 6.80), (10, 7, 9.70);