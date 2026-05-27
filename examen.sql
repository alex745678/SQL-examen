DROP DATABASE IF EXISTS evaluacion_mysql; 
CREATE DATABASE evaluacion_mysql;
USE evaluacion_mysql;

CREATE TABLE categorias (
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nombre_categoria VARCHAR(100) NOT NULL
);

CREATE TABLE subcategorias (
    id_subcategoria INT AUTO_INCREMENT PRIMARY KEY,
    nombre_subcategoria VARCHAR(100) NOT NULL,
    id_categoria INT NOT NULL,
    FOREIGN KEY (id_categoria) REFERENCES categorias(id_categoria)
);

CREATE TABLE proveedores (
    id_proveedor INT AUTO_INCREMENT PRIMARY KEY,
    nit VARCHAR(50) NOT NULL,
    nombre_proveedor VARCHAR(100) NOT NULL
);

CREATE TABLE productos (
    id_producto INT AUTO_INCREMENT PRIMARY KEY,
    nombre_producto VARCHAR(100) NOT NULL,
    precio INT NOT NULL,
    fecha_registro DATE NOT NULL,
    id_subcategoria INT NOT NULL,
    id_proveedor INT NOT NULL,
    FOREIGN KEY (id_subcategoria) REFERENCES subcategorias(id_subcategoria),
    FOREIGN KEY (id_proveedor) REFERENCES proveedores(id_proveedor)
);

CREATE TABLE clientes (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nombre_cliente VARCHAR(100) NOT NULL
);

CREATE TABLE administradores (
    id_administrador INT AUTO_INCREMENT PRIMARY KEY,
    nombre_administrador VARCHAR(100) NOT NULL
);

CREATE TABLE ventas (
    id_venta INT AUTO_INCREMENT PRIMARY KEY,
    fecha_venta DATE NOT NULL,
    total INT NOT NULL,
    id_cliente INT NOT NULL,
    id_administrador INT NOT NULL,
    FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente),
    FOREIGN KEY (id_administrador) REFERENCES administradores(id_administrador)
);

CREATE TABLE detalles_ventas (
    id_detalle INT AUTO_INCREMENT PRIMARY KEY,
    id_venta INT NOT NULL,
    id_producto INT NOT NULL,
    cantidad INT NOT NULL,
    precio_unitario INT NOT NULL,
    subtotal INT NOT NULL,
    FOREIGN KEY (id_venta) REFERENCES ventas(id_venta),
    FOREIGN KEY (id_producto) REFERENCES productos(id_producto)
);


INSERT INTO categorias (nombre_categoria) VALUES 
('Hogar'), 
('Tecnología');

INSERT INTO subcategorias (nombre_subcategoria, id_categoria) VALUES 
('Cocina', 1), 
('Audio', 2);

INSERT INTO proveedores (nit, nombre_proveedor) VALUES 
('900.123.456-1', 'Oster Colombia'),
('800.987.654-2', 'Sony Electronics');

INSERT INTO productos (nombre_producto, precio, fecha_registro, id_subcategoria, id_proveedor) VALUES 
('Licuadora Oster', 20000, '2026-05-27', 1, 1),
('Audífonos Sony', 40000, '2026-07-25', 2, 2);

INSERT INTO clientes (nombre_cliente) VALUES 
('Daniel Martínez'),
('Juan Pérez');

INSERT INTO administradores (nombre_administrador) VALUES 
('Carlos Administrador');

INSERT INTO ventas (fecha_venta, total, id_cliente, id_administrador) VALUES 
('2026-05-27', 60000, 1, 1);

INSERT INTO detalles_ventas (id_venta, id_producto, cantidad, precio_unitario, subtotal) VALUES 
(1, 1, 1, 20000, 20000), 
(1, 2, 1, 40000, 40000); 

SELECT 
    p.nombre_producto AS producto,
    c.nombre_categoria AS categoria,
    s.nombre_subcategoria AS subcategoria
FROM productos AS p
INNER JOIN subcategorias AS s ON p.id_subcategoria = s.id_subcategoria
INNER JOIN categorias AS c ON s.id_categoria = c.id_categoria
ORDER BY p.fecha_registro DESC;


SELECT 
    cl.nombre_cliente AS cliente,
    adm.nombre_administrador AS administrador,
    v.total AS total,
    v.fecha_venta AS fecha
FROM ventas AS v
INNER JOIN clientes AS cl ON v.id_cliente = cl.id_cliente
INNER JOIN administradores AS adm ON v.id_administrador = adm.id_administrador
ORDER BY v.fecha_venta DESC;


SELECT 
    p.nombre_producto AS producto,
    dv.cantidad AS cantidad,
    dv.precio_unitario AS precio_unitario,
    dv.subtotal AS subtotal
FROM detalles_ventas AS dv
INNER JOIN productos AS p ON dv.id_producto = p.id_producto
WHERE dv.id_venta = 1;


SELECT 
    p.nombre_producto AS producto,
    pr.nombre_proveedor AS proveedor, 
    pr.nit AS nit
FROM productos AS p
INNER JOIN proveedores AS pr ON p.id_proveedor = pr.id_proveedor;


SELECT 
    c.nombre_categoria AS categoria,
    sum(dv.subtotal) AS total_vendido
FROM detalles_ventas AS dv
INNER JOIN productos AS p ON dv.id_producto = p.id_producto
INNER JOIN subcategorias AS s ON p.id_subcategoria = s.id_subcategoria
INNER JOIN categorias AS c ON s.id_categoria = c.id_categoria
GROUP BY c.nombre_categoria;