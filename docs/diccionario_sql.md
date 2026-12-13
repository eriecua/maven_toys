# Diccionario español → SQL

Método: primero escribo la pregunta en español, luego traduzco cada acción a su función.

| Si en español dices… | En SQL es… |
|---|---|
| "Cuenta…" | `COUNT()` |
| "Suma…" | `SUM()` |
| "Saca el promedio…" | `AVG()` |
| "El mayor / el menor…" | `MAX()` / `MIN()` |
| "…y llámalo X" | `AS X` |
| "…de la tabla X" | `FROM X` |
| "…conectándola con Y por el ID" | `JOIN Y ON x.id = y.id` |
| "…solo los que cumplan…" (antes de agrupar) | `WHERE` |
| "…por cada categoría / tienda" | `GROUP BY` |
| "…solo los grupos que cumplan…" (después de agrupar) | `HAVING` |
| "…ordenado de mayor a menor" | `ORDER BY … DESC` |
| "…solo los 10 primeros" | `LIMIT 10` |

## Ejemplo (R01)
> "De cada venta, busca su producto, multiplica unidades por precio y dame el total de ventas, unidades e ingreso."

```sql
SELECT
    COUNT(*)                        AS ventas,    -- Cuenta todas las filas y llámalas "ventas"
    SUM(s.units)                    AS unidades,  -- Suma las unidades y llámalas "unidades"
    SUM(s.units * p.product_price)  AS ingreso    -- Unidades × precio, sumado, y llámalo "ingreso"
FROM sales s                                       -- De la tabla de ventas (apodo "s")
JOIN products p                                    -- Conectada con productos (apodo "p")
  ON s.product_id = p.product_id;                  -- Por el ID del producto
```
