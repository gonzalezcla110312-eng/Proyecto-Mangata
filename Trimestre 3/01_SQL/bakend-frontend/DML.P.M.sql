USE LogicLab;

-- ============================================
-- 1. INSERTAR TIPOS DE DOCUMENTO
-- ============================================

INSERT INTO tipo_documento (nombre)
VALUES
('Cedula ciudadana'),
('Cedula de Extranjeria')
ON DUPLICATE KEY UPDATE
nombre = VALUES(nombre);

-- ============================================
-- 2. INSERTAR ROLES
-- ============================================

INSERT INTO roles (nombre)
VALUES
('administrador'),
('mesero'),
('cocinero')
ON DUPLICATE KEY UPDATE
nombre = VALUES(nombre);

-- ============================================
-- 3. INSERTAR CATEGORIAS
-- ============================================

INSERT INTO categorias (nombre)
VALUES
('Carta Corriente'),
('Comida Rapida'),
('Carta Especial'),
('Bebidas')
ON DUPLICATE KEY UPDATE
nombre = VALUES(nombre);

-- ============================================
-- 4. INSERTAR MESAS
-- ============================================

INSERT INTO mesas (numero, estado, activa)
VALUES
(1, 'LIBRE', 1),
(2, 'LIBRE', 1),
(3, 'LIBRE', 1),
(4, 'LIBRE', 1),
(5, 'LIBRE', 1),
(6, 'LIBRE', 1)
ON DUPLICATE KEY UPDATE
numero = VALUES(numero);

-- ============================================
-- 5. INSERTAR ESTADOS DE PEDIDOS
-- ============================================

INSERT INTO estados_pedidos
(nombre, descripcion)
VALUES
('PENDIENTE', 'Pedido recibido'),
('COCINANDO', 'Pedido en preparacion'),
('PARA_ENTREGA', 'Pedido listo para entregar'),
('ENTREGADO', 'Pedido entregado'),
('PAGADO', 'Pedido pagado'),
('CERRADO', 'Pedido finalizado'),
('CANCELADO', 'Pedido cancelado')
ON DUPLICATE KEY UPDATE
descripcion = VALUES(descripcion);

-- ============================================
-- 6. INSERTAR TIPOS DE PQRSF
-- ============================================

INSERT INTO TipoPQRSF
(TipoPQRSF, DescripcionTipo)
VALUES
('PETICION', 'Solicitud formal del cliente'),
('QUEJA', 'Inconformidad con el servicio'),
('RECLAMO', 'Solicitud de correccion'),
('SUGERENCIA', 'Propuesta de mejora'),
('FELICITACION', 'Reconocimiento positivo')
ON DUPLICATE KEY UPDATE
DescripcionTipo = VALUES(DescripcionTipo);

-- ============================================
-- 7. INSERTAR PLATILLOS DE EJEMPLO
-- ============================================

INSERT INTO platillos
(nombre, descripcion, precio, categoria_id)
SELECT
'Bandeja paisa',
'Plato tradicional colombiano',
25000,
id
FROM categorias
WHERE nombre = 'Carta Corriente'
AND NOT EXISTS (
    SELECT 1 FROM platillos
    WHERE nombre = 'Bandeja paisa'
);

INSERT INTO platillos
(nombre, descripcion, precio, categoria_id)
SELECT
'Hamburguesa',
'Hamburguesa de la casa',
18000,
id
FROM categorias
WHERE nombre = 'Comida Rapida'
AND NOT EXISTS (
    SELECT 1 FROM platillos
    WHERE nombre = 'Hamburguesa'
);

INSERT INTO platillos
(nombre, descripcion, precio, categoria_id)
SELECT
'Jugo natural',
'Bebida de fruta natural',
8000,
id
FROM categorias
WHERE nombre = 'Bebidas'
AND NOT EXISTS (
    SELECT 1 FROM platillos
    WHERE nombre = 'Jugo natural'
);

-- ============================================
-- 8. INSERTAR MENU DEL DIA
-- ============================================

INSERT INTO menus_dia
(fecha, publicado)
VALUES
('2026-11-19', 1)
ON DUPLICATE KEY UPDATE
publicado = VALUES(publicado);

-- ============================================
-- 9. AGREGAR PLATILLOS AL MENU DEL DIA
-- ============================================

INSERT INTO menu_dia_items
(menu_id, platillo_id, orden)
SELECT
m.id,
p.id,
1
FROM menus_dia m
INNER JOIN platillos p
ON p.nombre = 'Bandeja paisa'
WHERE m.fecha = '2026-11-19'
ON DUPLICATE KEY UPDATE
orden = VALUES(orden);

INSERT INTO menu_dia_items
(menu_id, platillo_id, orden)
SELECT
m.id,
p.id,
2
FROM menus_dia m
INNER JOIN platillos p
ON p.nombre = 'Hamburguesa'
WHERE m.fecha = '2026-11-19'
ON DUPLICATE KEY UPDATE
orden = VALUES(orden);

-- ============================================
-- 10. REGISTRO DE PQRSF DE EJEMPLO
-- ============================================

-- Ejecutar una sola vez si deseas
-- insertar un registro de prueba.

-- INSERT INTO RegistroPQRSF
-- (
-- id_TipoPQRSF,
-- nombre_cliente,
-- apellido_cliente,
-- email_cliente,
-- telefono_cliente,
-- asunto,
-- mensaje,
-- estado
-- )
-- SELECT
-- id_TipoPQRSF,
-- 'Cliente',
-- 'Prueba',
-- 'cliente@example.com',
-- '3000000000',
-- 'Demora en el pedido',
-- 'El pedido demoro demasiado',
-- 'PENDIENTE'
-- FROM TipoPQRSF
-- WHERE TipoPQRSF = 'RECLAMO';

-- ============================================
-- 11. UPDATE - ACTUALIZAR DATOS
-- ============================================

-- Ejemplo de actualizacion.
-- Descomentar solo para probar.

-- UPDATE platillos
-- SET precio = 27000
-- WHERE nombre = 'Bandeja paisa';

-- ============================================
-- 12. DELETE - ELIMINAR DATOS
-- ============================================

-- Ejemplo de eliminacion.
-- Descomentar solo para probar.

-- DELETE FROM platillos
-- WHERE id = 99999;

-- ============================================
-- 13. VERIFICAR LOS DATOS INSERTADOS
-- ============================================

SELECT * FROM tipo_documento;
SELECT * FROM roles;
SELECT * FROM categorias;
SELECT * FROM mesas;
SELECT * FROM estados_pedidos;
SELECT * FROM TipoPQRSF;
SELECT * FROM platillos;
SELECT * FROM menus_dia;
SELECT * FROM menu_dia_items;




