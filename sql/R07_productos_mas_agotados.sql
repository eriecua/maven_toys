-- =====================================================================
-- R07_productos_mas_agotados.sql
-- Pregunta de negocio: ¿Qué productos están agotados en más tiendas?
-- Tablas: stores, inventory, products (2 JOIN)
-- ¿Una fila por qué? → Una fila por producto → GROUP BY + COUNT.
-- En español: "Por cada producto agotado, cuenta en cuántas tiendas lo está
--              y ordénalo de mayor a menor."
-- Hallazgo: Playfoam (13 tiendas) y Hot Wheels 5-Pack (12) son los más
--           agotados, pero están en el puesto 26 y 22 de 35 en ganancia.
--           El agotado que más preocupa es Action Figure: 5 tiendas y es el
--           2.º producto que más ganancia deja. Etch A Sketch (7 tiendas)
--           es el 10.º. Contar agotados no basta: hay que pesarlos por ganancia.
-- =====================================================================

SELECT
    p.product_name          AS producto,           -- El producto
    COUNT(st.store_name)    AS tiendas_agotadas    -- En cuántas tiendas está agotado
FROM stores st                                     -- De las tiendas
JOIN inventory i ON st.store_id = i.store_id       -- Conectadas con su inventario
JOIN products p  ON i.product_id = p.product_id    -- Y con el nombre del producto
WHERE i.stock_on_hand = 0                          -- Solo los agotados
GROUP BY p.product_name                            -- Un montón por producto
ORDER BY tiendas_agotadas DESC;                    -- De más tiendas a menos
