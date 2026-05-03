-- ============================================
-- STORE MANAGEMENT SYSTEM
-- Initial schema for PostgreSQL
-- ============================================

-- ============================================
-- 1. ROLES
-- ============================================
CREATE TABLE roles (
    id_rol BIGSERIAL PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL UNIQUE,
    descripcion VARCHAR(255),
    activo BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ============================================
-- 2. USUARIOS
-- ============================================
CREATE TABLE usuarios (
    id_usuario BIGSERIAL PRIMARY KEY,
    id_rol BIGINT NOT NULL,
    nombre_completo VARCHAR(150) NOT NULL,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(120) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    activo BOOLEAN NOT NULL DEFAULT TRUE,
    ultimo_acceso TIMESTAMP NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_usuarios_roles
        FOREIGN KEY (id_rol) REFERENCES roles(id_rol)
);

-- ============================================
-- 3. CATEGORIAS DE PRODUCTO
-- ============================================
CREATE TABLE categorias_producto (
    id_categoria_producto BIGSERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL UNIQUE,
    descripcion TEXT,
    activo BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ============================================
-- 4. PRODUCTOS
-- ============================================
CREATE TABLE productos (
    id_producto BIGSERIAL PRIMARY KEY,
    id_categoria_producto BIGINT NOT NULL,
    nombre VARCHAR(150) NOT NULL,
    descripcion TEXT,
    precio_compra NUMERIC(12,2) NOT NULL CHECK (precio_compra >= 0),
    precio_venta NUMERIC(12,2) NOT NULL CHECK (precio_venta >= 0),
    stock_actual INTEGER NOT NULL DEFAULT 0 CHECK (stock_actual >= 0),
    stock_minimo INTEGER NOT NULL DEFAULT 0 CHECK (stock_minimo >= 0),
    activo BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_productos_categoria
        FOREIGN KEY (id_categoria_producto) REFERENCES categorias_producto(id_categoria_producto)
);

-- ============================================
-- 5. PROVEEDORES
-- ============================================
CREATE TABLE proveedores (
    id_proveedor BIGSERIAL PRIMARY KEY,
    nombre_razon_social VARCHAR(150) NOT NULL,
    telefono VARCHAR(30) NOT NULL,
    email VARCHAR(120),
    direccion TEXT,
    observaciones TEXT,
    activo BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ============================================
-- 6. METODOS DE PAGO
-- ============================================
CREATE TABLE metodos_pago (
    id_metodo_pago BIGSERIAL PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL UNIQUE,
    descripcion TEXT,
    activo BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ============================================
-- 7. CATEGORIAS DE GASTO
-- ============================================
CREATE TABLE categorias_gasto (
    id_categoria_gasto BIGSERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL UNIQUE,
    descripcion TEXT,
    activo BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ============================================
-- 8. COMPRAS
-- ============================================
CREATE TABLE compras (
    id_compra BIGSERIAL PRIMARY KEY,
    id_proveedor BIGINT NOT NULL,
    id_usuario BIGINT NOT NULL,
    fecha_compra DATE NOT NULL DEFAULT CURRENT_DATE,
    total NUMERIC(12,2) NOT NULL CHECK (total >= 0),
    estado VARCHAR(30) NOT NULL DEFAULT 'registrada',
    observaciones TEXT,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_compras_proveedor
        FOREIGN KEY (id_proveedor) REFERENCES proveedores(id_proveedor),
    CONSTRAINT fk_compras_usuario
        FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario),
    CONSTRAINT chk_compras_estado
        CHECK (estado IN ('registrada', 'anulada'))
);

-- ============================================
-- 9. DETALLE COMPRA
-- ============================================
CREATE TABLE detalle_compra (
    id_detalle_compra BIGSERIAL PRIMARY KEY,
    id_compra BIGINT NOT NULL,
    id_producto BIGINT NOT NULL,
    cantidad INTEGER NOT NULL CHECK (cantidad > 0),
    costo_unitario NUMERIC(12,2) NOT NULL CHECK (costo_unitario >= 0),
    subtotal NUMERIC(12,2) NOT NULL CHECK (subtotal >= 0),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_detalle_compra_compra
        FOREIGN KEY (id_compra) REFERENCES compras(id_compra) ON DELETE CASCADE,
    CONSTRAINT fk_detalle_compra_producto
        FOREIGN KEY (id_producto) REFERENCES productos(id_producto)
);

-- ============================================
-- 10. VENTAS
-- ============================================
CREATE TABLE ventas (
    id_venta BIGSERIAL PRIMARY KEY,
    id_usuario BIGINT NOT NULL,
    id_metodo_pago BIGINT NOT NULL,
    fecha_venta DATE NOT NULL DEFAULT CURRENT_DATE,
    total NUMERIC(12,2) NOT NULL CHECK (total >= 0),
    estado VARCHAR(30) NOT NULL DEFAULT 'registrada',
    observaciones TEXT,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_ventas_usuario
        FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario),
    CONSTRAINT fk_ventas_metodo_pago
        FOREIGN KEY (id_metodo_pago) REFERENCES metodos_pago(id_metodo_pago),
    CONSTRAINT chk_ventas_estado
        CHECK (estado IN ('registrada', 'cancelada'))
);

-- ============================================
-- 11. DETALLE VENTA
-- ============================================
CREATE TABLE detalle_venta (
    id_detalle_venta BIGSERIAL PRIMARY KEY,
    id_venta BIGINT NOT NULL,
    id_producto BIGINT NOT NULL,
    cantidad INTEGER NOT NULL CHECK (cantidad > 0),
    precio_unitario NUMERIC(12,2) NOT NULL CHECK (precio_unitario >= 0),
    subtotal NUMERIC(12,2) NOT NULL CHECK (subtotal >= 0),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_detalle_venta_venta
        FOREIGN KEY (id_venta) REFERENCES ventas(id_venta) ON DELETE CASCADE,
    CONSTRAINT fk_detalle_venta_producto
        FOREIGN KEY (id_producto) REFERENCES productos(id_producto)
);

-- ============================================
-- 12. GASTOS
-- ============================================
CREATE TABLE gastos (
    id_gasto BIGSERIAL PRIMARY KEY,
    id_categoria_gasto BIGINT NOT NULL,
    id_usuario BIGINT NOT NULL,
    fecha_gasto DATE NOT NULL DEFAULT CURRENT_DATE,
    monto NUMERIC(12,2) NOT NULL CHECK (monto >= 0),
    descripcion TEXT NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_gastos_categoria
        FOREIGN KEY (id_categoria_gasto) REFERENCES categorias_gasto(id_categoria_gasto),
    CONSTRAINT fk_gastos_usuario
        FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario)
);

-- ============================================
-- 13. MOVIMIENTOS DE INVENTARIO
-- ============================================
CREATE TABLE movimientos_inventario (
    id_movimiento BIGSERIAL PRIMARY KEY,
    id_producto BIGINT NOT NULL,
    id_usuario BIGINT NOT NULL,
    tipo_movimiento VARCHAR(30) NOT NULL,
    cantidad INTEGER NOT NULL CHECK (cantidad > 0),
    stock_anterior INTEGER NOT NULL CHECK (stock_anterior >= 0),
    stock_nuevo INTEGER NOT NULL CHECK (stock_nuevo >= 0),
    referencia_tipo VARCHAR(30) NOT NULL,
    referencia_id BIGINT,
    motivo TEXT,
    fecha_movimiento TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_movimientos_producto
        FOREIGN KEY (id_producto) REFERENCES productos(id_producto),
    CONSTRAINT fk_movimientos_usuario
        FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario),
    CONSTRAINT chk_tipo_movimiento
        CHECK (tipo_movimiento IN (
            'entrada_compra',
            'salida_venta',
            'ajuste_entrada',
            'ajuste_salida',
            'reversa_cancelacion'
        )),
    CONSTRAINT chk_referencia_tipo
        CHECK (referencia_tipo IN (
            'compra',
            'venta',
            'ajuste',
            'cancelacion'
        ))
);

-- ============================================
-- 14. BITACORA DE EVENTOS
-- ============================================
CREATE TABLE bitacora_eventos (
    id_evento BIGSERIAL PRIMARY KEY,
    id_usuario BIGINT NOT NULL,
    modulo VARCHAR(50) NOT NULL,
    accion VARCHAR(50) NOT NULL,
    descripcion TEXT NOT NULL,
    entidad_afectada VARCHAR(50),
    entidad_id BIGINT,
    fecha_evento TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_bitacora_usuario
        FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario)
);

-- ============================================
-- 15. INDICES INICIALES
-- ============================================
CREATE INDEX idx_usuarios_id_rol ON usuarios(id_rol);
CREATE INDEX idx_productos_id_categoria_producto ON productos(id_categoria_producto);
CREATE INDEX idx_compras_id_proveedor ON compras(id_proveedor);
CREATE INDEX idx_compras_id_usuario ON compras(id_usuario);
CREATE INDEX idx_detalle_compra_id_compra ON detalle_compra(id_compra);
CREATE INDEX idx_detalle_compra_id_producto ON detalle_compra(id_producto);
CREATE INDEX idx_ventas_id_usuario ON ventas(id_usuario);
CREATE INDEX idx_ventas_id_metodo_pago ON ventas(id_metodo_pago);
CREATE INDEX idx_detalle_venta_id_venta ON detalle_venta(id_venta);
CREATE INDEX idx_detalle_venta_id_producto ON detalle_venta(id_producto);
CREATE INDEX idx_gastos_id_categoria_gasto ON gastos(id_categoria_gasto);
CREATE INDEX idx_gastos_id_usuario ON gastos(id_usuario);
CREATE INDEX idx_movimientos_id_producto ON movimientos_inventario(id_producto);
CREATE INDEX idx_movimientos_id_usuario ON movimientos_inventario(id_usuario);
CREATE INDEX idx_bitacora_id_usuario ON bitacora_eventos(id_usuario);