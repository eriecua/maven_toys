-- =====================================================================
-- R04_ingreso_por_mes.sql
-- Pregunta de negocio: ¿Cómo evoluciona el ingreso mes a mes? ¿Hay temporadas?
-- Tablas: sales, products (JOIN por product_id). No hace falta calendar:
--         la fecha ya está en sales.
-- En español: "Por cada mes (año-mes de la fecha), suma unidades × precio
--              y ordénalo del mes más antiguo al más reciente."
-- Hallazgo: - Pico en dic-2022 ($877 k) por Navidad.
--           - Caída en agosto los dos años (2022: $489 k, 2023: $661 k).
--           - Crecimiento: ene-sep 2023 vendió $6.96 M vs $5.32 M en
--             ene-sep 2022 (+31 %).
-- =====================================================================

SELECT
    strftime('%Y-%m', s.date)        AS mes,      -- Recorta la fecha a año-mes
    SUM(s.units * p.product_price)   AS ingreso   -- Suma unidades × precio
FROM sales s                                      -- De las ventas
JOIN products p ON s.product_id = p.product_id    -- Conectadas con su producto
GROUP BY mes                                      -- Un montón por mes
ORDER BY mes ASC;                                 -- Del más antiguo al más reciente
