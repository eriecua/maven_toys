-- =====================================================================
-- R02_ganancia_por_categoria.sql
-- Pregunta de negocio: ¿Qué categoría deja más ganancia?
-- Tablas: sales, products (JOIN por product_id)
-- En español: "Por cada categoría, suma unidades × (precio − costo)
--              y ordénalo de mayor a menor."
-- Hallazgo: Toys deja más ganancia ($1.08 M), pero Electronics está casi
--           empatada ($1.00 M) con solo 3 productos y la mitad de ingreso:
--           su margen es 44.6 % contra 21.2 % de Toys.
-- =====================================================================

SELECT
    p.product_category                                  AS categoria,  -- La categoría
    SUM(s.units * (p.product_price - p.product_cost))   AS ganancia    -- Suma la ganancia de cada montón
FROM sales s                                                           -- De las ventas
JOIN products p ON s.product_id = p.product_id                         -- Conectadas con su producto
GROUP BY p.product_category                                            -- Un montón por categoría
ORDER BY ganancia DESC;                                                -- De mayor a menor
