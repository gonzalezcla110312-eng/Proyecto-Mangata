-- inner join, left join y right join

-- 1. Mostrar pedido con método de pago usado
SELECT p.id_Pedidos, p.TotalPagar, mp.Tarjeta_credito, mp.Billetera_digital
FROM Pedidos p
INNER JOIN MetodoPago mp
ON p.id_MetodoPago = mp.id_MetodoPago;

-- 2. Mostrar pedidos con nombre completo del usuario (nombre y apellido)
SELECT p.id_Pedidos, u.Nombre, u.Apellido
FROM Pedidos p
INNER JOIN Usuarios_Restaurante u
ON p.id_Usuarios_Restaurante = u.id_Usuarios_Restaurante;



-- 3. Mostrar platos con su categoría
SELECT pl.NombrePlato, c.NombreCategoria
FROM Platos pl
INNER JOIN Platos_Categoria pc ON pl.id_Platos = pc.id_Platos
INNER JOIN Categoria c ON pc.id_Categoria = c.id_Categoria;



-- 4. Mostrar productos con el plato al que pertenecen
SELECT pr.Nombre_producto, pl.NombrePlato
FROM Productos pr
INNER JOIN Platos pl
ON pr.id_Platos = pl.id_Platos;



-- 5. Mostrar PQRSF con el usuario que lo registró
SELECT t.TipoPQRSF, t.DescripcionTipo, u.Nombre
FROM TipoPQRSF t
INNER JOIN Usuarios_Restaurante u;

-- 1. Mostrar todos los roles y los usuarios que pertenecen a cada uno
SELECT r.Tipo_Rol, u.Nombre
FROM Roles r
LEFT JOIN Usuarios_Restaurante u
ON r.id_Roles_Usuarios = u.id_Roles_Usuarios;



-- 2. Mostrar categorías con sus platos (aunque no tengan platos)
SELECT c.NombreCategoria, pl.NombrePlato
FROM Categoria c
LEFT JOIN Platos_Categoria pc ON c.id_Categoria = pc.id_Categoria
LEFT JOIN Platos pl ON pc.id_Platos = pl.id_Platos;



-- 3. Mostrar productos con su inventario (aunque no tengan registro)
SELECT pr.Nombre_producto, i.Cantidad_Actual
FROM Productos pr
LEFT JOIN Inventario i
ON pr.id_Productos = i.id_Productos;



-- 4. Mostrar métodos de pago con usuario (aunque no tengan usuario)
SELECT mp.id_MetodoPago, u.Nombre
FROM MetodoPago mp
LEFT JOIN Usuarios_Restaurante u
ON mp.id_Usuarios_Restaurante = u.id_Usuarios_Restaurante;



-- 5. Mostrar registros PQRSF con su tipo (aunque no tenga tipo asociado)
SELECT r.id_Registro_PQRSF, t.TipoPQRSF
FROM RegistroPQRSF r
LEFT JOIN TipoPQRSF t
ON r.id_TipoPQRSF = t.id_TipoPQRSF;

-- 1. Mostrar todos los métodos de pago aunque no estén asociados a pedidos
SELECT p.id_Pedidos, mp.id_MetodoPago
FROM Pedidos p
RIGHT JOIN MetodoPago mp
ON p.id_MetodoPago = mp.id_MetodoPago;



-- 2. Mostrar todos los platos aunque no tengan productos asociados
SELECT pr.Nombre_producto, pl.NombrePlato
FROM Productos pr
RIGHT JOIN Platos pl
ON pr.id_Platos = pl.id_Platos;



-- 3. Mostrar todos los tipos de documento aunque no estén usados
SELECT u.Nombre, td.Descripcion_Documento
FROM Usuarios_Restaurante u
RIGHT JOIN Tipo_Documento td
ON u.id_Tipo_Documento = td.id_Tipo_Documento;



-- 4. Mostrar todas las categorías aunque no tengan relación con platos
SELECT pc.id_Platos, c.NombreCategoria
FROM Platos_Categoria pc
RIGHT JOIN Categoria c
ON pc.id_Categoria = c.id_Categoria;



-- 5. Mostrar todos los tipos PQRSF aunque no tengan registros
SELECT r.id_Registro_PQRSF, t.TipoPQRSF
FROM RegistroPQRSF r
RIGHT JOIN TipoPQRSF t
ON r.id_TipoPQRSF = t.id_TipoPQRSF;