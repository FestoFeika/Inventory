CREATE DATABASE inventario
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE inventario;

-- Tabla clientes
CREATE TABLE Clientes (
    rut VARCHAR(12) NOT NULL,
    nombre VARCHAR(80) NOT NULL,
    apellido VARCHAR(80) NOT NULL,
    direccion VARCHAR(180) NOT NULL,
    CONSTRAINT pk_clientes PRIMARY KEY (rut)
) ENGINE=InnoDB;

-- Tabla trabajadores
CREATE TABLE Trabajadores (
    id_trabajador INT UNSIGNED NOT NULL AUTO_INCREMENT,
    rut VARCHAR(12) NOT NULL,
    nombre VARCHAR(80) NOT NULL,
    apellido VARCHAR(80) NOT NULL,
    direccion VARCHAR(180) NOT NULL,
    CONSTRAINT pk_trabajadores PRIMARY KEY (id_trabajador),
    CONSTRAINT uq_trabajadores_rut UNIQUE (rut)
) ENGINE=InnoDB;

-- Tabla Productos
CREATE TABLE Productos (
    sku VARCHAR(40) NOT NULL,
    nombre VARCHAR(120) NOT NULL,
    detalle VARCHAR(255) NULL,
    marca VARCHAR(80) NOT NULL,
    CONSTRAINT pk_productos PRIMARY KEY (sku)
) ENGINE=InnoDB;

-- Tabla Detalle Productos (Para tener cantidad de los productos)
CREATE TABLE Detalle_Productos (
    sku VARCHAR(40) NOT NULL,
    cantidad INT UNSIGNED NOT NULL DEFAULT 0,
    CONSTRAINT pk_detalle_productos PRIMARY KEY (sku),
    CONSTRAINT fk_detalle_productos_sku
        FOREIGN KEY (sku) REFERENCES Productos (sku)
        ON UPDATE CASCADE
        ON DELETE CASCADE
) ENGINE=InnoDB;

-- Tabla Bodega
CREATE TABLE Bodega (
    seccion VARCHAR(40) NOT NULL,
    id_trabajador INT UNSIGNED NOT NULL,
    CONSTRAINT pk_bodega PRIMARY KEY (seccion),
    CONSTRAINT fk_bodega_trabajador
        FOREIGN KEY (id_trabajador) REFERENCES Trabajadores (id_trabajador)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) ENGINE=InnoDB;

-- Detalle Bodega (Tener el inventario de cada bodega)
CREATE TABLE Detalle_Bodega (
    seccion VARCHAR(40) NOT NULL,
    sku VARCHAR(40) NOT NULL,
    cantidad INT UNSIGNED NOT NULL DEFAULT 0,
    CONSTRAINT pk_detalle_bodega PRIMARY KEY (seccion, sku),
    CONSTRAINT fk_detalle_bodega_seccion
        FOREIGN KEY (seccion) REFERENCES Bodega (seccion)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_detalle_bodega_sku
        FOREIGN KEY (sku) REFERENCES Productos (sku)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) ENGINE=InnoDB;

-- Tabla Pedidos
CREATE TABLE Pedidos (
    id_pedido BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    fecha DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    rut_cliente VARCHAR(12) NOT NULL,
    id_trabajador INT UNSIGNED NOT NULL,
    CONSTRAINT pk_pedidos PRIMARY KEY (id_pedido),
    CONSTRAINT fk_pedidos_cliente
        FOREIGN KEY (rut_cliente) REFERENCES Clientes (rut)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_pedidos_trabajador
        FOREIGN KEY (id_trabajador) REFERENCES Trabajadores (id_trabajador)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
) ENGINE=InnoDB;

-- Detalle Pedidos
CREATE TABLE Detalle_Pedidos (
    id_pedido BIGINT UNSIGNED NOT NULL,
    sku VARCHAR(40) NOT NULL,
    cantidad INT UNSIGNED NOT NULL,
    CONSTRAINT pk_detalle_pedidos PRIMARY KEY (id_pedido, sku),
    CONSTRAINT fk_detalle_pedidos_pedido
        FOREIGN KEY (id_pedido) REFERENCES Pedidos (id_pedido)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_detalle_pedidos_producto
        FOREIGN KEY (sku) REFERENCES Productos (sku)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT chk_detalle_pedidos_cantidad CHECK (cantidad > 0)
) ENGINE=InnoDB;

-- Movimientos (Para movimientos de bodega (Interno o venta))
CREATE TABLE Movimientos (
    id_movimiento BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    tipo ENUM('INTERNO', 'VENTA') NOT NULL,
    fecha DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    id_trabajador INT UNSIGNED NOT NULL,
    sku VARCHAR(40) NOT NULL,
    seccion VARCHAR(40) NOT NULL,
    cantidad INT UNSIGNED NOT NULL,
    detalle VARCHAR(255) NULL,
    id_pedido BIGINT UNSIGNED NULL,
    CONSTRAINT pk_movimientos PRIMARY KEY (id_movimiento),
    CONSTRAINT fk_movimientos_trabajador
        FOREIGN KEY (id_trabajador) REFERENCES Trabajadores (id_trabajador)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_movimientos_producto
        FOREIGN KEY (sku) REFERENCES Productos (sku)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_movimientos_bodega
        FOREIGN KEY (seccion) REFERENCES Bodega (seccion)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_movimientos_pedido
        FOREIGN KEY (id_pedido) REFERENCES Pedidos (id_pedido)
        ON UPDATE CASCADE
        ON DELETE SET NULL,
    CONSTRAINT chk_movimientos_cantidad CHECK (cantidad > 0)
) ENGINE=InnoDB;