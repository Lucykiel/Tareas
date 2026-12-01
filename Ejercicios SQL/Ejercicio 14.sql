USE jardineria;

-- Ejercicio 1: Promedio por partición sin colapsar filas (PARTITION BY)
-- Muestra de la tabla pago las columnas id_transaccion, fk_cliente, fecha_pago y total,
-- junto con una columna adicional llamada promedio_cliente que calcule el importe medio de
-- pago de ese mismo cliente, manteniendo todas las filas originales.

SELECT id_transaccion, fk_cliente, fecha_pago, total,
ROUND(AVG(total) OVER(PARTITION BY fk_cliente), 2) AS promedio_pago_cliente
FROM pago;

-- Ejercicio 2: Acumulado secuencial usando ROWS
-- Sobre la tabla pago, muestra id_transaccion, fk_cliente, fecha_pago, total y una
-- columna adicional denominada acumulado_rows con el total acumulado de pagos por
-- cliente, ordenando cada partición por fecha_pago y desempatando por id_transaccion.
-- Utiliza un marco físico (ROWS) desde el inicio de la partición hasta la fila actual.

SELECT id_transaccion, fk_cliente, fecha_pago, total,
SUM(total)
OVER(PARTITION BY fk_cliente
ORDER BY fecha_pago, id_transaccion
ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS acumulado_rows
FROM pago;

-- Ejercicio 3: Efecto de RANGE ante empates en el orden
-- Calcula el mismo acumulado por cliente del ejercicio anterior (columna acumulado_range),
-- pero ordenando cada partición únicamente por fecha_pago y utilizando un marco lógico (RANGE) desde el inicio de la partición hasta la fila actual.

SELECT id_transaccion, fk_cliente, fecha_pago, total,
SUM(total) OVER(PARTITION BY fk_cliente ORDER BY fecha_pago
RANGE BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS acumulado_rows
, RANK() OVER(PARTITION BY fk_cliente
ORDER BY fecha_pago) AS ranking_pagos
FROM pago;

-- Observa qué ocurre cuando un mismo cliente realiza dos pagos en la misma fecha y explica por qué difiere del resultado obtenido en el Ejercicio 2.

-- Rows suma de uno en uno sin importar las fechas. Mientras que Rank verifica las fechas
-- y si son iguales, repite el resultado final en esas fechas

-- Ejercicio 4: Promedio móvil global con ROWS
-- Sobre la tabla pago, muestra id_transaccion, codigo_cliente, fecha_pago, total y una columna promedio_movil_3 que calcule el promedio móvil global del importe (total)
-- considerando la fila actual y las 2 filas anteriores, según el orden fecha_pago e id_transaccion. Ordena el resultado final por esos mismos campos.

SELECT id_transaccion, fk_cliente, fecha_pago, total,
ROUND(AVG(total) OVER(ORDER BY fecha_pago, id_transaccion
ROWS BETWEEN 2 PRECEDING AND CURRENT ROW), 2) AS promedio_movil_3
FROM pago
ORDER BY fecha_pago, id_transaccion;


