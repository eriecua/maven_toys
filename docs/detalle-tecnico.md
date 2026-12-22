# Detalle técnico

## Métricas

| Métrica | Fórmula | Nota |
|---|---|---|
| Ingreso | `units × product_price` | |
| Costo | `units × product_cost` | |
| Ganancia | `units × (product_price − product_cost)` | |
| Margen % | `ganancia ÷ ingreso` | |
| Dinero en inventario (al costo) | `stock_on_hand × product_cost` | Lo que la empresa tiene "parado" |
| Venta diaria promedio | `unidades vendidas en jul–sep 2023 ÷ 92` | Por tienda y producto |
| Días de cobertura | `stock_on_hand ÷ venta diaria promedio` | Cuántos días aguanta el stock |
| Reponer ya | días de cobertura `≤ 7` | Incluye los agotados (0 días) |
| Pedir pronto | días de cobertura `> 7` y `≤ 14` | Se pide con una semana de antelación |
| OK | días de cobertura `> 14` y `≤ 90` | |
| Exceso | días de cobertura `> 90` | Dinero parado |
| Unidades a pedir | `(venta diaria × 30) − stock_on_hand` | Redondeado hacia arriba; si da negativo, 0 |
| Costo de reponer | `unidades a pedir × product_cost` | |
| Ganancia perdida al día | `venta diaria × (product_price − product_cost)` | Lo que se deja de ganar si falta el producto |

## Decisiones

| Decisión | Por qué |
|---|---|
| SQLite para preparar y analizar, Power BI para presentar | La base queda en un solo archivo y el SQL es casi igual en otros motores |
| Una sola pregunta: qué reponer, dónde y cuánto | Una respuesta accionable vale más que describir todo |
| Venta diaria con julio a septiembre 2023 | Son los meses más recientes; 2022 vendió 31 % menos |
| Reponer ya: 7 días de stock o menos | Pedir con una semana de anticipación |
| Reponer hasta 30 días de stock | Equivale a un pedido al mes |
| Ordenar por ganancia en riesgo, no por unidades | Un producto que vende menos puede doler más si deja más ganancia |

## Calidad de los datos

| Revisión | Resultado |
|---|---|
| Ventas | 829,262 filas, de 2022-01-01 a 2023-09-30, sin días vacíos |
| Ventas con producto o tienda inexistente | 0 |
| Productos con precio menor o igual al costo | 0 |
| Inventario | 1,593 de 1,750 combinaciones tienda-producto |
| Vendidas pero sin fila de inventario | 41 en todo el periodo (23 entre jul y sep); quedan fuera de la lista |
| Fecha de la foto del inventario | El dataset no la dice; se asume posterior a la última venta |

Limpieza aplicada: los precios venían como texto (`"$9.99 "`) y las fechas como `M/D/YYYY`.
Ver [01_carga_y_limpieza.sql](../sql/01_carga_y_limpieza.sql).

## Tablas

### sales — una fila por venta (829,262)
| Columna | Tipo | Significado |
|---|---|---|
| sale_id | entero | ID de la venta |
| date | texto `YYYY-MM-DD` | Fecha de la venta (2022-01-01 a 2023-09-30) |
| store_id | entero | Tienda → `stores` |
| product_id | entero | Producto → `products` |
| units | entero | Unidades vendidas (1 a 30, promedio 1.32) |

### products — 35 productos
| Columna | Tipo | Significado |
|---|---|---|
| product_id | entero | ID del producto |
| product_name | texto | Nombre |
| product_category | texto | Toys (9), Art & Crafts (8), Games (8), Sports & Outdoors (7), Electronics (3) |
| product_cost | decimal (USD) | Lo que le cuesta a la tienda |
| product_price | decimal (USD) | Precio de venta |

### stores — 50 tiendas
| Columna | Tipo | Significado |
|---|---|---|
| store_id | entero | ID de la tienda |
| store_name | texto | Nombre |
| store_city | texto | Ciudad de México donde está |
| store_location | texto | Downtown (29), Commercial (12), Residential (6), Airport (3) |
| store_open_date | texto `YYYY-MM-DD` | Fecha de apertura |

### inventory — stock actual por tienda y producto (1,593)
| Columna | Tipo | Significado |
|---|---|---|
| store_id | entero | Tienda |
| product_id | entero | Producto |
| stock_on_hand | entero | Unidades en la tienda al momento de la foto |

### calendar — 638 días
| Columna | Tipo | Significado |
|---|---|---|
| date | texto `YYYY-MM-DD` | Un día del periodo (sin huecos) |

## Relaciones
```
products 1 ── * sales * ── 1 stores
products 1 ── * inventory * ── 1 stores
calendar 1 ── * sales
```
