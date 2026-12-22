-- =====================================================================
-- R03_top10_productos.sql
-- Pregunta de negocio: ¿Cuáles son los 10 productos que más ganancia dejan?
-- Tablas: sales, products (JOIN por product_id)
-- En español: "Por cada producto, suma su ganancia, ordénalo de mayor a menor
--              y dame solo los 10 primeros."
-- Hallazgo: Colorbuds deja $834,944, el 21 % de toda la ganancia y más del
--           doble que el segundo (Action Figure, $347,748).
--           Los 10 primeros (de 35 productos) dejan el 66 % de la ganancia.
-- =====================================================================

SELECT
    p.product_name                                      AS producto,  -- El producto
    SUM(s.units * (p.product_price - p.product_cost))   AS ganancia   -- Suma su ganancia
FROM sales s                                                          -- De las ventas
JOIN products p ON s.product_id = p.product_id                        -- Conectadas con su producto
GROUP BY p.product_name                                               -- Un montón por producto
ORDER BY ganancia DESC                                                -- De mayor a menor
LIMIT 10;                                                             -- Solo los 10 primeros
