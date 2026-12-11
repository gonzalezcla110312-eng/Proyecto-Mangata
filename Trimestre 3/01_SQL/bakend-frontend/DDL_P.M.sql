-- ============================================
-- PROYECTO MANGATÁ - LOGICLAB-- DDL: DEFINICIÓN 
-- ============================================
USE LogicLab;

-- 1. ROLES

CREATE TABLE IF NOT EXISTS roles (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL UNIQUE
);

-- 2. TIPOS DE DOCUMENTO

CREATE TABLE IF NOT EXISTS tipo_documento (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(80) NOT NULL UNIQUE
);

-- 3. CATEGORIAS

CREATE TABLE IF NOT EXISTS categorias (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(80) NOT NULL UNIQUE
);

-- 4. USUARIOS

CREATE TABLE IF NOT EXISTS usuarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    email VARCHAR(120) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    nombre VARCHAR(80) NOT NULL,
    apellido VARCHAR(80) NOT NULL,
    rol_id INT NOT NULL,
    tipo_documento_id INT NULL,
    activo TINYINT(1) NOT NULL DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT fk_usuarios_roles
        FOREIGN KEY (rol_id) REFERENCES roles(id),

    CONSTRAINT fk_usuarios_tipo_documento
        FOREIGN KEY (tipo_documento_id)
        REFERENCES tipo_documento(id)
);

-- 5. MESAS

CREATE TABLE IF NOT EXISTS mesas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    numero INT NOT NULL UNIQUE,
    estado ENUM(
        'LIBRE',
        'OCUPADA',
        'INACTIVA'
    ) NOT NULL DEFAULT 'LIBRE',
    activa TINYINT(1) NOT NULL DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP
);

-- 6. RESERVACIONES

CREATE TABLE IF NOT EXISTS reservaciones (
    id INT AUTO_INCREMENT PRIMARY KEY,
    mesa_id INT NOT NULL,
    nombre_cliente VARCHAR(120) NOT NULL,
    email_cliente VARCHAR(120),
    telefono_cliente VARCHAR(30),
    fecha DATE NOT NULL,
    hora TIME NOT NULL,
    personas INT NOT NULL,
    estado ENUM(
        'PENDIENTE',
        'CONFIRMADA',
        'CANCELADA',
        'ATENDIDA'
    ) NOT NULL DEFAULT 'PENDIENTE',
    observaciones VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT fk_reservaciones_mesa
        FOREIGN KEY (mesa_id) REFERENCES mesas(id)
);

-- 7. PLATILLOS

CREATE TABLE IF NOT EXISTS platillos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(120) NOT NULL,
    descripcion VARCHAR(255),
    precio DECIMAL(10,2) NOT NULL,
    categoria_id INT NULL,
    imagen_url VARCHAR(255),
    activo TINYINT(1) NOT NULL DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT fk_platillos_categoria
        FOREIGN KEY (categoria_id)
        REFERENCES categorias(id)
);

-- 8. ESTADOS DE PEDIDOS

CREATE TABLE IF NOT EXISTS estados_pedidos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL UNIQUE,
    descripcion VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP
);

-- 9. PEDIDOS

CREATE TABLE IF NOT EXISTS pedidos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    mesa_id INT NOT NULL,
    usuario_id INT NOT NULL,
    estado_id INT NOT NULL,
    total DECIMAL(10,2) NOT NULL DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT fk_pedidos_mesas
        FOREIGN KEY (mesa_id) REFERENCES mesas(id),

    CONSTRAINT fk_pedidos_usuarios
        FOREIGN KEY (usuario_id) REFERENCES usuarios(id),

    CONSTRAINT fk_pedidos_estado
        FOREIGN KEY (estado_id)
        REFERENCES estados_pedidos(id)
);

-- 10. DETALLES DE PEDIDOS

CREATE TABLE IF NOT EXISTS pedido_detalles (
    id INT AUTO_INCREMENT PRIMARY KEY,
    pedido_id INT NOT NULL,
    platillo_id INT NOT NULL,
    cantidad INT NOT NULL,
    precio_unitario DECIMAL(10,2) NOT NULL,
    subtotal DECIMAL(10,2) NOT NULL,
    notas VARCHAR(255),

    CONSTRAINT fk_detalle_pedido
        FOREIGN KEY (pedido_id) REFERENCES pedidos(id),

    CONSTRAINT fk_detalle_platillo
        FOREIGN KEY (platillo_id) REFERENCES platillos(id)
);

-- 11. MENUS DEL DIA

CREATE TABLE IF NOT EXISTS menus_dia (
    id INT AUTO_INCREMENT PRIMARY KEY,
    fecha DATE NOT NULL UNIQUE,
    publicado TINYINT(1) NOT NULL DEFAULT 1,
    created_by INT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT fk_menus_dia_usuario
        FOREIGN KEY (created_by) REFERENCES usuarios(id)
);

-- 12. ELEMENTOS DEL MENU DEL DIA

CREATE TABLE IF NOT EXISTS menu_dia_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    menu_id INT NOT NULL,
    platillo_id INT NOT NULL,
    orden INT NOT NULL DEFAULT 0,

    CONSTRAINT uq_menu_dia_items
        UNIQUE (menu_id, platillo_id),

    CONSTRAINT fk_menu_dia_items_menu
        FOREIGN KEY (menu_id)
        REFERENCES menus_dia(id)
        ON DELETE CASCADE,

    CONSTRAINT fk_menu_dia_items_platillo
        FOREIGN KEY (platillo_id)
        REFERENCES platillos(id)
);

-- 13. TIPOS DE PQRSF

CREATE TABLE IF NOT EXISTS TipoPQRSF (
    id_TipoPQRSF INT AUTO_INCREMENT PRIMARY KEY,
    TipoPQRSF VARCHAR(50) NOT NULL UNIQUE,
    DescripcionTipo VARCHAR(100),
    activo TINYINT(1) NOT NULL DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 14. REGISTROS PQRSF

CREATE TABLE IF NOT EXISTS RegistroPQRSF (
    id_Registro_PQRSF INT AUTO_INCREMENT PRIMARY KEY,
    id_TipoPQRSF INT NOT NULL,
    nombre_cliente VARCHAR(120) NOT NULL,
    apellido_cliente VARCHAR(120) NOT NULL,
    email_cliente VARCHAR(120) NOT NULL,
    telefono_cliente VARCHAR(30),
    asunto VARCHAR(255) NOT NULL,
    mensaje TEXT NOT NULL,
    estado ENUM(
        'PENDIENTE',
        'EN_PROCESO',
        'RESUELTO',
        'CERRADO'
    ) NOT NULL DEFAULT 'PENDIENTE',
    respuesta TEXT,
    atendido_por INT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT fk_pqrsf_tipo
        FOREIGN KEY (id_TipoPQRSF)
        REFERENCES TipoPQRSF(id_TipoPQRSF),

    CONSTRAINT fk_pqrsf_usuario
        FOREIGN KEY (atendido_por)
        REFERENCES usuarios(id)
);



SHOW TABLES;