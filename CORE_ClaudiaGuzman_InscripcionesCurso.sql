
-- Inserta al menos cinco nuevos estudiantes en la tabla «estudiantes».
INSERT INTO Estudiantes (id_estudiante, nombre, edad) VALUES
(1, 'Ana Lopez', 20),
(2, 'Juan Perez', 22),
(3, 'Maria Diaz', 19),
(4, 'Carlos Ruiz', 21),
(5, 'Sofia Torres', 23),
(6, 'Diego Castro', 18);

-- Inserta al menos cuatro nuevos cursos en la tabla «cursos». 
-- la duracion la interprete en "HORAS"
INSERT INTO Cursos (id_curso, nombre, duracion) VALUES
(1, 'Python Basico', 30),  
(2, 'Bases de Datos', 40),
(3, 'Ingles Tecnico', 20),
(4, 'Desarrollo Web', 50);

-- Asociar a cuatro de los estudiantes a al menos dos de los cursos dados de alta.
INSERT INTO Inscripciones (Estudiantes_id_estudiante, Cursos_id_curso) VALUES
(1, 1),
(1, 2),
(2, 1),
(2, 3),
(3, 2),
(3, 4),
(4, 3),
(4, 4),
(5, 1);

-- Proyecta a todos los estudiantes y sus respectivos cursos.
SELECT e.id_estudiante, e.nombre AS estudiante, e.edad, c.id_curso, c.nombre AS curso, c.duracion FROM Estudiantes e
JOIN Inscripciones i ON i.Estudiantes_id_estudiante = e.id_estudiante
JOIN Cursos c ON c.id_curso = i.Cursos_id_curso
ORDER BY e.id_estudiante, c.id_curso;

-- Proyecta todos los estudiantes que están inscritos en un curso específico, utilizando el nombre del curso como criterio de búsqueda.
SELECT e.id_estudiante, e.nombre, e.edad FROM Estudiantes e
JOIN Inscripciones i ON i.Estudiantes_id_estudiante = e.id_estudiante
JOIN Cursos c ON c.id_curso = i.Cursos_id_curso
WHERE c.nombre = 'Python Basico';

-- Proyecta todos los cursos en los que está inscrito un estudiante específico, utilizando su nombre como criterio de búsqueda.
SELECT c.id_curso, c.nombre, c.duracion FROM Cursos c
JOIN Inscripciones i ON i.Cursos_id_curso = c.id_curso
JOIN Estudiantes   e ON e.id_estudiante = i.Estudiantes_id_estudiante
WHERE e.nombre = 'Ana Lopez';

-- Cuenta el número de estudiantes inscritos en cada curso y muestra el nombre del curso junto con el número de estudiantes inscritos.
SELECT c.id_curso, c.nombre, COUNT(i.Estudiantes_id_estudiante) AS cantidad_estudiantes FROM Cursos c
LEFT JOIN Inscripciones i ON i.Cursos_id_curso = c.id_curso
GROUP BY c.id_curso, c.nombre
ORDER BY cantidad_estudiantes DESC;

-- Encuentra los estudiantes que no están inscritos en ningún curso.
SELECT e.id_estudiante, e.nombre, e.edad FROM Estudiantes e
LEFT JOIN Inscripciones i ON i.Estudiantes_id_estudiante = e.id_estudiante
WHERE i.Cursos_id_curso IS NULL;