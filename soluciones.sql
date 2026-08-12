-- ==================================================
-- MiniStore - Soluciones con Outer JOINs
-- Autor: Lucas
-- Fecha: 12/08/2026
-- ==================================================

-- ==================================================
-- CONSULTA 1: LEFT JOIN
-- Pregunta de negocio:
-- ¿Qué productos del catálogo nunca fueron vendidos?
--
-- Se muestran TODOS los productos y sus ventas asociadas.
-- Los productos sin ventas aparecen con NULL en las columnas de ventas.
-- En este dataset son los productos 108 y 109.
-- ==================================================

SELECT
    p.producto_id,
    p.nombre,
    p.categoria,
    p.precio,
    v.venta_id,
    v.cliente_id,
    v.cantidad,
    v.fecha_venta
FROM productos AS p
LEFT JOIN ventas AS v
    ON p.producto_id = v.producto_id
ORDER BY p.producto_id, v.venta_id;

-- Si se quiere aislar solamente los productos nunca vendidos,
-- se puede usar el mismo LEFT JOIN con:
--
-- WHERE v.venta_id IS NULL;


-- ==================================================
-- CONSULTA 2: RIGHT JOIN
-- Pregunta de negocio:
-- ¿Existen ventas registradas con productos que no figuran
-- en nuestro catálogo?
--
-- Productos está a la izquierda y ventas a la derecha.
-- RIGHT JOIN conserva todas las filas de ventas.
-- El filtro deja solamente las ventas huérfanas.
-- ==================================================

SELECT
    v.venta_id,
    v.producto_id AS producto_id_venta,
    v.cliente_id,
    v.cantidad,
    v.fecha_venta,
    p.producto_id AS producto_id_catalogo,
    p.nombre,
    p.categoria,
    p.precio
FROM productos AS p
RIGHT JOIN ventas AS v
    ON p.producto_id = v.producto_id
WHERE p.producto_id IS NULL
ORDER BY v.venta_id;

-- Resultado esperado: venta_id = 10, producto_id_venta = 999.


-- ==================================================
-- CONSULTA 3: FULL OUTER JOIN
-- Pregunta de negocio:
-- Vista completa de auditoría que muestre todos los productos
-- y todas las ventas sin perder ninguna fila.
--
-- Incluye:
-- * productos con ventas;
-- * productos sin ventas (108 y 109);
-- * ventas sin producto existente en catálogo (producto 999).
-- ==================================================

SELECT
    COALESCE(p.producto_id, v.producto_id) AS producto_id,
    p.nombre,
    p.categoria,
    p.precio,
    v.venta_id,
    v.cliente_id,
    v.cantidad,
    v.fecha_venta
FROM productos AS p
FULL OUTER JOIN ventas AS v
    ON p.producto_id = v.producto_id
ORDER BY COALESCE(p.producto_id, v.producto_id), v.venta_id;
