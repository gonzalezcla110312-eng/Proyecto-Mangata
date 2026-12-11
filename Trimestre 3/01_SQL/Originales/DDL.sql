CREATE DATABASE BD_LogicLab;
USE BD_LogicLab;

-- TIPO DOCUMENTO
CREATE TABLE Tipo_Documento(
id_Tipo_Documento INT AUTO_INCREMENT PRIMARY KEY,
Descripcion_Documento VARCHAR(50) NOT NULL,
Estado_Documento VARCHAR(50) NOT NULL
);

-- ROLES
CREATE TABLE Roles(
id_Roles_Usuarios INT AUTO_INCREMENT PRIMARY KEY,
Tipo_Rol VARCHAR(50) NOT NULL
);

-- USUARIOS
CREATE TABLE Usuarios_Restaurante(
id_Usuarios_Restaurante INT AUTO_INCREMENT PRIMARY KEY,
Nombre VARCHAR(50) NOT NULL,
Apellido VARCHAR(50) NOT NULL,
Contraseña_hash VARCHAR(255) NOT NULL,
id_Tipo_Documento INT,
id_Roles_Usuarios INT,
FOREIGN KEY (id_Tipo_Documento) REFERENCES Tipo_Documento(id_Tipo_Documento),
FOREIGN KEY (id_Roles_Usuarios) REFERENCES Roles(id_Roles_Usuarios)
);

-- MESAS
CREATE TABLE Mesas(
id_Mesas INT AUTO_INCREMENT PRIMARY KEY,
Numero_mesa INT,
Estado VARCHAR(50)
);

-- MÉTODO DE PAGO
CREATE TABLE MetodoPago(
id_MetodoPago INT AUTO_INCREMENT PRIMARY KEY,
Tarjeta_devito VARCHAR(10),
Tarjeta_credito VARCHAR(10),
Billetera_digital VARCHAR(10),
id_Usuarios_Restaurante INT,
FOREIGN KEY (id_Usuarios_Restaurante) REFERENCES Usuarios_Restaurante(id_Usuarios_Restaurante)
);

-- PLATOS
CREATE TABLE Platos(
id_Platos INT AUTO_INCREMENT PRIMARY KEY,
NombrePlato VARCHAR(50) NOT NULL,
Precio INT
);

-- CATEGORIA
CREATE TABLE Categoria(
id_Categoria INT AUTO_INCREMENT PRIMARY KEY,
NombreCategoria VARCHAR(50)
);

-- RELACIÓN
CREATE TABLE Platos_Categoria(
idPlatos_Categoria INT AUTO_INCREMENT PRIMARY KEY,
id_Platos INT,
id_Categoria INT,
FOREIGN KEY (id_Platos) REFERENCES Platos(id_Platos),
FOREIGN KEY (id_Categoria) REFERENCES Categoria(id_Categoria)
);

-- PRODUCTOS
CREATE TABLE Productos(
id_Productos INT AUTO_INCREMENT PRIMARY KEY,
Nombre_producto VARCHAR(50),
Unidad_Medida VARCHAR(50),
Cantidad_Actual INT,
Cantidad_Minima INT,
Estado VARCHAR(50),
id_Platos INT,
FOREIGN KEY (id_Platos) REFERENCES Platos(id_Platos)
);

-- INVENTARIO
CREATE TABLE Inventario(
id_Inventario INT AUTO_INCREMENT PRIMARY KEY,
Cantidad_Actual INT,
Estado VARCHAR(50),
id_Productos INT,
FOREIGN KEY (id_Productos) REFERENCES Productos(id_Productos)
);

-- PEDIDOS
CREATE TABLE Pedidos(
id_Pedidos INT AUTO_INCREMENT PRIMARY KEY,
Fecha_Pedido DATE,
EstadoPedido VARCHAR(50),
TotalPagar INT,
id_Usuarios_Restaurante INT,
id_MetodoPago INT,
FOREIGN KEY (id_Usuarios_Restaurante) REFERENCES Usuarios_Restaurante(id_Usuarios_Restaurante),
FOREIGN KEY (id_MetodoPago) REFERENCES MetodoPago(id_MetodoPago)
);

-- DETALLE PEDIDOS
CREATE TABLE Detalle_Pedidos(
id_Detalle_Pedidos INT AUTO_INCREMENT PRIMARY KEY,
CantidadPedido INT,
NotasEspeciales VARCHAR(100),
PrecioFinal INT,
id_Pedidos INT,
id_Platos INT,
FOREIGN KEY (id_Pedidos) REFERENCES Pedidos(id_Pedidos),
FOREIGN KEY (id_Platos) REFERENCES Platos(id_Platos)
);

-- MESAS PEDIDOS
CREATE TABLE Mesas_Pedidos(
id_Mesas_Pedidos INT AUTO_INCREMENT PRIMARY KEY,
id_Mesas INT,
id_Pedidos INT,
FOREIGN KEY (id_Mesas) REFERENCES Mesas(id_Mesas),
FOREIGN KEY (id_Pedidos) REFERENCES Pedidos(id_Pedidos)
);

-- PQRSF
CREATE TABLE TipoPQRSF(
id_TipoPQRSF INT AUTO_INCREMENT PRIMARY KEY,
TipoPQRSF VARCHAR(50),
DescripcionTipo VARCHAR(100),
id_Usuarios_Restaurante INT,
FOREIGN KEY (id_Usuarios_Restaurante) REFERENCES Usuarios_Restaurante(id_Usuarios_Restaurante)
);

CREATE TABLE RegistroPQRSF(
id_Registro_PQRSF INT AUTO_INCREMENT PRIMARY KEY,
id_TipoPQRSF INT,
FOREIGN KEY (id_TipoPQRSF) REFERENCES TipoPQRSF(id_TipoPQRSF)
);
