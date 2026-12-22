# Definiciones de métricas

Cada métrica que se use en el proyecto se define aquí **antes** de calcularla.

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
