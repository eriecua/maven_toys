# Definiciones de métricas

Cada métrica que se use en el proyecto se define aquí **antes** de calcularla.

| Métrica | Fórmula | Nota |
|---|---|---|
| Ingreso | `units × product_price` | |
| Costo | `units × product_cost` | |
| Ganancia | `units × (product_price − product_cost)` | |
| Margen % | `ganancia ÷ ingreso` | |
| Dinero en inventario (al costo) | `stock_on_hand × product_cost` | Lo que la empresa tiene "parado" |
| Venta diaria promedio | `unidades vendidas en los últimos N días ÷ N` | _N por decidir (ej. 90 días)_ |
| Días de cobertura | `stock_on_hand ÷ venta diaria promedio` | Cuántos días aguanta el stock |
| Reponer | días de cobertura `<` _X_ | _X por decidir_ |
| Exceso | días de cobertura `>` _Y_ | _Y por decidir_ |
