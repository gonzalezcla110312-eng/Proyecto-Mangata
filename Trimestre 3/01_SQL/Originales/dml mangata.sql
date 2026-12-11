-- Tipo Documento
INSERT INTO Tipo_Documento (id_tipo_documento, descripcion_documento, estado_Documento)VALUES 
('1', 'CC', 'Activo'),
('2', 'CC', 'Activo'),
('3', 'CC', 'Activo'),
('4', 'CC', 'Activo');

-- Roles
INSERT INTO Roles (id_roles_usuarios, tipo_rol) VALUES
(1,'Admin'),
(2,'cocinero'),
(3,'mesero'),
(4,'mesero');

-- Usuarios
CALL sp_registrar_usuario('Laura', 'Gomez', 'pass123', 1);
CALL sp_registrar_usuario('Andres', 'Martinez', 'abc123', 2);
CALL sp_registrar_usuario('Sofia', 'Ramirez', 'xyz789', 3);
CALL sp_registrar_usuario('Carlos', 'Diaz', 'clave456', 4);

-- Mesas
INSERT INTO Mesas (id_mesas, numero_mesa, estado) VALUES
(1, 1, 'libre'), 
(2, 2, 'ocupada'), 
(3, 3, 'libre'),
(4, 4, 'libre'),
(5, 5, 'libre'), 
(6, 6, 'ocupada'), 
(7, 7, 'libre'),
(8, 8, 'libre'),
(9, 9, 'libre'), 
(10, 10, 'ocupada'), 
(11, 11, 'libre'),
(12, 12, 'libre');

-- Método de pago
INSERT INTO MetodoPago (id_metodoPago, tarjeta_devito, tarjeta_credito, billetera_digital, id_usuarios_restaurante) VALUES 
(1,'Si','Si','No',1),
(2,'No','Si','Si',2),
(3,'Si','No','No',3),
(4,'No','Si','Si',4);

-- Platos
INSERT INTO Platos (id_platos, nombrePlato, precio) VALUES 
(1,'Churrasco', 35000),
(2,'Hamburguesa', 15000),
(3,'Corrientazo', 18000),
(4,'Jugo natural', 6000);

-- Categoría
INSERT INTO Categoria (id_categoria, nombreCategoria) VALUES 
(1,'Comida rápida'), 
(2,'Postres'), 
(3,'Jugos'),
(4,'Almuerzos');

-- Relación
INSERT INTO Platos_Categoria (idPlatos_categoria, id_Platos, id_Categoria) VALUES
(1, 1, 1),
(2, 2, 2),
(3, 3, 3),
(4, 4, 4);

-- Productos
INSERT INTO Productos (id_productos, nombre_producto, unidad_medida, cantidad_actual, cantidad_minima, Estado, id_Platos)VALUES 
(1,'Queso','Gramos',5000,500,'Activo',1),
(2,'Papa','Unidad',200,50,'Activo',3),
(3,'Salchicha','Unidad',300,50,'Activo',2),
(4,'Lechuga','Unidad',300,50,'Activo',2);

-- Inventario
INSERT INTO Inventario (id_inventario, cantidad_actual, estado, id_Productos) VALUES
( 1,5000,'Disponible',1),
( 2,200,'Disponible',2),
( 3,300,'Disponible',3),
( 4,300,'Disponible',4);
 
-- Pedidos
INSERT INTO Pedidos (id_pedidos, fecha_pedido, estadoPedido, totalPagar, id_usuarios_restaurante, id_metodoPago) VALUES 
(1,'2026-03-20','Activo',30000,1,1),
(2,'2026-03-20','Finalizado',15000,2,2),
(3,'2026-03-20','Finalizado',15000,3,3),
(4,'2026-03-20','Finalizado',15000,4,4);

-- Detalle pedidos
INSERT INTO Detalle_Pedidos (id_detalle_pedidos, cantidadPedido, notasEspeciales, precioFinal, id_Pedidos, id_Platos) VALUES 
(1,2,'Extra queso',26000,1,1),
(2,1,'Sin salsa',36000,2,2),
(3,4,'Sin cebolla','550000',3,3),
(4,1,'Con extra carne','650000',4,4);

-- Mesas pedidos
INSERT INTO Mesas_Pedidos (id_mesas_pedidos, id_mesas, id_Pedidos) VALUES
(1,1,1),
(2,2,2),
(3,3,3),
(4,4,4);

-- PQRSF
INSERT INTO TipoPQRSF (id_tipoPQRSF, tipoPQRSF, descripcionTipo, id_Usuarios_Restaurante) VALUES 
(1,'Reclamo','Demora en pedido',1),
(2,'Reclamo','Demora en pedido',2),
(3,'Reclamo','Demora en pedido',3),
(4,'Sugerencia','Mejorar menú',4);

INSERT INTO RegistroPQRSF (id_registro_PQRSF, id_TipoPQRSF) VALUES 
(1,1),
(2,2),
(3,3),
(4,4);
