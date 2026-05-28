-- más joins
-- mostrar pedidos con nombre de cliente, id de pedido, nombre de 
-- producto y cantidad 
-- ordenado por nombre y luego por cantidad
-- (ORDER)
SELECT 
c.nombre AS cliente,
p.id,
pr.nombre AS producto,
dp.cantidad
FROM detalle_pedido dp
JOIN pedido p ON dp.id_pedido=p.id
JOIN producto pr ON dp.id_producto=pr.id
JOIN cliente c ON p.id_cliente=c.id
ORDER BY c.nombre, dp.cantidad;

-- ejemplo de SUM
-- suma valores internos en el campo
-- (SUM, GROUP BY)
SELECT 
c.nombre AS cliente,
SUM(dp.cantidad) AS totales
FROM detalle_pedido dp
JOIN pedido p ON dp.id_pedido=p.id
JOIN cliente c ON p.id_cliente=c.id
JOIN producto pr ON dp.id_producto=pr.id
GROUP BY c.nombre

-- COUNT 
-- CUENTA INCIDENCIAS DE UN CAMPO EN UNA RELACIÓN 
-- (relación: tabla o resultados de un query)

SELECT
c.nombre AS cliente,
COUNT(dp.cantidad) AS cuenta
FROM detalle_pedido dp
JOIN pedido p ON dp.id_pedido=p.id
JOIN cliente c ON p.id_cliente=c.id
JOIN producto pr ON dp.id_producto=pr.id
GROUP BY c.nombre