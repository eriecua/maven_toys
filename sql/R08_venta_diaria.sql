-- =====================================================================
-- R08_venta_diaria.sql
-- Pregunta de negocio: ¿Cuántas unidades vende cada producto en cada tienda
--                      por día, en promedio?
-- Tablas: sales, products, stores (2 JOIN)
-- Decisión: periodo = últimos 3 meses (2023-07-01 a 2023-09-30 = 92 días),
--           porque reflejan cómo se vende ahora (ver docs/detalle-tecnico.md).
-- ¿Una fila por qué? → Una fila por tienda + producto → GROUP BY con 2 columnas.
-- En español: "Por cada tienda y producto, suma las unidades vendidas desde
--              julio 2023 y divídelas para 92 días."
-- Ojo: 92.0 y no 92, porque en SQLite entero ÷ entero da entero (46/92 = 0).
-- Hallazgo: 1,527 combinaciones con ventas en el periodo.
--           La que más vende: PlayDoh Can en Ciudad de México 2 (~9.9 unidades/día).
--           99 combinaciones venden menos de 0.1 unidades/día (menos de 1 cada 10 días).
-- =====================================================================

SELECT
    st.store_name          AS tienda,         -- La tienda
    p.product_name         AS producto,       -- El producto
    SUM(s.units) / 92.0    AS venta_diaria    -- Unidades del periodo ÷ 92 días
FROM sales s                                          -- De las ventas
JOIN products p ON s.product_id = p.product_id        -- Con su producto
JOIN stores st  ON st.store_id  = s.store_id          -- Y su tienda
WHERE s.date >= '2023-07-01'                          -- Solo los últimos 3 meses
GROUP BY p.product_name, st.store_name;               -- Un montón por producto + tienda
