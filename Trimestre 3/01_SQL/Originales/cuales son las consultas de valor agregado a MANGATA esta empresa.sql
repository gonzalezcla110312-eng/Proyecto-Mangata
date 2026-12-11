-- Tipo de Documento
SELECT *
FROM tipo_documento
ORDER BY id_tipo_documento;



-- mostrar todos los pedidos
SELECT *
FROM pedidos; 

-- ver pedidos pendientes 
SELECT *
from pedidos 
where estado_pedido = 'pendiente';

SELECT nombre_plato, precio
FROM platos;

