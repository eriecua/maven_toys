-- =====================================================================
-- R05_dinero_en_inventario.sql
-- Pregunta de negocio: ¿Cuánto dinero hay en inventario (al costo)?
-- Tablas: inventory, products (JOIN por product_id)
-- En español: "Multiplica el stock de cada producto en cada tienda por su
--              costo y súmalo todo."
-- Hallazgo: $300,210 en inventario al costo (29,742 unidades).
--           Al precio de venta valdría $410,241.
--           Comparado con lo que se vende: en jul-sep 2023 se vendió en
--           promedio $527 k al costo por mes → el inventario alcanza para
--           unos 17 días, justo antes de la temporada alta.
-- =====================================================================

-- Parte 1: total
SELECT
    SUM(i.stock_on_hand * p.product_cost)   AS total_inventario   -- Stock × costo, sumado
FROM inventory i                                                  -- Del inventario
JOIN products p ON i.product_id = p.product_id;                   -- Conectado con su producto

-- Parte 2: por categoría
-- En español: "Por cada categoría, multiplica stock × costo, súmalo y
--              ordénalo de mayor a menor."
-- Hallazgo: Toys tiene más dinero en inventario ($99,861, 33 %);
--           Electronics el que menos ($30,706, 10 %).
--           Días de cobertura (vs. costo vendido promedio jul-sep 2023):
--           Toys y Art & Crafts ~15 días, Sports 18, Electronics 19, Games 25.
SELECT
    p.product_category                      AS categoria,    -- La categoría
    SUM(i.stock_on_hand * p.product_cost)   AS inventario    -- Stock × costo, sumado
FROM inventory i                                             -- Del inventario
JOIN products p ON i.product_id = p.product_id               -- Conectado con su producto
GROUP BY p.product_category                                  -- Un montón por categoría
ORDER BY inventario DESC;                                    -- De mayor a menor
