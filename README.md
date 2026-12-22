# Qué juguetes reponer primero en 50 tiendas

**SQL + Power BI** · Maven Toys, cadena ficticia en México

| 371 | $163 mil | $2,229 |
|:---:|:---:|:---:|
| reposiciones urgentes | cuesta reponerlas | de ganancia en riesgo por día |

![Panel de reposición](./capturas/panel-principal.png)

**Recomendación:** empezar por Colorbuds, Playfoam, Barrel O' Slime, Etch A Sketch y Lego Bricks. Concentran la mitad del riesgo.

## Qué hice

- Limpié 829 mil ventas y las crucé con el inventario (SQL: `JOIN`, `CTE`, `CASE`).
- Calculé para cuántos días alcanza cada producto en cada tienda.
- Ordené lo urgente por la ganancia que se pierde y lo llevé a un dashboard.

**Ver:** [consulta final](./sql/R11_lista_reposicion.sql) · [lista completa](./outputs/lista_reposicion.csv) · [informe Power BI](./dashboard/dashboard_maven_toys.pbix) · [detalle técnico](./docs/detalle-tecnico.md)

<sub>Urgente = stock para 7 días o menos, según las ventas de julio a septiembre 2023. La ganancia en riesgo es una estimación. Datos: [Maven Analytics](https://mavenanalytics.io/data-playground/mexico-toy-sales).</sub>

**Erick Moreno**, Ingeniero Industrial · [LinkedIn](https://www.linkedin.com/in/erickjoelmoreno)
