-- =====================================================================
-- 03_clasificar_stock.sql
-- Pregunta de negocio: ¿Qué tengo que pedir, qué está bien y dónde estoy
--                      comprando de más?
-- Tablas: inventory + venta (CTE con la venta diaria de 02_venta_diaria.sql)
-- Resultado esperado: cada renglón es un producto en una tienda, con su
--                     etiqueta de acción.
-- Nuevo: CASE WHEN = revisa las reglas de arriba abajo y se queda con la
--        primera que se cumple. El alias no se puede usar dentro del mismo
--        SELECT, por eso se repite la cuenta.
-- Hallazgo (1,504 combinaciones con stock y ventas):
--   · Reponer ya   (hasta 7 días):     371  (77 ya están en cero)
--   · Pedir pronto (más de 7 a 14):    269
--   · OK           (más de 14 a 90):   737
--   · Exceso       (más de 90):        127  → $33,047 al costo parados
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
    i.stock_on_hand / v.venta_diaria  AS dias_cobertura,  -- Stock ÷ venta diaria
    CASE                                                   -- Gana la primera que se cumple
        WHEN i.stock_on_hand / v.venta_diaria <= 7  THEN 'Reponer ya'
        WHEN i.stock_on_hand / v.venta_diaria <= 14 THEN 'Pedir pronto'
        WHEN i.stock_on_hand / v.venta_diaria <= 90 THEN 'OK'
        ELSE 'Exceso'
    END AS accion
FROM inventory i                                          -- Del inventario
JOIN venta v ON v.store_id   = i.store_id                 -- Misma tienda
            AND v.product_id = i.product_id               -- Y mismo producto
ORDER BY i.stock_on_hand / v.venta_diaria ASC;            -- Lo más urgente primero
