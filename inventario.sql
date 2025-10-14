-- Modelo de Datos: Sistema de Inventario Simple

-- Tabla para almacenar los productos y su stock
CREATE TABLE productos (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion TEXT,
    precio NUMERIC(10, 2) NOT NULL CHECK (precio > 0),
    stock_disponible INT NOT NULL CHECK (stock_disponible >= 0),
    fecha_creacion TIMESTAMPTZ DEFAULT NOW(),
    fecha_actualizacion TIMESTAMPTZ DEFAULT NOW()
);

-- Tabla para registrar cada venta realizada
CREATE TABLE ventas (
    id SERIAL PRIMARY KEY,
    producto_id INT REFERENCES productos(id),
    cantidad_vendida INT NOT NULL CHECK (cantidad_vendida > 0),
    monto_total NUMERIC(10, 2),
    fecha_venta TIMESTAMPTZ DEFAULT NOW()
);

-- Tabla para auditar los cambios de precio en los productos
CREATE TABLE auditoria_precios (
    id SERIAL PRIMARY KEY,
    producto_id INT REFERENCES productos(id),
    precio_anterior NUMERIC(10, 2),
    precio_nuevo NUMERIC(10, 2),
    fecha_cambio TIMESTAMPTZ DEFAULT NOW()
);

-- Insertar datos de ejemplo
INSERT INTO productos (nombre, descripcion, precio, stock_disponible)
VALUES
    ('Laptop Pro X', 'Laptop de alto rendimiento', 1500.00, 50),
    ('Mouse Inalámbrico', 'Mouse ergonómico', 25.50, 200);