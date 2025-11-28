-- ----------------------------
-- 6. Procedimientos almacenados
-- ----------------------------

-- Procedure sin parámetros listar_alumnos_menores:
-- Debe mostrar todos los alumnos menores de 18 años.
-- Debe mostrar nombre completo (usando CONCAT), fecha de nacimiento y edad aproximada calculada con DATEDIFF(NOW(), fecha_nacimiento) / 365.
-- El listado debe estar ordenado de menor a mayor edad (más joven primero).

DELIMITER $$

CREATE PROCEDURE nombre_del_procedure()
BEGIN
SELECT
    CONCAT(nombre, ' ', primer_apellido, ' ', segundo_apellido) AS nombre_completo,
    f_nacimiento,
    ROUND(DATEDIFF(NOW(), f_nacimiento) / 365) AS edad
FROM
    alumno
WHERE
    DATEDIFF(NOW(), f_nacimiento) / 365 < 18
ORDER BY
    f_nacimiento ASC;
END $$

DELIMITER ;

-- Procedure sin parámetros resumen_asignaturas:
-- Debe mostrar, para cada asignatura que tenga alumnos, el nombre de la asignatura, el número de alumnos matriculados y la nota media redondeada a dos decimales.
-- Debe utilizar JOIN, GROUP BY, HAVING y ROUND.
-- Los resultados deben aparecer ordenados por nota media descendente.

DELIMITER $$

CREATE PROCEDURE resumen_asignaturas()
BEGIN
	SELECT asignatura.nombre, COUNT(matricula.id_alumno) AS alumnos,
    ROUND(AVG(matricula.nota)) AS media FROM asignatura
	JOIN matricula ON asignatura.id = matricula.id_asignatura
	GROUP BY asignatura.nombre;
END $$

DELIMITER ;

-- Procedure con parámetro notas_por_alumno (parámetro de entrada: id de alumno):
-- Debe mostrar, para el alumno indicado, su nombre completo, el nombre de cada asignatura y la nota final.
-- Debe incluir una columna adicional valoracion con el texto “Aprobado” si la nota es mayor o igual que 5 y “Suspenso” en caso contrario.
-- Debe ordenar los resultados por nota_final de mayor a menor.
DELIMITER $$

CREATE PROCEDURE notas_por_alumno(IN p_id_alumno SERIAL)
BEGIN
SELECT
    CONCAT(alumno.nombre, ' ', alumno.primer_apellido, ' ', alumno.segundo_apellido) AS nombre_completo,
    asignatura.nombre AS asignatura, matricula.nota
FROM alumno
JOIN matricula ON alumno.id = matricula.id_alumno
JOIN asignatura ON matricula.id_asignatura = asignatura.id
WHERE alumno.id = p_id_alumno
END $$

DELIMITER ;

-- VERSION POSTGRESQL:
CREATE OR REPLACE FUNCTION notas_por_alumno(p_id_alumno INT)
RETURNS TABLE (
  nombre_completo TEXT,
  asignatura TEXT,
  nota NUMERIC
)
AS $$
BEGIN
SELECT
    CONCAT(alumno.nombre, ' ', alumno.primer_apellido, ' ', alumno.segundo_apellido) AS nombre_completo,
    asignatura.nombre AS asignatura, matricula.nota
FROM alumno
JOIN matricula ON alumno.id = matricula.id_alumno
JOIN asignatura ON matricula.id_asignatura = asignatura.id
WHERE alumno.id = p_id_alumno;
END;
$$ LANGUAGE plpgsql;
