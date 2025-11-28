CREATE TABLE alumno (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    primer_apellido VARCHAR(100) NOT NULL,
    segundo_apellido VARCHAR(100) NOT NULL,
    f_nacimiento DATE NOT NULL,
    activo BOOLEAN,
    email VARCHAR(255) NOT NULL UNIQUE
);

CREATE TABLE profesor (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    telefono VARCHAR(9),
    tipo ENUM("titular", "interino", "sustituto") NOT NULL DEFAULT "interino"
);

CREATE TABLE asignatura (
    id INT AUTO_INCREMENT PRIMARY KEY,
    id_profesor INT,
    nombre VARCHAR(100) NOT NULL,
    horas INT NOT NULL,
    CONSTRAINT fk_profesor
    FOREIGN KEY (id_profesor)
    REFERENCES profesor(id)
    ON DELETE RESTRICT
    ON UPDATE CASCADE,
    CONSTRAINT horas_positivas CHECK (horas > 0)
);

CREATE TABLE matricula (
  id INT AUTO_INCREMENT PRIMARY KEY,
  id_alumno INT NOT NULL,
  id_asignatura INT NOT NULL,
  nota DECIMAL(10,2),
  CONSTRAINT fk_alumno
    FOREIGN KEY (id_alumno)
    REFERENCES alumno(id)
    ON DELETE CASCADE
    ON UPDATE CASCADE,
  CONSTRAINT fk_asignatura
    FOREIGN KEY (id_asignatura)
    REFERENCES asignatura(id)
    ON DELETE CASCADE
    ON UPDATE CASCADE
);