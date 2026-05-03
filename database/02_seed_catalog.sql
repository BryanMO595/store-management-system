-- ROLES
INSERT INTO roles (nombre, descripcion) VALUES
('administrador', 'Acceso total al sistema'),
('empleado', 'Acceso operativo limitado');

-- METODOS DE PAGO
INSERT INTO metodos_pago (nombre, descripcion) VALUES
('efectivo', 'Pago en efectivo'),
('tarjeta', 'Pago con tarjeta'),
('transferencia', 'Pago mediante transferencia');

-- CATEGORIAS DE GASTO
INSERT INTO categorias_gasto (nombre, descripcion) VALUES
('mercancia', 'Compra de mercancía'),
('servicios', 'Pago de servicios'),
('renta', 'Pago de renta'),
('transporte', 'Gastos de transporte'),
('mantenimiento', 'Gastos de mantenimiento'),
('administrativos', 'Gastos administrativos');

-- CATEGORIAS DE PRODUCTO
INSERT INTO categorias_producto (nombre, descripcion) VALUES
('abarrotes', 'Productos generales de abarrotes'),
('bebidas', 'Bebidas y refrescos'),
('limpieza', 'Productos de limpieza'),
('papeleria', 'Artículos de papelería');