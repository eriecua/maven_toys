# Método de análisis: las 6 preguntas

Cada resultado de una consulta se pasa por estas 6 preguntas. Así salen los hallazgos, sin depender de la intuición.

| # | Pregunta | Cómo se calcula | Ejemplo (nivel 1) |
|---|---|---|---|
| 1 | ¿Cuánto es por cada uno? | total ÷ cantidad | $14.44 M ÷ 829,262 ventas = **$17 por venta** |
| 2 | ¿Qué parte del total es? | parte ÷ total × 100 | Colorbuds ÷ ganancia total = **21 %** |
| 3 | ¿Cuántas veces más que el siguiente? | uno ÷ otro | Colorbuds ÷ Action Figure = **2.4 veces** |
| 4 | ¿Comparado con qué? | (actual ÷ anterior − 1) × 100 | ene–sep 2023 ÷ ene–sep 2022 − 1 = **+31 %** (el −1 quita el 100 % que ya existía) |
| 5 | ¿Por qué? | bajar un nivel de detalle | categoría → producto: Electronics tiene margen alto por **Colorbuds** |
| 6 | ¿Y qué? | conectar con la pregunta de negocio | pico en diciembre → **el inventario de octubre debe estar lleno** |

## Reglas
- Compara siempre periodos iguales (ene–sep con ene–sep).
- Si puedes, haz que la consulta calcule la división por ti:
  `SUM(s.units * p.product_price) / COUNT(*) AS ingreso_por_venta`

## Cómo decirlo a un gerente
**Dato → comparación → consecuencia.**
> "Vendemos $17 por compra (dato), casi siempre un solo producto (comparación); hay espacio para vender combos (consecuencia)."
