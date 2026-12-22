# Qué juguetes reponer primero en 50 tiendas

Proyecto de portafolio con **SQL y Power BI** para decidir qué productos reponer, en qué tiendas y cuánto cuesta. Maven Toys es una cadena ficticia de jugueterías en México.

| 371 | $163 mil | $2,229 |
|:---:|:---:|:---:|
| reposiciones urgentes | cuesta reponerlas | de ganancia en riesgo por día |

![Dashboard de reposición](img/04_dashboard.png)

## Pregunta

¿Qué productos hay que reponer primero, en qué tiendas, y cuánto dinero está parado en inventario?

## Datos

- Fuente: [Mexico Toy Sales, Maven Analytics](https://mavenanalytics.io/data-playground/mexico-toy-sales) (dominio público).
- **829,262 ventas** (ene 2022 a sep 2023), 35 productos, 50 tiendas y una foto del inventario.

## Proceso

Primero [limpié los datos](sql/01_limpieza.sql) en SQLite. Después, tres pasos:

### 1. Cuánto se vende por día

![Consulta de venta diaria](img/01_venta_diaria.png)

### 2. Qué urge reponer

Divido el stock para la venta diaria: así sé para cuántos días alcanza.

![Consulta para clasificar el stock](img/02_clasificar_stock.png)

### 3. Por dónde empezar

Pido lo necesario para 30 días y ordeno por la ganancia que se pierde si falta.

![Consulta de la lista de reposición](img/03_lista_reposicion.png)

## Hallazgos

- **371 reposiciones urgentes**; 77 ya están en cero.
- **5 productos concentran la mitad** de la ganancia en riesgo: Colorbuds, Playfoam, Barrel O' Slime, Etch A Sketch y Lego Bricks.
- Hay **$300,210 en inventario** (al costo). De ellos, $33,047 están en productos con stock para más de 90 días.

## Recomendación

Reponer primero **Colorbuds**: son 15 de las 371 reposiciones y el 16 % de la ganancia en riesgo. Y frenar las compras de lo que tiene más de 90 días de stock.

<sub>La venta diaria usa julio a septiembre 2023. La ganancia en riesgo es una estimación: supone que sin stock la venta se pierde. Más en el [detalle técnico](docs/detalle-tecnico.md).</sub>

## Herramientas

SQLite · Power BI · [Consultas](sql) · [Lista completa](outputs/lista_reposicion.csv) · [Informe .pbix](powerbi/dashboard_maven_toys.pbix)

## Autor

**Erick Moreno**, Ingeniero Industrial · [LinkedIn](https://www.linkedin.com/in/erickjoelmoreno)
