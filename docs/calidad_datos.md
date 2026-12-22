# Reporte de calidad de datos (13 dic 2026)

## Resumen: datos limpios. Hay 2 cosas para decidir (ver al final).

| Revisión | Resultado |
|---|---|
| Ventas: rango de fechas | 2022-01-01 a 2023-09-30 |
| Días sin ventas dentro del rango | 0 |
| Vacíos en `sales` | 0 |
| Ventas con producto o tienda inexistente | 0 |
| Ventas con unidades ≤ 0 | 0 |
| Unidades por venta | mín 1, máx 30, promedio 1.32 |
| Productos con precio ≤ costo | 0 (todos dejan ganancia) |
| Inventario: combinaciones posibles (50 tiendas × 35 productos) | 1,750 |
| Inventario: combinaciones registradas | 1,593 (faltan 157) |
| Inventario: stock en cero | 77 |
| Combinaciones que **sí se vendieron** pero **no tienen fila** en inventario | 41 |

## Limpieza aplicada
1. Precios de `products`: venían como texto (`"$9.99 "`) → número. 
2. Fechas de `calendar`: venían como `M/D/YYYY` → `YYYY-MM-DD`.

## Para decidir antes de analizar
1. **¿Qué fecha tiene la foto del inventario?** El dataset no lo dice. La propuesta es asumir el día siguiente a la última venta (2023-10-01).
2. **¿Qué hacemos con las 41 combinaciones vendidas sin fila de inventario?** Opción A: tratarlas como stock 0 (agotadas). Opción B: tratarlas como "la tienda ya no lo vende". Esto cambia cuántos agotados hay.

Las decisiones se anotan en [decisiones.md](decisiones.md).
