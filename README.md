# Maven Toys: qué reponer, dónde y cuánto

Maven Toys es una cadena ficticia de 50 jugueterías en México.
**Pregunta de negocio:** ¿qué productos hay que reponer primero, en qué tiendas, y cuánto dinero está parado en inventario?

## Respuesta 🎯

- **371 reposiciones urgentes** (producto en tienda con stock para 7 días o menos; 77 ya están en cero).
- Reponerlas hasta tener 30 días de stock cuesta **$163,410** (19,068 unidades).
- Mientras no se repongan, hay **$2,229 de ganancia en riesgo cada día**.
- **5 productos concentran la mitad de ese riesgo:** Colorbuds, Playfoam, Barrel O' Slime, Etch A Sketch y Lego Bricks.
- En total hay **$300,210 parados en inventario** (al costo).

**Recomendación:** empezar por Colorbuds. Son 15 de las 371 reposiciones y el 16 % de la ganancia en riesgo.

![Dashboard de reposición](dashboard/dashboard.png)

La lista completa, ordenada por lo que más duele, está en [outputs/lista_reposicion.csv](outputs/lista_reposicion.csv).

## Cómo funciona

```
CSV crudos  →  SQLite (limpieza + análisis en SQL)  →  CSV final  →  Power BI (dashboard)
data/raw       sql/                                    outputs/       dashboard/
```

| Paso | Regla |
|---|---|
| Venta diaria | Unidades de julio a septiembre 2023 ÷ 92 |
| Días de cobertura | Stock ÷ venta diaria |
| Reponer ya | 7 días o menos |
| Unidades a pedir | Venta diaria × 30 − stock |
| Ganancia en riesgo por día | Venta diaria × (precio − costo) |

La consulta final: [sql/R11_lista_reposicion.sql](sql/R11_lista_reposicion.sql).

## Datos

- Fuente: [Maven Analytics – Mexico Toy Sales](https://mavenanalytics.io/data-playground/mexico-toy-sales) (dominio público).
- 829,262 ventas entre ene-2022 y sep-2023, 35 productos, 50 tiendas y una foto del inventario.
- Detalle: [diccionario](docs/diccionario_datos.md) · [calidad](docs/calidad_datos.md) · [decisiones](docs/decisiones.md) · [definiciones](docs/definiciones.md)

## Limitaciones

- El inventario es **una foto**, no un historial, y no se sabe su fecha exacta.
- La ganancia en riesgo es una estimación: supone que sin stock la venta se pierde y el cliente no compra otra cosa.
- La venta diaria usa julio a septiembre, así que no anticipa la temporada alta de fin de año.
- Los 7 y 30 días son supuestos; falta conocer cuánto tarda el proveedor en entregar.
- 23 combinaciones tienda-producto con ventas recientes no tienen registro de inventario y quedan fuera de la lista.

## Siguiente paso

Conectar Power BI directo a la base para que la lista se actualice sin exportar el CSV a mano.

## Estructura

| Carpeta | Contenido |
|---|---|
| `data/raw/` | CSV originales, sin tocar |
| `data/maven_toys.db` | Base SQLite lista para consultar |
| `sql/` | Scripts numerados en el orden en que se corren |
| `outputs/` | Tabla final exportada para Power BI |
| `dashboard/` | Informe de Power BI, tema de colores y captura |
| `docs/` | Diccionario, calidad, decisiones, definiciones y retos |
