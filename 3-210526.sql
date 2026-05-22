CREATE TABLE cliente(
	id SERIAL PRIMARY KEY,
	nombre VARCHAR(100) NOT NULL,
	telefono VARCHAR(20)
);

CREATE TABLE producto(
	id SERIAL PRIMARY KEY,
	nombre VARCHAR(100) NOT NULL,
	precio DECIMAL(6,2) NOT NULL
);

CREATE TABLE pedido(
	id SERIAL PRIMARY KEY,
	id_cliente INTEGER NOT NULL,
	fecha TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
	FOREIGN KEY(id_cliente) REFERENCES cliente(id)
);

CREATE TABLE detalle_pedido(
	id_pedido INTEGER NOT NULL,
	id_producto INTEGER NOT NULL,
	cantidad INTEGER NOT NULL,
	PRIMARY KEY(id_pedido, id_producto),
	FOREIGN KEY(id_pedido) REFERENCES pedido(id),
	FOREIGN KEY(id_producto) REFERENCES producto(id)
);

-- VAMOS A PONERLES VALORES
INSERT INTO cliente(nombre, telefono) VALUES
('ClienteA', '1'),
('ClienteB', '2'),
('ClienteC', '3');

INSERT INTO producto(nombre, precio) VALUES
('Papas', 10.00),
('Refresco', 15.00),
('Chicle', 5.00);

INSERT INTO pedido(id_cliente) VALUES
(1),
(2),
(3);

INSERT INTO detalle_pedido(id_pedido, id_producto, cantidad) VALUES
(1, 1, 2),
(1, 2, 3),
(1, 3, 5);

-- EJEMPLO SENCILLO SELECCIÓN
SELECT * FROM cliente WHERE nombre LIKE '%Cliente%';

-- EJEMPLO SENCILLO PROYECCIÓN
SELECT nombre FROM cliente;

-- EJEMPLO DE JOIN

-- mostrar pedidos con nombre de cliente, id de pedido, nombre de producto y cantidad
SELECT 
c.nombre AS cliente,
p.id,
pr.nombre AS producto,
dp.cantidad
FROM detalle_pedido dp
JOIN pedido p ON dp.id_pedido=p.id
JOIN cliente c ON p.id_cliente=c.id
JOIN producto pr ON dp.id_producto=pr.id;