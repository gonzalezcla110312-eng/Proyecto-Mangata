-- CONSULTAS Y SUBC

-- 1. Ver pedidos activos (cocina)
SELECT * 
FROM Pedidos
WHERE EstadoPedido = 'Activo';


-- 2. Ver mesas disponibles
SELECT * 
FROM Mesas
WHERE Estado = 'libre';


-- 3. Ver menú del restaurante
SELECT NombrePlato, Precio
FROM Platos;


-- 4. Ver detalle de un pedido específico
SELECT *
FROM Detalle_Pedidos
WHERE id_Pedidos = 1;


-- 5. Ver productos disponibles en cocina
SELECT Nombre_producto, Cantidad_Actual, unidad_medida
FROM Productos
WHERE Estado = 'Activo';



-- 6. Total de ventas del día
SELECT SUM(TotalPagar) AS Total_Ventas_Dia
FROM Pedidos
WHERE Fecha_Pedido = CURDATE();


-- 7. Cantidad de pedidos por estado
SELECT EstadoPedido, COUNT(*) AS Total_Pedidos
FROM Pedidos
GROUP BY EstadoPedido;


-- 8. Plato más vendido (NO repetir con total vendido)
SELECT pl.NombrePlato, SUM(dp.CantidadPedido) AS Total_Vendido
FROM Detalle_Pedidos dp
INNER JOIN Platos pl ON dp.id_Platos = pl.id_Platos
GROUP BY pl.NombrePlato
ORDER BY Total_Vendido DESC
LIMIT 1;


-- 9. Promedio de gasto por pedido
SELECT AVG(TotalPagar) AS Promedio_Gasto
FROM Pedidos;



-- 10. Usuarios que han realizado pedidos
SELECT Nombre
FROM Usuarios_Restaurante
WHERE id_Usuarios_Restaurante IN (
    SELECT id_Usuarios_Restaurante
    FROM Pedidos
);

-- Cuantos pedidos ah hecho un usuario
SELECT Nombre, count(id_usuarios_restaurante)
FROM Usuarios_Restaurante
WHERE id_Usuarios_Restaurante IN (
    SELECT id_Usuarios_Restaurante
    FROM pedidos
);


-- 11. Platos que NUNCA se han vendido (diferente al tuyo)
SELECT NombrePlato
FROM Platos
WHERE id_Platos NOT IN (
    SELECT id_Platos
    FROM Detalle_Pedidos
);



-- 12. Pedidos con valor mayor al promedio
SELECT *
FROM Pedidos
WHERE TotalPagar > (
    SELECT AVG(TotalPagar)
    FROM Pedidos
);


-- 13. Producto con menor cantidad en inventario
SELECT *
FROM Productos
WHERE Cantidad_Actual = (
    SELECT MIN(Cantidad_Actual)
    FROM Productos
);


-- 14. Mesas SIN pedidos (cambio importante)
SELECT *
FROM Mesas
WHERE id_Mesas NOT IN (
    SELECT id_Mesas
    FROM Mesas_Pedidos
);