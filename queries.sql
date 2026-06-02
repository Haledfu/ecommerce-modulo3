-- CONSULTAS

-- 1. Filtro basico: Buscar productos de una categoria especifica (ej. Categoria 1)
SELECT * FROM productos 
WHERE categoria_id = 1;

-- 2. Filtro con ordenamiento: Mostrar los 3 productos mas caros de la tienda
SELECT * FROM productos 
ORDER BY precio DESC 
LIMIT 3;

-- 3. Coincidencia parcial: Buscar clientes con correos que sean 'gmail.com'
SELECT * FROM clientes 
WHERE email LIKE '%@gmail.com';

-- 4. JOIN simple: Mostrar el nombre de cada producto junto al de su categoría
SELECT p.nombre AS producto, c.nombre AS categoria 
FROM productos p
JOIN categorias c ON p.categoria_id = c.id;

-- 5. JOIN multiple: Listar las ordenes con el nombre del cliente y el total pagado
SELECT o.id AS orden_id, cl.nombre AS cliente, o.fecha_orden, o.total 
FROM ordenes o
JOIN clientes cl ON o.cliente_id = cl.id;

-- 6. Agregar (SUM): Calcular el total de dinero recaudado por la tienda
SELECT SUM(total) AS total_recaudado FROM ordenes;

-- 7. Agregar (COUNT y GROUP BY): Saber cuantos productos hay por categoria
SELECT c.nombre AS categoria, COUNT(p.id) AS cantidad_productos
FROM categorias c
LEFT JOIN productos p ON c.id = p.categoria_id
GROUP BY c.nombre;

-- 8. Metrica de cliente (SUM y GROUP BY): Calcular cuanto ha gastado cada cliente
SELECT cl.nombre AS cliente, SUM(o.total) AS total_gastado
FROM clientes cl
JOIN ordenes o ON cl.id = o.cliente_id
GROUP BY cl.nombre;

-- 9. Alerta de Stock: Mostrar productos con menos de 5 unidades en el inventario
SELECT p.nombre, i.stock 
FROM productos p
JOIN inventario i ON p.id = i.producto_id
WHERE i.stock < 5;

-- 10. Subconsulta: Productos que nunca se han vendido (no estan en detalles_orden)
SELECT nombre FROM productos 
WHERE id NOT IN (SELECT DISTINCT producto_id FROM detalles_orden);


--SIMULACION DE VENTA Y DESCUENTO DE STOCK--

BEGIN;

-- 1. Crear la cabecera de la orden para el cliente
INSERT INTO ordenes (cliente_id, fecha_orden, total) 
VALUES (3, '2026-06-01 20:50:00', 45000);

-- 2. Insertar el detalle de la compra (Producto 1)
INSERT INTO detalles_orden (orden_id, producto_id, cantidad, precio) 
VALUES (CURRVAL('ordenes_id_seq'), 1, 1, 45000);

-- 3. Descontar 1 unidad del inventario
UPDATE inventario 
SET stock = stock - 1 
WHERE producto_id = 1;

COMMIT;