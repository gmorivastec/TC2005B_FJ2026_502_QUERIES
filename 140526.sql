-- insertamos datos para que haya info en las tablas
INSERT INTO profesor (nombre, apellido, nomina) VALUES ('Guillermo', 'Rivas', 'L014'), 
('PROFESORB', 'B' , 'LB'), 
('PROFESORC', 'C', 'LC');

-- fechas en ISO 8601 '2026-05-14'
INSERT INTO alumno (nombre, apellido, matricula, fecha_nacimiento, activo) 
VALUES 
('ALUMNO A', 'A_APELLIDO', 'A_MATRICULA', '2026-01-14', TRUE);

INSERT INTO materia (nombre, descripcion, profesor_id)
VALUES
('tc2005b', 'bloque chido', 1);

INSERT INTO suscripcion_curso (alumno_id, materia_id, fecha_inicio, calificacion)
VALUES
(1, 1, '2026-02-01', 60);

-- SINTAXIS: SELECT lista_campos FROM relacion WHERE condicion 
-- CONCEPTO DE RELACIÓN: CONJUNTO DE DATOS
-- una tabla es una relación
-- el resultado de un SELECT es una relación
SELECT * FROM profesor WHERE nombre LIKE 'Guillermo';

SELECT * FROM alumno;
