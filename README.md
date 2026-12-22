# Saber qué juguetes reponer primero

Este proyecto ordena el inventario de 50 jugueterías con SQL y Power BI.
La empresa, Maven Toys, es ficticia.
El panel muestra qué falta, en qué tienda y cuánto cuesta reponerlo.

## Problema

- Hay productos que se están acabando en las tiendas.
- No se puede pedir todo a la vez.
- Había que saber por dónde empezar.

## Cómo funciona

1. Limpio los datos en SQLite.
2. Calculo cuánto vende cada tienda por día.
3. Calculo para cuántos días alcanza el stock.
4. Marco lo urgente.
5. Ordeno por la ganancia que se pierde si falta.
6. Muestro la lista en Power BI.

## Reglas simples

- Venta diaria: unidades de julio a septiembre 2023 ÷ 92.
- Reponer ya: el stock alcanza para 7 días o menos.
- Cuánto pedir: lo necesario para tener 30 días.
- Ganancia en riesgo: venta diaria × (precio − costo).

## Ejemplo real

Colorbuds en la tienda Puebla 1:

| Dato | Valor |
|---|---:|
| Venta diaria | 4.9 unidades |
| Stock | 11 unidades (unos 2 días) |
| Unidades a pedir | 137 |
| Costo de reponer | $957.63 |
| Ganancia en riesgo por día | $39.22 |

![Panel principal](./capturas/panel-principal.png)

## Hallazgo principal

**5 productos concentran la mitad de la ganancia en riesgo.**

## Resultado

| Total | Valor |
|---|---:|
| Reposiciones urgentes | 371 |
| De ellas, ya en cero | 77 |
| Costo de reponerlas | $163,410 |
| Ganancia en riesgo por día | $2,229 |
| Dinero en inventario (al costo) | $300,210 |

| Producto | Ganancia en riesgo por día |
|---|---:|
| Colorbuds | $352 |
| Playfoam | $205 |
| Barrel O' Slime | $200 |
| Etch A Sketch | $182 |
| Lego Bricks | $179 |

Empezaría por Colorbuds.

La ganancia en riesgo es una estimación.
Supone que sin stock la venta se pierde.

## Qué aprendí

- Escribir la pregunta en español antes de escribir SQL.
- Preguntarme qué es cada renglón de la tabla final.

## Detalle técnico completo

> **Métricas, decisiones y datos están en [este documento](./docs/detalle-tecnico.md).**

- Consultas: carpeta [sql](./sql). La final es [R11](./sql/R11_lista_reposicion.sql).
- Lista completa: [lista_reposicion.csv](./outputs/lista_reposicion.csv).
- Informe: [dashboard_maven_toys.pbix](./dashboard/dashboard_maven_toys.pbix).

## Datos

- [Mexico Toy Sales, de Maven Analytics](https://mavenanalytics.io/data-playground/mexico-toy-sales) (dominio público).

## Autor

Erick Moreno, Ingeniero Industrial.

- GitHub: [eriecua](https://github.com/eriecua)
- LinkedIn: [Erick Joel Moreno](https://www.linkedin.com/in/erickjoelmoreno)
