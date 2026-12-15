# Maven Toys: qué reponer, dónde y cuánto

> Proyecto en construcción. Las secciones marcadas con *(pendiente)* se completan al final.

## Problema 🎯
Maven Toys es una cadena ficticia de 50 jugueterías en México.
**Pregunta de negocio:** ¿qué productos hay que reponer primero, en qué tiendas, y cuánto dinero está parado en inventario?

## Respuesta *(pendiente)*
_Ejemplo del formato: "Reponer N productos en M tiendas cuesta $X y evita perder unos $Y en ventas."_

## Cómo funciona
```
CSV crudos  →  SQLite (limpieza + análisis en SQL)  →  CSV finales  →  Power BI (dashboard)
data/raw       sql/                                    outputs/          dashboard/
```

## Datos
- Fuente: [Maven Analytics – Mexico Toy Sales](https://mavenanalytics.io/data-playground/mexico-toy-sales) (dominio público).
- 829,262 ventas entre ene-2022 y sep-2023, 35 productos, 50 tiendas, y una foto del inventario.
- Detalle: [docs/diccionario_datos.md](docs/diccionario_datos.md) · Calidad: [docs/calidad_datos.md](docs/calidad_datos.md)

## Resultado *(pendiente)*
_Captura del dashboard + la recomendación._

## Limitaciones
- El inventario es **una foto de un solo día**, no un historial. Las ventas perdidas por productos agotados solo se pueden estimar.
- *(agregar las que aparezcan)*

## Qué aprendí *(pendiente)*

## Estructura
| Carpeta | Contenido |
|---|---|
| `data/raw/` | CSV originales, sin tocar |
| `data/maven_toys.db` | Base SQLite lista para consultar |
| `sql/` | Scripts numerados en el orden en que se corren |
| `outputs/` | Tablas finales exportadas para Power BI |
| `dashboard/` | Archivo .pbix y capturas |
| `docs/` | Diccionario, calidad, decisiones, definiciones y retos |
