# MiniStore - Outer JOINs

Ejercicio práctico de SQL para analizar diferencias entre el catálogo de productos y el historial de ventas usando `LEFT JOIN`, `RIGHT JOIN` y `FULL OUTER JOIN`.

## Estructura del repositorio

```text
outer-joins-ministore/
├── schema.sql
├── soluciones.sql
└── README.md
```

## Cómo ejecutar el ejercicio

1. Abrir SQL Server Management Studio (SSMS).
2. Ejecutar primero `schema.sql` para crear las tablas `productos` y `ventas` y cargar los datos.
3. Ejecutar después `soluciones.sql`.
4. Revisar especialmente los valores `NULL`, porque indican filas que no encontraron coincidencia entre ambas tablas.

## 1. ¿Por qué usé LEFT JOIN en la Consulta 1 y no INNER JOIN?

Usé `LEFT JOIN` porque la tabla que necesito conservar completa es `productos`. La consulta debe mostrar todos los productos del catálogo aunque alguno no tenga ventas relacionadas.

Si usara `INNER JOIN`, solo aparecerían los productos que tienen coincidencia en la tabla `ventas`. En este caso se perderían los productos 108 (`Hub USB-C 7p`) y 109 (`Parlante Bluetooth`), que nunca fueron vendidos.

Por eso, cuando `venta_id` aparece como `NULL`, significa que ese producto existe en el catálogo pero no tiene ninguna venta asociada.

## 2. ¿Por qué usé RIGHT JOIN en la Consulta 2?

En la Consulta 2 la tabla `productos` está a la izquierda y la tabla `ventas` está a la derecha:

```sql
FROM productos AS p
RIGHT JOIN ventas AS v
    ON p.producto_id = v.producto_id
```

El `RIGHT JOIN` conserva todas las filas de la tabla que está a la derecha, es decir, `ventas`. Esto permite detectar ventas cuyo `producto_id` no existe en el catálogo.

En los datos del ejercicio, la venta 10 tiene `producto_id = 999`. Como ese producto no existe en `productos`, las columnas provenientes de `productos` quedan en `NULL`.

## 3. ¿Qué representan los valores NULL en cada resultado?

Los `NULL` indican que no hubo una fila coincidente en la otra tabla.

En la Consulta 1, si `venta_id` es `NULL`, el producto existe en `productos` pero no tiene ventas. Eso ocurre con los productos 108 y 109.

En la Consulta 2, si `producto_id` de la tabla `productos` es `NULL`, significa que la venta existe pero su producto no está cargado en el catálogo. El ejemplo concreto es la venta 10, que tiene `producto_id = 999`.

Los `NULL` no son un error de la consulta. En este ejercicio son justamente la señal que permite detectar registros faltantes o huérfanos.

## 4. ¿Cuándo usaría FULL OUTER JOIN en un caso real?

Usaría `FULL OUTER JOIN` para hacer una auditoría o conciliación entre dos fuentes de datos cuando necesito conservar absolutamente todos los registros de ambas.

Por ejemplo, si una empresa tiene un catálogo maestro de productos en un sistema y las ventas en otro sistema, un `FULL OUTER JOIN` permite detectar al mismo tiempo:

- productos existentes en el catálogo pero sin ventas;
- productos que sí tienen ventas normales;
- ventas registradas con un producto que no existe en el catálogo.

Esto es útil antes de construir reportes o dashboards, porque permite revisar la calidad e integridad de los datos y corregir inconsistencias antes del análisis.
