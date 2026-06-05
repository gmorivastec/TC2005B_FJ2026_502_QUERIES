-- VIEWS 
-- VIEW - una tabla virtual 
-- se genera por medio de un query
-- al exterior se ve como una tabla

-- pueden ser materialized o no 
-- se pueden actualizar en tiempo real o no 

-- EJEMPLITOS

-- 1. AGENDA DE CLASES CON ENTRENADOR

CREATE VIEW vista_agenda_clases AS
SELECT 
c.id AS clase_id,
d.nombre AS disciplina,
e.nombre AS entrenador,
c.dia_semana,
c.hora,
c.duracion_minutos
FROM clases c
JOIN disciplinas d ON c.id_disciplina = d.id
JOIN entrenadores e ON c.id_entrenador = e.id
WHERE e.activo = TRUE;

SELECT * FROM vista_agenda_clases

-- 2 . Historial de asistencia de alumnos

CREATE VIEW vista_historial_asistencias AS
SELECT
m.id AS miembro_id,
m.nombre AS nombre_miembro,
m.nivel,
d.nombre AS disciplina,
a.fecha AS fecha_asistencia,
c.dia_semana,
c.hora
FROM asistencias a
JOIN miembros m ON a.id_miembro = m.id
JOIN clases c ON a.id_clase = c.id
JOIN disciplinas d ON c.id_disciplina = d.id
WHERE a.asistencia_confirmada = TRUE

SELECT * FROM vista_historial_asistencias