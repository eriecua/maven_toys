-- =====================================================================
-- R01_totales.sql
-- Pregunta de negocio: ¿Cuánto vendió Maven Toys en total (ene-2022 a sep-2023)?
-- Tablas: sales, products (JOIN por product_id: llave foránea = llave primaria)
-- Resultado esperado: una fila con ventas, unidades e ingreso total
-- Hallazgo: 829,262 ventas, 1,090,565 unidades y $14.44 M de ingreso.
--           En promedio, 1.3 unidades por venta y unos $17.42 por venta.
-- =====================================================================

SELECT
    COUNT(*)                         AS ventas,
    SUM(s.units)                     AS unidades,
    SUM(s.units * p.product_price)   AS ingreso
FROM sales s
JOIN products p ON s.product_id = p.product_id;
