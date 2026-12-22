-- =====================================================================
-- R09_dias_cobertura.sql
-- Pregunta de negocio: ¿Para cuántos días alcanza el stock de cada producto
--                      en cada tienda?
-- Tablas: inventory + venta (CTE con la venta diaria del R08)
-- Nuevo: WITH (CTE) = guardar una consulta con nombre y usarla como tabla.
-- En español: "Prepara aparte la venta diaria por tienda y producto; luego,
--              a cada fila del inventario, divide su stock para esa venta
--              diaria y ordénalo de menos días a más."
-- JOIN por 2 columnas: misma tienda Y mismo producto.
-- Hallazgo (1,504 combinaciones con stock y ventas):
--   · 0 días (agotado):     77
--   · menos de 7 días:     293  → riesgo de agotarse en una semana
--   · 7 a 30 días:         642
--   · 30 a 90 días:        365
--   · más de 90 días:      127  → exceso: $33,047 al costo parados
-- Además, 89 combinaciones tienen stock pero ninguna venta en jul-sep
-- (no salen aquí por el JOIN): $16,339 al costo sin moverse.
-- =====================================================================

WITH venta AS (                                     -- La "salsa": venta diaria
    SELECT
        s.store_id,
        s.product_id,
        SUM(s.units) / 92.0  AS venta_diaria        -- Unidades jul-sep ÷ 92 días
    FROM sales s
    WHERE s.date >= '2023-07-01'
    GROUP BY s.store_id, s.product_id               -- Una fila por tienda + producto
)
SELECT
    i.store_id,
    i.product_id,
    v.venta_diaria,
    i.stock_on_hand,
    i.stock_on_hand / v.venta_diaria  AS dias_cobertura   -- Stock ÷ venta diaria
FROM inventory i                                          -- Del inventario
JOIN venta v ON v.store_id   = i.store_id                 -- Misma tienda
            AND v.product_id = i.product_id               -- Y mismo producto
ORDER BY dias_cobertura ASC;                              -- Lo más urgente primero
