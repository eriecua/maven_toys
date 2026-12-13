-- =====================================================================
-- 01_carga_y_limpieza.sql
-- Pregunta: ¿Cómo paso de los CSV crudos a tablas limpias y consultables?
--
-- Estado: data/maven_toys.db YA viene con todo esto hecho.
-- Las tablas raw_products y raw_calendar se dejaron en la base tal como
-- venían del CSV, para que puedas ver (y volver a correr) la limpieza.
-- Las demás tablas (stores, sales, inventory) venían limpias y se cargaron directo.
-- Se corre en DB Browser for SQLite > pestaña "Ejecutar SQL".
-- =====================================================================

-- 1) Ver el problema: los precios vienen como texto, por ejemplo "$9.99 "
SELECT Product_Cost, typeof(Product_Cost) FROM raw_products LIMIT 3;

-- 2) Limpieza de precios: quitar "$" y espacios, convertir a número
DROP TABLE IF EXISTS products;
CREATE TABLE products(product_id INTEGER PRIMARY KEY, product_name TEXT,
                      product_category TEXT, product_cost REAL, product_price REAL);
INSERT INTO products
SELECT CAST(Product_ID AS INTEGER), Product_Name, Product_Category,
       CAST(TRIM(REPLACE(Product_Cost , '$', '')) AS REAL),
       CAST(TRIM(REPLACE(Product_Price, '$', '')) AS REAL)
FROM raw_products;

-- 3) Calendario: viene como M/D/YYYY (1/31/2022). SQLite necesita YYYY-MM-DD.
DROP TABLE IF EXISTS calendar;
CREATE TABLE calendar(date TEXT PRIMARY KEY);
WITH p AS (
  SELECT Date AS d, instr(Date,'/') AS s1 FROM raw_calendar
), q AS (
  SELECT d, s1, s1 + instr(substr(d, s1+1), '/') AS s2 FROM p
)
INSERT INTO calendar
SELECT printf('%04d-%02d-%02d',
              CAST(substr(d, s2+1) AS INTEGER),          -- año
              CAST(substr(d, 1, s1-1) AS INTEGER),        -- mes
              CAST(substr(d, s1+1, s2-s1-1) AS INTEGER))  -- día
FROM q;

-- 4) Comprobar
SELECT * FROM products LIMIT 3;
SELECT MIN(date), MAX(date), COUNT(*) FROM calendar;   -- 2022-01-01 | 2023-09-30 | 638
