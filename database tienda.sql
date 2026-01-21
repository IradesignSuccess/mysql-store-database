CREATE DATABASE tienda;
USE tienda;

CREATE TABLE clientes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    email VARCHAR(100),
    telefono VARCHAR(20)
);

CREATE TABLE productos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    precio DECIMAL(10,2),
    stock INT
);

CREATE TABLE pedidos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    cliente_id INT,
    fecha DATE,
    FOREIGN KEY (cliente_id) REFERENCES clientes(id)
);

CREATE TABLE detalle_pedido (
    id INT AUTO_INCREMENT PRIMARY KEY,
    pedido_id INT,
    producto_id INT,
    cantidad INT,
    FOREIGN KEY (pedido_id) REFERENCES pedidos(id),
    FOREIGN KEY (producto_id) REFERENCES productos(id)
);


INSERT INTO clientes (nombre, email, telefono) VALUES
('Ana Pérez', 'ana@gmail.com', '3001234567'),
('Carlos Gómez', 'carlos@gmail.com', '3109876543');

INSERT INTO productos (nombre, precio, stock) VALUES
('Laptop', 2500.00, 10),
('Mouse', 25.50, 100),
('Teclado', 45.00, 60);


INSERT INTO pedidos (cliente_id, fecha)
VALUES (1, CURDATE());

SELECT * FROM pedidos;

INSERT INTO detalle_pedido (pedido_id, producto_id, cantidad)
VALUES 
(1, 1, 1),
(1, 2, 2);


SELECT c.nombre AS cliente, p.nombre AS producto, d.cantidad, pr.fecha
FROM pedidos pr
JOIN clientes c ON pr.cliente_id = c.id
JOIN detalle_pedido d ON pr.id = d.pedido_id
JOIN productos p ON d.producto_id = p.id;