-- 1. Tabla de Categorias
CREATE TABLE categorias (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL
);

-- 2. Tabla de Clientes
CREATE TABLE clientes (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE
);

-- 3. Tabla de Productos
CREATE TABLE productos (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    precio NUMERIC NOT NULL CHECK (precio > 0),
    categoria_id INT REFERENCES categorias(id)
);

-- 4. Tabla de Ordenes (Ventas)
CREATE TABLE ordenes (
    id SERIAL PRIMARY KEY,
    cliente_id INT REFERENCES clientes(id),
    fecha_orden TIMESTAMP NOT NULL,
    total NUMERIC NOT NULL CHECK (total >= 0)
);

-- 5. Tabla de Detalles de la Orden
CREATE TABLE detalles_orden (
    id SERIAL PRIMARY KEY,
    orden_id INT REFERENCES ordenes(id),
    producto_id INT REFERENCES productos(id),
    cantidad INT NOT NULL CHECK (cantidad > 0),
    precio NUMERIC NOT NULL CHECK (precio >= 0)
);

-- 6. Tabla de Pagos
CREATE TABLE pagos (
    id SERIAL PRIMARY KEY,
    orden_id INT REFERENCES ordenes(id),
    fecha_pago TIMESTAMP NOT NULL,
    monto NUMERIC NOT NULL CHECK (monto > 0),
    estado VARCHAR(50) NOT NULL
);

-- 7. Tabla de Inventario
CREATE TABLE inventario (
    producto_id INT PRIMARY KEY REFERENCES productos(id),
    stock INT NOT NULL CHECK (stock >= 0)
);

-- Indices sugeridos para acelerar las busquedas frecuentes
CREATE INDEX index_productos_nombre ON productos(nombre);
CREATE INDEX index_productos_categoria ON productos(categoria_id);