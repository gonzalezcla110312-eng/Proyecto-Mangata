-- tomar pedidos y enviarlos a cocina
SELECT 
    p.id_pedidos,
    p.fecha_pedido,
    u.nombre, 
	p.estado_pedido
FROM pedidos p
inner JOIN usuarios_restaurante u
on p.usuarios__id = 
u. id_usuarios_restaurante;


-- pedidos organizados por orden de llegada 
SELECT
  p.id_pedidos,
  p_fecha_pedido,
  dp.notas_especiales,
  p.estado_pedido
FROM pedidos p 
inner join detalle_pedidos dp
   ON p.id_pedidos = dp.pedidos_id 
ORDER BY p.fecha_pedidos asc;


-- ver que pidio el cliente 
select 
p.id_pedidos, 
pl.nombre_plato,
dp.cantidad_pedidos,
dp.precio final
FROM pedidos p 
inner join detalle_pedido  dp 
ON p.id_pedidos = dp.pedidos_id
inner join platos pl
ON dp.platos_id = pl.id_platos ;
 

