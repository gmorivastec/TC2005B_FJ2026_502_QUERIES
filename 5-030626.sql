CREATE TABLE miembros(
	id SERIAL PRIMARY KEY,
	nombre VARCHAR(100) NOT NULL,
	fecha_nacimiento DATE NOT NULL,
	fecha_inscripcion DATE DEFAULT CURRENT_DATE,
	nivel VARCHAR(50)
);

CREATE TABLE entrenadores (
	id SERIAL PRIMARY KEY,
	nombre VARCHAR(100) NOT NULL,
	especialidad VARCHAR(100),
	activo BOOLEAN DEFAULT TRUE
);

CREATE TABLE disciplinas (
	id SERIAL PRIMARY KEY,
	nombre VARCHAR(100) NOT NULL,
	descripcion TEXT
);

CREATE TABLE clases (
	id SERIAL PRIMARY KEY,
	id_disciplina INTEGER NOT NULL,
	id_entrenador INTEGER NOT NULL,
	dia_semana VARCHAR(20),
	hora TIME,
	duracion_minutos INTEGER,
	FOREIGN KEY(id_disciplina) REFERENCES disciplinas(id),
	FOREIGN KEY(id_entrenador) REFERENCES entrenadores(id)
);

CREATE TABLE asistencias (
	id SERIAL PRIMARY KEY,
	id_miembro INTEGER NOT NULL,
	id_clase INTEGER NOT NULL,
	fecha DATE NOT NULL,
	asistencia_confirmada BOOLEAN DEFAULT TRUE,
	FOREIGN KEY(id_miembro) REFERENCES miembros(id),
	FOREIGN KEY(id_clase) REFERENCES clases(id)
);

INSERT INTO miembros(nombre, fecha_nacimiento, nivel)
VALUES
('Juan', '1990-06-15', 'intermedio'),
('Pedro', '2006-12-10', 'principiante'),
('Maria', '1984-05-20', 'avanzado'),
('Fernanda', '2000-03-10', 'principiante');

INSERT INTO entrenadores (nombre, especialidad)
VALUES
('El Conan', 'Gym'),
('Wemby', 'Basketball'),
('Cristiano', 'Futbol');

INSERT INTO disciplinas (nombre, descripcion) 
VALUES
('Gym', 'Ejercicios en aparatos'),
('Basketball', 'Cancha techada'),
('Futbol', 'Escrito en español');

INSERT INTO clases (id_disciplina, id_entrenador, dia_semana, hora, duracion_minutos)
VALUES
(1, 1, 'Lunes', '18:00', 60),
(2, 2, 'Martes', '19:00', 90),
(3, 3, 'Miércoles', '20:00', 75),
(1, 1, 'Jueves', '18:00', 60),
(2, 2, 'Viernes', '19:00', 90);