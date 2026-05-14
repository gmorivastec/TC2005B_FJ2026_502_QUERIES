-- COMENTARIOS CON --
-- SQL - lenguaje para escribir queries
-- QUERY - solicitud que se manda a dbms

-- DDL, DML?
-- DDL - data definition language - utilizado para estructura
-- DML - data manipulation language - acceso / manipulación  de información (CRUD)
--- CRUD - Create, read, update, delete

-- la información se define por medio de tablas (relaciones)

-- base de datos simplificada del tec

CREATE TABLE alumno (
	id SERIAL PRIMARY KEY,
	nombre TEXT NOT NULL,
	apellido TEXT NOT NULL,
	matricula TEXT UNIQUE NOT NULL,
	fecha_nacimiento DATE NOT NULL,
	activo BOOLEAN NOT NULL DEFAULT TRUE,
	CHECK(fecha_nacimiento < CURRENT_DATE)
);

CREATE TABLE profesor (
	id SERIAL PRIMARY KEY,
	nombre TEXT NOT NULL,
	apellido TEXT NOT NULL,
	nomina TEXT UNIQUE NOT NULL
);

CREATE TABLE materia (
	id SERIAL PRIMARY KEY,
	nombre TEXT NOT NULL,
	descripcion TEXT,
	profesor_id INTEGER NOT NULL,
	FOREIGN KEY(profesor_id) REFERENCES profesor(id)
);

CREATE TABLE suscripcion_curso (
	id SERIAL PRIMARY KEY,
	alumno_id INTEGER NOT NULL,
	materia_id INTEGER NOT NULL,
	fecha_inicio DATE,
	calificacion INTEGER NOT NULL DEFAULT 0,
	FOREIGN KEY(alumno_id) REFERENCES alumno(id),
	FOREIGN KEY(materia_id) REFERENCES materia(id),
	UNIQUE(alumno_id, materia_id)
);