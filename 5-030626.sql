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

INSERT INTO asistencias (id_miembro, id_clase, fecha)
VALUES
(1, 1, '2026-06-01'),
(2, 1, '2026-05-28'),
(3, 3, '2026-05-15'),
(1, 2, '2026-05-23'),
(4, 5, '2026-05-02');

-- plsql - lenguaje para scriptear en dbms
-- postgre - plpgsql - plsql de postgre

-- se puede escribir lógica en diferentes mecanismos

-- PROCEDIMIENTO
-- mecanismo para expresar lógica que ejecuta una acción
-- y no regresa resultado

--- 1ero - registrar asistencia sólo si no se registro previamente
CREATE OR REPLACE PROCEDURE registrar_asistencia(
	p_id_miembro INT,
	p_id_clase INT,
	p_fecha DATE
)
LANGUAGE plpgsql
AS $$
BEGIN
	-- verificar si el registro ya existe
	IF EXISTS(
		SELECT 1 FROM asistencias
		WHERE id_miembro = p_id_miembro AND id_clase = p_id_clase AND fecha=p_fecha
	)
	THEN
		RAISE NOTICE 'Asistencia registrada previamente';
	ELSE
		INSERT INTO asistencias(id_miembro, id_clase, fecha)
		VALUES(p_id_miembro, p_id_clase, p_fecha);
		RAISE NOTICE 'Asistencia registrada con éxito';
	END IF;
END;
$$

SELECT * FROM asistencias;
-- CÓMO LLAMAR AL PROCEDIMIENTO
CALL registrar_asistencia(1, 2, '2026-05-29');

-- PROCEDIMIENTO 2 - contar asistencias de miembros en rango de tiempo
-- cómo borrar procedimiento
DROP PROCREDURE contar_asistencias_por_miembro(integer, date, date);

CREATE OR REPLACE PROCEDURE contar_asistencias_por_miembro(
	p_id_miembro INT,
	p_fecha_inicio DATE,
	p_fecha_fin DATE
)
LANGUAGE plpgsql
AS $$
DECLARE
	total INT;
BEGIN
	SELECT COUNT(*) INTO total
	FROM asistencias
	WHERE id_miembro=p_id_miembro
	AND fecha BETWEEN p_fecha_inicio AND p_fecha_fin;

	RAISE NOTICE 'el miembro con id % asistió % veces entre % y %.', p_id_miembro, total, p_fecha_inicio, p_fecha_fin;
END;
$$

SELECT * FROM asistencias;
CALL contar_asistencias_por_miembro(1, '2026-07-01', '2026-07-15');

-- FUNCIÓN
-- lógica similar a procedimiento PERO regresa un valor
-- funcion que regresa tabla de clases dadas por un entrenador
-- en día específico de la semana
DROP FUNCTION obtener_clases_entrenador(integer, character varying);

CREATE OR REPLACE FUNCTION obtener_clases_entrenador(
	p_id_entrenador INT,
	p_dia_semana VARCHAR
)
RETURNS TABLE(
	id_clase INT,
	disciplina VARCHAR(100),
	hora TIME,
	duracion INT
)
LANGUAGE plpgsql
AS $$
BEGIN
	RETURN QUERY
	SELECT c.id, d.nombre as disciplina, c.hora, c.duracion_minutos
	FROM clases c
	JOIN disciplinas d ON c.id_disciplina=d.id
	WHERE c.id_entrenador=p_id_entrenador
	AND c.dia_semana=p_dia_semana;
END;
$$

SELECT * FROM obtener_clases_entrenador(1, 'Lunes');

-- TRIGGER EJEMPLO
-- TRIGGER ES UNA FUNCIÓN QUE SE EJECUTA DE MANERA AUTOMÁTICA
-- ASOCIADA A ALGÚN TIPO DE QUERY EN PARTICULAR

-- al insertar un miembro nuevo se asigna automaticamente la
-- fecha de inscripción con el valor de fecha actual

CREATE OR REPLACE FUNCTION set_fecha_inscripcion()
RETURNS TRIGGER AS $$
BEGIN
	-- en este ejemplo vamos a sobre escribir el valor que le hayan 
	-- asignado a la fecha de inscripcion por la fecha actual

	-- EN LOS TRIGGERS TENEMOS ACCESO A DOS VARIABLES NEW Y OLD
	-- NEW - datos con los que se va a hacer un nuevo registro o
	-- actualizar uno existente
	-- OLD - datos que contiene un registro que se está borrando
	-- o actualizando
	NEW.fecha_inscripcion := CURRENT_DATE;
	RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- para el trigger no sólo es necesario definir la función
-- sino asociarla explicitamente a un tipo de query
CREATE TRIGGER trigger_fecha_inscripcion
BEFORE INSERT ON miembros
FOR EACH ROW
EXECUTE FUNCTION set_fecha_inscripcion();

INSERT INTO miembros(nombre, fecha_nacimiento, fecha_inscripcion, nivel)
VALUES
('Triggerin', '1990-06-15', '2024-05-29', 'intermedio');

SELECT * FROM miembros;