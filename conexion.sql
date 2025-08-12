-- CREACIÓN DE TABLAS CON IDENTITY

CREATE TABLE Curso (
    id_curso INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    Nombre NVARCHAR2(20) NOT NULL,
    Codigo NCHAR(10) NOT NULL
);

CREATE TABLE Estudiante (
    id_Estudiante INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    Nombre NVARCHAR2(20) NOT NULL,
    Apellido1 NVARCHAR2(20) NOT NULL,
    Apellido2 NVARCHAR2(20),
    Correo NVARCHAR2(30) NOT NULL,
    Carrera NVARCHAR2(20) NOT NULL
);

CREATE TABLE Inscripcion (
    id_Inscripcion INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    Fecha_ins DATE NOT NULL,
    curso INT,
    Estudiante INT,
    CONSTRAINT fk_Inscripcion_Curso FOREIGN KEY (curso) REFERENCES Curso(id_curso),
    CONSTRAINT fk_Inscripcion_Estudiante FOREIGN KEY (Estudiante) REFERENCES Estudiante(id_Estudiante)
);
Select *
-- INSERTS EN CURSOS

INSERT INTO Curso (Nombre, Codigo) VALUES ('Matematicas', 'ss12v43dcf');
INSERT INTO Curso (Nombre, Codigo) VALUES ('Ciencias', 'ju64fr09ik');
INSERT INTO Curso (Nombre, Codigo) VALUES ('Historia', 'nhr67');

-- INSERTS EN ESTUDIANTES

INSERT INTO Estudiante (Nombre, Apellido1, Apellido2, Correo, Carrera)
VALUES ('Jose Manuel', 'Martinez', 'Hernandez', 'josemanuel@gmail.com', 'Contabilidad');

INSERT INTO Estudiante (Nombre, Apellido1, Apellido2, Correo, Carrera)
VALUES ('Ana Sofia', 'Contreras', 'Fernandez', 'anasofia@gmail.com', 'Negocios');

INSERT INTO Estudiante (Nombre, Apellido1, Apellido2, Correo, Carrera)
VALUES ('Martina', 'Flores', 'Peña', 'martina@gmail.com', 'Gastronomia');

-- INSERTS EN INSCRIPCIÓN

INSERT INTO Inscripcion (Fecha_ins, curso, Estudiante) VALUES (TO_DATE('23/06/25','RR/MM/DD'), 1, 2);
INSERT INTO Inscripcion (Fecha_ins, curso, Estudiante) VALUES (TO_DATE('23/06/25','RR/MM/DD'), 1, 1);
INSERT INTO Inscripcion (Fecha_ins, curso, Estudiante) VALUES (TO_DATE('23/06/25','RR/MM/DD'), 2, 3);
INSERT INTO Inscripcion (Fecha_ins, curso, Estudiante) VALUES (TO_DATE('23/06/25','RR/MM/DD'), 2, 2);
INSERT INTO Inscripcion (Fecha_ins, curso, Estudiante) VALUES (TO_DATE('27/06/25','RR/MM/DD'), 1, 2);

-- CONSULTAS

-- Consulta específica
SELECT id_Estudiante, Nombre, Apellido1, Apellido2, Correo
FROM Estudiante
WHERE Carrera = 'Contabilidad';

-- Mostrar todo
SELECT * FROM Inscripcion;
SELECT * FROM Estudiante;
SELECT * FROM Curso;

-- Buscar estudiante por ID
SELECT * FROM Estudiante WHERE id_Estudiante = 3;

-- Eliminar inscripciones y estudiante
DELETE FROM Inscripcion WHERE Estudiante = 3;
DELETE FROM Estudiante WHERE id_Estudiante = 3;

-- Actualizar curso
UPDATE Curso
SET Nombre = 'Historia Universal'
WHERE id_curso = 3;

COMMIT;