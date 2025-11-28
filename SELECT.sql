-- ----------------------------
-- 4. Consultas SQL 
-- 4.1. Consultas básicas SELECT
-- ----------------------------

-- Mostrar todos los datos de la tabla alumnos.
SELECT * FROM alumnos;

-- Mostrar sólo los alumnos activos (campo activo = 1).
SELECT * FROM alumnos WHERE activo = true;

-- Mostrar los tres primeros profesores registrados en la tabla profesor.
SELECT * FROM profesor LIMIT 3;

-- De la tabla matricula, mostrar:
-- id_alumno como alumno
-- id_asignatura como asignatura
-- nota_final como calificación
-- una columna literal valoracion con el texto “Excelente” únicamente cuando la nota sea superior a 9 (filtra adecuadamente en la consulta)
SELECT 
id_alumno AS alumno, 
id_asignatura AS asignatura, 
nota AS calificacion,
CASE
    WHEN nota > 9.00 THEN 'Excelente'
    ELSE NULL
END AS valoracion
FROM matricula; 

-- Mostrar los alumnos que cumplan al menos una de estas condiciones:
-- a) están activos
-- b) nacieron después del año 2005.
SELECT * FROM alumnos WHERE activo = true OR YEAR(f_nacimiento) > 2005

-- De la tabla matricula, mostrar:
-- id_alumno
-- id_asignatura
-- nota_final
-- una columna calculada nota_doble con la nota multiplicada por 2
-- una columna calculada nota_incrementada con nota_final + 1.5.
SELECT id_alumno, id_asignatura, nota, nota * 2 AS nota_doble, nota + 1.5 AS nota_incrementada FROM  matricula

-- ----------------------------
-- 4.2 Consultas con LIKE
-- ----------------------------

-- alumnos cuyo nombre empieza por una letra concreta
SELECT * FROM alumno WHERE nombre LIKE "S%"

-- alumnos cuyo primer apellido termina en una letra concreta
SELECT * FROM alumno WHERE primer_apellido LIKE "%z"

-- alumnos cuyo email contenga una subcadena concreta (ajústalo para que al menos aparezca un resultado).
SELECT * FROM alumno WHERE email LIKE "%com%"

-- ----------------------------
-- 4.3. BETWEEN e IN
-- ----------------------------

-- Mostrar id_alumno, id_asignatura y nota_final de las filas de matricula donde la nota esté entre 5 y 8 (ambos inclusive).
SELECT * FROM matricula WHERE nota BETWEEN 5 and 8

-- Mostrar id_alumno, id_asignatura y nota_final de las matrículas correspondientes a un conjunto de asignaturas concreto (por ejemplo, ids 1, 2 y 4), usando IN.
SELECT * FROM matricula WHERE id_alumno IN (1, 2, 4)

-- ----------------------------
-- 4.4. ORDER BY
-- ----------------------------

-- Mostrar todos los alumnos ordenados alfabéticamente por nombre.
SELECT * FROM alumno ORDER BY nombre

-- Mostrar los alumnos ordenados primero por apellido1 y, en caso de coincidencia, por apellido2.
SELECT * FROM alumno ORDER BY primer_apellido, segundo_apellido

-- Mostrar únicamente el nombre de los alumnos, ordenándolos por fecha_nacimiento de mayor a menor (más joven primero). La columna fecha_nacimiento no debe aparecer en el SELECT.
SELECT nombre, primer_apellido, segundo_apellido FROM alumno ORDER BY f_nacimiento

-- Mostrar las asignaturas ordenadas alfabéticamente por nombre en orden descendente.
SELECT * FROM asignatura ORDER BY nombre DESC

-- Mostrar todas las matrículas ordenadas por nota_final de mayor a menor.
SELECT * FROM matricula ORDER BY nota DESC

-- ----------------------------
-- 4.5. JOIN y LEFT JOIN
-- ----------------------------

-- INNER JOIN: mostrar únicamente los alumnos que estén matriculados en alguna asignatura. Debe mostrarse el nombre del alumno, el nombre de la asignatura y la nota_final.
SELECT alumno.nombre, asignatura.nombre FROM alumno
INNER JOIN asignatura
INNER JOIN matricula
ON alumno.id = matricula.id_alumno

-- LEFT JOIN desde alumnos hacia matricula: mostrar todos los alumnos junto con sus asignaturas si las tienen. Debe aparecer el nombre del alumno, el id_asignatura y la nota_final. Los alumnos sin matrículas deben aparecer igualmente, con los campos de asignatura y nota vacíos. --
SELECT
    A.nombre AS nombre_alumno,
    S.nombre AS nombre_asignatura,
    M.nota
FROM
    alumno A
LEFT JOIN
    matricula M ON A.id = M.id_alumno
LEFT JOIN
    asignatura S ON M.id_asignatura = S.id;

-- Consulta con LEFT JOIN desde profesor hacia asignaturas: mostrar todos los profesores y las asignaturas que imparten (si las tienen). Debe aparecer el nombre del profesor y el nombre de la asignatura; debe ser posible identificar a los profesores sin asignaturas.
SELECT profesor.nombre, asignatura.nombre  FROM profesor
LEFT JOIN asignatura
ON profesor.id = asignatura.id_profesor

-- ----------------------------
-- 4.6. JOIN + GROUP BY + HAVING y funciones de agregación
-- ----------------------------

-- Nota media por alumno: mostrar, para cada alumno con matrículas, su nombre, el número de matrículas y la nota media (AVG).
SELECT alumno.nombre, COUNT(matricula.id) AS matriculas, AVG(matricula.nota) AS media
FROM alumno
JOIN matricula
ON alumno.id = matricula.id_alumno
GROUP BY alumno.nombre

-- A partir de la consulta anterior, mostrar solo los alumnos con media superior a 7 y al menos dos matrículas, usando HAVING con COUNT y AVG.
SELECT alumno.nombre, COUNT(matricula.id) AS matriculas, AVG(matricula.nota) AS media
FROM alumno
JOIN matricula
ON alumno.id = matricula.id_alumno
GROUP BY alumno.nombre
HAVING media > 7 AND matriculas >= 2

-- Número de alumnos por asignatura: mostrar para cada asignatura el nombre y el número de alumnos matriculados. Incluir únicamente asignaturas con al menos un alumno.
SELECT asignatura.nombre AS nombre, COUNT(matricula.id) AS alumnos FROM asignatura
JOIN matricula ON asignatura.id = matricula.id_asignatura
GROUP BY nombre
HAVING alumnos >= 2

-- Mostrar el número total de alumnos activos e inactivos: agrupar por el campo activo y contar cuántos alumnos hay en cada estado.
SELECT COUNT(id) AS alumnos, activo FROM alumno
GROUP BY activo

-- Mostrar, para cada profesor con asignaturas, su nombre, el número de asignaturas que imparte, la suma total de horas y la media de horas por asignatura.
SELECT profesor.nombre, COUNT(asignatura.id) AS asignaturas, SUM(asignatura.horas) AS total_horas, ROUND(AVG(asignatura.horas)) AS media_horas_asignatura  FROM profesor
JOIN asignatura ON profesor.id = asignatura.id_profesor
GROUP BY profesor.nombre

-- Mostrar, para cada asignatura con alumnos, el nombre de la asignatura, la nota máxima y la nota mínima.
SELECT asignatura.nombre, MAX(matricula.nota) AS maxima, MIN(matricula.nota) AS minima FROM asignatura
JOIN matricula ON asignatura.id = matricula.id_asignatura
GROUP BY asignatura.nombre

-- Mostrar un resumen global de la tabla matricula (sin GROUP BY): número total de matrículas, nota media general, nota más alta y nota más baja.
SELECT COUNT(matricula.id) AS total, ROUND(AVG(matricula.nota)) AS media, MAX(matricula.nota) as maxima, MIN(matricula.nota) AS minima FROM matricula

-- Mostrar, para cada asignatura con alumnos matriculados, el nombre de la asignatura, el número de alumnos matriculados y la nota media redondeada a dos decimales. Incluye solo asignaturas que tengan al menos dos alumnos.
SELECT asignatura.nombre, COUNT(alumno.id) AS alumnos, ROUND(AVG(matricula.nota), 2) AS media FROM asignatura
JOIN matricula ON asignatura.id = matricula.id_asignatura
JOIN alumno ON alumno.id = matricula.id_alumno
GROUP BY asignatura.nombre

-- ----------------------------
-- 4.7. Funciones de fecha y texto
-- ----------------------------

-- Realiza una consulta sobre la tabla alumnos que muestre únicamente a los alumnos menores de 18 años. Debe incluir:
-- a) nombre completo (usando CONCAT de nombre y apellidos)
-- b) fecha de nacimiento
-- c) edad aproximada en años calculada con DATEDIFF(NOW(), fecha_nacimiento) / 365.
-- Filtra para que solo aparezcan alumnos cuya edad calculada sea menor de 18 años.
SELECT CONCAT(alumno.nombre, ' ', alumno.primer_apellido, ' ', alumno.segundo_apellido) AS nombre, alumno.f_nacimiento, TIMESTAMPDIFF(YEAR, alumno.f_nacimiento, CURDATE()) AS edad
FROM alumno
WHERE alumno.f_nacimiento < '2025-11-27'















