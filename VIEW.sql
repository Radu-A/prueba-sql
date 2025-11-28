-- ----------------------------
-- 7.Creación de dos vistas
-- ----------------------------

-- Vista 1: Vista de alumnos con su nota media
-- Diseña y crea una vista que muestre para cada alumno que tenga al menos una matrícula:
-- el identificador del alumno
-- su nombre completo (mediante CONCAT)
-- el número total de asignaturas en las que está matriculado
-- su nota media (AVG de nota_final)
CREATE VIEW nota_media_alumno AS
SELECT
    alumno.id,
    CONCAT(alumno.nombre, ' ', alumno.primer_apellido, ' ', alumno.segundo_apellido) AS nombre_completo,
    COUNT(matricula.id) AS asignaturas,
    ROUND(AVG(matricula.nota), 2) AS nota_media
FROM alumno
JOIN matricula ON alumno.id = matricula.id_alumno
GROUP BY alumno.id
ORDER BY alumno.id

-- Vista 2: Vista de asignaturas con información del profesor
-- Diseña y crea una vista que muestre para cada asignatura:
-- el nombre de la asignatura
-- su número de horas
-- el nombre completo del profesor responsable
-- el tipo de profesor (titular, interino, sustituto)
CREATE VIEW vista_asignaturas_profesor AS
SELECT
  asignatura.nombre AS asignatura, asignatura.horas,
  profesor.nombre AS profesor, profesor.tipo
FROM asignatura
JOIN profesor ON asignatura.id_profesor = profesor.id