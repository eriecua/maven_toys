# Diccionario de datos (tablas limpias en `maven_toys.db`)

## sales — una fila por venta (829,262)
| Columna | Tipo | Significado |
|---|---|---|
| sale_id | entero | ID de la venta |
| date | texto `YYYY-MM-DD` | Fecha de la venta (2022-01-01 a 2023-09-30) |
| store_id | entero | Tienda → `stores` |
| product_id | entero | Producto → `products` |
| units | entero | Unidades vendidas (1 a 30, promedio 1.32) |

## products — 35 productos
| Columna | Tipo | Significado |
|---|---|---|
| product_id | entero | ID del producto |
| product_name | texto | Nombre |
| product_category | texto | Toys (9), Art & Crafts (8), Games (8), Sports & Outdoors (7), Electronics (3) |
| product_cost | decimal (USD) | Lo que le cuesta a la tienda |
| product_price | decimal (USD) | Precio de venta |

## stores — 50 tiendas
| Columna | Tipo | Significado |
|---|---|---|
| store_id | entero | ID de la tienda |
| store_name | texto | Nombre |
| store_city | texto | Ciudad de México donde está |
| store_location | texto | Downtown (29), Commercial (12), Residential (6), Airport (3) |
| store_open_date | texto `YYYY-MM-DD` | Fecha de apertura |

## inventory — stock actual por tienda y producto (1,593)
| Columna | Tipo | Significado |
|---|---|---|
| store_id | entero | Tienda |
| product_id | entero | Producto |
| stock_on_hand | entero | Unidades en la tienda al momento de la foto |

## calendar — 638 días
| Columna | Tipo | Significado |
|---|---|---|
| date | texto `YYYY-MM-DD` | Un día del periodo (sin huecos) |

## Tablas crudas (solo para ver la limpieza)
`raw_products` y `raw_calendar`: copias exactas del CSV. Ver `sql/01_carga_y_limpieza.sql`.

## Relaciones
```
products 1 ── * sales * ── 1 stores
products 1 ── * inventory * ── 1 stores
calendar 1 ── * sales
```
