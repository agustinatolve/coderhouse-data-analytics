/*
Alumno/a: Agustina Tolve
Comisión: DataAnalytics - Com. 91095
Pre-entrega 4: TechStore
*/


-- =============================================
-- PROYECTO TECHSTORE
-- Consultas SQL de negocio
-- =============================================

USE TechStore;
GO

-- =============================================
-- Consulta 1: Resumen ejecutivo mensual
SELECT
    MONTH(fecha_venta)              AS mes,
    SUM(cantidad * precio_unitario) AS total_facturado,
    COUNT(*)                        AS cantidad_pedidos,
    AVG(cantidad * precio_unitario) AS ticket_promedio
FROM ventas
GROUP BY MONTH(fecha_venta)
ORDER BY mes;

-- =============================================
-- Consulta 2: Ranking de productos (Top 5)
SELECT TOP 5
    id_producto,
    SUM(cantidad)                   AS unidades_vendidas,
    SUM(cantidad * precio_unitario) AS total_facturado
FROM ventas
GROUP BY id_producto
ORDER BY total_facturado DESC;

-- =============================================
-- Consulta 3: Clientes recurrentes
SELECT
    id_cliente,
    COUNT(*)                        AS cantidad_pedidos,
    SUM(cantidad * precio_unitario) AS total_gastado
FROM ventas
GROUP BY id_cliente
HAVING COUNT(*) > 1
ORDER BY total_gastado DESC;

-- =============================================
-- Consulta 4: Productos por encima o por debajo del promedio
WITH facturacion_por_producto AS (
    SELECT
        id_producto,
        SUM(cantidad * precio_unitario) AS total_facturado
    FROM ventas
    GROUP BY id_producto
)
SELECT
    id_producto,
    total_facturado,
    CASE
        WHEN total_facturado > (SELECT AVG(total_facturado) FROM facturacion_por_producto)
            THEN 'Por encima'
        ELSE 'Por debajo'
    END AS comparacion_promedio
FROM facturacion_por_producto
ORDER BY total_facturado DESC;

-- =============================================
-- Conclusiones de negocio

-- 1. La Laptop Pro 15 (producto 1) es el producto más importante: factura $3.600
--    de un total de $6.444 (56%) con solo 3 unidades vendidas. En cambio, el
--    Mouse Inalámbrico (producto 2) es el que más unidades vende (13), pero
--    factura apenas $364. Vender más unidades no implica facturar más.

-- 2. La facturación está muy concentrada: solo 2 de los 6 productos (Laptop Pro 15
--    y Monitor 4K 27, ambos de la categoría Computación) superan el promedio de
--    $1.074 por producto, y entre los dos representan el 77% de las ventas.

-- 3. Todos los clientes son recurrentes: los 5 compraron 2 veces en el período.
--    Los clientes 1 y 5 son los que más gastaron ($2.640 y $2.100), en ambos
--    casos porque compraron la Laptop Pro 15.

-- Referencia: nombre de cada producto según su id
SELECT id_producto, nombre_producto FROM productos;
