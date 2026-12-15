-- =====================================================================
-- R06_stock_en_cero.sql
-- Pregunta de negocio: ¿Qué combinaciones de tienda y producto están agotadas?
-- Tablas: stores, inventory, products (2 JOIN)
-- En español: "Muéstrame cada tienda con cada producto que tenga stock en cero."
--             (Una fila por cada agotado: no se agrupa ni se suma.)
-- Hallazgo: 77 agotados en 37 de las 50 tiendas, de 20 productos distintos.
--           Los que más se repiten: Playfoam (13 tiendas), Hot Wheels 5-Pack (12),
--           Etch A Sketch (7). De los 10 que más ganancia dejan aparecen agotados:
--           Action Figure, Etch A Sketch, Glass Marbles y Barrel O' Slime.
--           Colorbuds no está agotado en ninguna tienda.
-- =====================================================================

SELECT
    st.store_name      AS tienda,      -- La tienda
    p.product_name     AS producto,    -- El producto agotado
    i.stock_on_hand    AS stock        -- Siempre 0 (por el filtro)
FROM stores st                                         -- De las tiendas
JOIN inventory i ON st.store_id = i.store_id           -- Conectadas con su inventario
JOIN products p  ON i.product_id = p.product_id        -- Y con el nombre del producto
WHERE i.stock_on_hand = 0;                             -- Solo los agotados
