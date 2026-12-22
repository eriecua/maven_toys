-- =====================================================================
-- R11_lista_reposicion.sql
-- Pregunta de negocio: ¿Qué productos, en qué tiendas, debo reponer primero
--                      según la ganancia que pierdo al día si faltan, y
--                      cuánto cuesta reponer cada uno?
-- Tablas: sales + inventory + products + stores
-- Resultado esperado: cada renglón es un producto en una tienda.
-- Fórmulas:
--   · unidades_a_pedir     = (venta diaria × 30) − stock, hacia arriba, mínimo 0
--   · costo_reponer        = unidades_a_pedir × costo
--   · ganancia_perdida_dia = venta diaria × (precio − costo)
-- Resultado: 371 filas 'Reponer ya' (77 con stock en cero)
--   · Cuesta reponerlas: $163,410.32 (19,068 unidades)
--   · Ganancia en riesgo: $2,228.63 por día
-- Exportado a: outputs/lista_reposicion.csv
-- =====================================================================

WITH venta AS (
    SELECT
        s.store_id,
        s.product_id,
        SUM(s.units) / 92.0  AS venta_diaria        -- Unidades jul-sep ÷ 92 días
    FROM sales s
    WHERE s.date >= '2023-07-01'
    GROUP BY s.store_id, s.product_id               -- Una fila por tienda + producto
),
pedido AS (
    SELECT
        i.store_id,
        i.product_id,
        st.store_name,
        p.product_name,
        p.product_cost,
        p.product_price,
        v.venta_diaria,
        i.stock_on_hand,
        i.stock_on_hand / v.venta_diaria  AS dias_cobertura,
        CASE
            WHEN (v.venta_diaria * 30) - stock_on_hand > 0 THEN CEIL((v.venta_diaria * 30) - stock_on_hand)
            ELSE 0
        END AS unidades_a_pedir,
        CASE
            WHEN i.stock_on_hand / v.venta_diaria <= 7  THEN 'Reponer ya'
            WHEN i.stock_on_hand / v.venta_diaria <= 14 THEN 'Pedir pronto'
            WHEN i.stock_on_hand / v.venta_diaria <= 90 THEN 'OK'
            ELSE 'Exceso'
        END AS accion
    FROM inventory i                                -- Del inventario
    JOIN venta v     ON v.store_id   = i.store_id   -- Misma tienda
                    AND v.product_id = i.product_id -- Y mismo producto
    JOIN products p  ON i.product_id = p.product_id
    JOIN stores st   ON i.store_id   = st.store_id
)
SELECT *,
    unidades_a_pedir * product_cost               AS costo_reponer,
    venta_diaria * (product_price - product_cost) AS ganancia_perdida_dia
FROM pedido
WHERE accion = 'Reponer ya'                    -- Solo lo urgente
ORDER BY ganancia_perdida_dia DESC;                 -- Lo que más duele primero
