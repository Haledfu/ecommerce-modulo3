-- Insertar Categorias
INSERT INTO categorias (nombre) VALUES 
('Electronica'), 
('Vestuario'), 
('Hogar');

-- Insertar Clientes
INSERT INTO clientes (nombre, email) VALUES 
('Juan Perez', 'juan@gmail.com'),
('Maria Soto', 'maria@gmail.com'),
('Carlos Munoz', 'carlos@gmail.com');

-- Insertar Productos
INSERT INTO productos (nombre, precio, categoria_id) VALUES 
('Audifonos Bluetooth', 45000, 1),
('Televisor Smart TV', 350000, 1),
('Polera Algodon', 15000, 2),
('Jeans Azules', 25000, 2),
('Lampara de Velador', 18000, 3);

-- Insertar Inventario Base
INSERT INTO inventario (producto_id, stock) VALUES 
(1, 20), -- Audifonos
(2, 5),  -- Televisor
(3, 50), -- Polera
(4, 30), -- Jeans
(5, 2);  -- Lampara (Stock bajo para las pruebas)

-- Insertar Ordenes (Ventas)
INSERT INTO ordenes (cliente_id, fecha_orden, total) VALUES 
(1, '2026-05-10 14:30:00', 60000),
(2, '2026-05-15 11:00:00', 350000),
(1, '2026-05-20 18:20:00', 15000);

-- Insertar Detalles de Ordenes
INSERT INTO detalles_orden (orden_id, producto_id, cantidad, precio) VALUES 
(1, 1, 1, 45000), -- Juan compro 1 audifono
(1, 3, 1, 15000), -- Juan compro 1 polera
(2, 2, 1, 350000),-- Maria compro 1 tele
(3, 3, 1, 15000);  -- Juan compro otra polera

-- Insertar Pagos
INSERT INTO pagos (orden_id, fecha_pago, monto, estado) VALUES 
(1, '2026-05-10 14:31:00', 60000, 'COMPLETADO'),
(2, '2026-05-15 11:02:00', 350000, 'COMPLETADO'),
(3, '2026-05-20 18:22:00', 15000, 'COMPLETADO');