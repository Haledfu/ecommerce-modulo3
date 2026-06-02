Proyecto E-commerce - Modulo 3

Este repositorio contiene el diseño e implementacion de la base de datos para una tienda en linea utilizando PostgreSQL.

Estructura del Proyecto

1) schema.sql: Definicion de las 7 tablas (Categorias, Clientes, Productos, Ordenes, Detalles de Ordenes, Pagos e Inventario), restricciones de integridad y creacion de indices.
2) seed.sql: Set de datos ficticios iniciales para realizar las pruebas.
3) queries.sql: Las 10 consultas de reporteria solicitadas y la transaccion que simula una venta con descuento de stock.
4) diagrama er.png: Diagrama de Entidad-Relacion exportado desde dbdiagram.io

Instrucciones de Uso

1. Ejecutar schema.sql en pgAdmin o la terminal para estructurar la base de datos.
2. Ejecutar seed.sql para poblar las tablas con los datos de prueba.
3. Ejecutar las consultas de queries.sql para verificar los reportes y la transaccion.

Resultados Esperados

Al ejecutar las consultas y la transaccion en queries.sql, se obtienen los siguientes resultados basados en los datos de seed.sql:

-Consultas de Filtro y JOIN (1 al 5):Retornan las filas exactas que coinciden con los criterios. Por ejemplo, la consulta 4 muestra los 5 productos de la tienda con su respectiva categoria alineada.

-Metricas de Venta (6 al 8):

  -El total recaudado (Consulta 6) devuelve $425.000 (la suma exacta de las tres ordenes iniciales).

  -El gasto por cliente (Consulta 8) muestra que Juan Perez lidera en visitas con $75.000 gastados en total y Maria Soto registra $350.000.

  -Alerta de Stock (Consulta 9): Retorna unicamente la Lampara de Velador, ya que es el unico producto que inicia con un stock menor a 5 unidades (tiene 2).

  -Subconsulta (Consulta 10): Retorna los productos Jeans Azules y Lampara de Velador, identificando correctamente que ninguno cuenta con ventas registradas en el historico.

  -Resultado de la Transaccion: La base de datos registra con exito la nueva orden numero 4 para el cliente Carlos Munoz y actualiza automaticamente el inventario de Audifonos Bluetooth, rebajando su stock de 20 a 19 unidades.