USE jardineria;
-- 1. Devuelve el nombre del cliente con mayor límite de crédito.
SELECT nombre_cliente, limite_credito
FROM cliente
WHERE limite_credito = (
 SELECT MAX(limite_credito)
 FROM cliente
);

-- 2. Devuelve el nombre del producto que tenga el precio de venta más caro.
SELECT nombre, precio_venta
FROM producto
WHERE precio_venta = (
 SELECT MAX(precio_venta)
 FROM producto
);

-- 3. Devuelve el nombre del producto del que se han vendido más unidades. (Tenga en
-- cuenta que tendrá que calcular cuál es el número total de unidades que se han
-- vendido de cada producto a partir de los datos de la tabla detalle_pedido)
SELECT pr.nombre
FROM producto AS pr
JOIN detalle_pedido AS dp ON pr.pk_producto = dp.fk_producto
GROUP BY pr.pk_producto, pr.nombre
HAVING SUM(dp.cantidad) = (
 SELECT MAX(total_unidades)
 FROM(
 SELECT SUM(cantidad) AS total_unidades
 FROM detalle_pedido
 GROUP BY fk_producto) AS subconsulta_totales
);

-- 4. Los clientes cuyo límite de crédito sea mayor que los pagos que haya realizado. (Sin utilizar INNER JOIN).
SELECT pk_cliente, nombre_cliente, limite_credito
FROM cliente
WHERE limite_credito > (
 SELECT COALESCE(SUM(total), 0)
 FROM pago
 WHERE pago.fk_cliente = cliente.pk_cliente
);

-- 5. Devuelve el producto que más unidades tiene en stock.
SELECT nombre, cantidad_en_stock
FROM producto
WHERE cantidad_en_stock = (
 SELECT MAX(cantidad_en_stock)
 FROM producto
)
LIMIT 1;

-- 6. Devuelve el producto que menos unidades tiene en stock.
SELECT nombre, cantidad_en_stock
FROM producto
WHERE cantidad_en_stock = (
 SELECT MIN(cantidad_en_stock)
 FROM producto
)
LIMIT 1;

-- 7. Devuelve el nombre, los apellidos y el email de los empleados que están a cargo de Alberto Soria.
SELECT CONCAT(e1.nombre, ' ', e1.apellido1, ' ', COALESCE(e1.apellido2, '')) AS nombre_completo, e1.email
FROM empleado AS e1
WHERE e1.fk_jefe = (
 SELECT e2.pk_empleado
 FROM empleado AS e2
 WHERE e2.nombre = 'Alberto' AND e2.apellido1 = 'Soria'
);

-- Subconsultas con ALL y ANY
-- 8. Devuelve el nombre del cliente con mayor límite de crédito.
SELECT nombre_cliente, limite_credito
FROM cliente
WHERE limite_credito >= ALL(
 SELECT limite_credito
 FROM cliente
);

-- 9. Devuelve el nombre del producto que tenga el precio de venta más caro.

SELECT nombre, precio_venta
FROM producto
WHERE precio_venta >= ALL(
 SELECT precio_venta
 FROM producto
);

-- 10.Devuelve el producto que menos unidades tiene en stock.

SELECT nombre, cantidad_en_stock
FROM producto
WHERE cantidad_en_stock <= ALL(
 SELECT cantidad_en_stock
 FROM producto
);

-- Subconsultas con IN y NOT IN
-- 11. Devuelve el nombre, apellido1 y cargo de los empleados que no representen a ningún cliente.
SELECT nombre, apellido1, puesto
FROM empleado
WHERE pk_empleado NOT IN(
 SELECT fk_representante_ventas
 FROM cliente
 WHERE fk_representante_ventas IS NOT NULL
);

-- 12. Devuelve un listado que muestre solamente los clientes que no han realizado ningún pago.
SELECT *
FROM cliente
WHERE pk_cliente NOT IN(
 SELECT fk_cliente
 FROM pago
 WHERE fk_cliente IS NOT NULL
);

-- 13. Devuelve un listado que muestre solamente los clientes que sí han realizado algún pago.

SELECT *
FROM cliente
WHERE pk_cliente IN(
 SELECT fk_cliente
 FROM pago
 WHERE fk_cliente IS NOT NULL
);

-- 14.Devuelve un listado de los productos que nunca han aparecido en un pedido.
SELECT *
FROM producto
WHERE pk_producto NOT IN(
 SELECT fk_producto
 FROM detalle_pedido
 WHERE fk_producto IS NOT NULL
);

-- 15.Devuelve el nombre, apellidos, puesto y teléfono de la oficina de aquellos empleados que no sean representante de ventas de ningún cliente.

SELECT CONCAT(e.nombre, ' ', e.apellido1, ' ', COALESCE(e.apellido2, '')) AS nombre_completo, e.puesto, o.telefono AS telefono_oficina
FROM empleado AS e
JOIN oficina AS o ON o.pk_oficina = e.fk_oficina
WHERE e.pk_empleado NOT IN(
 SELECT fk_representante_ventas
 FROM cliente
 WHERE fk_representante_ventas IS NOT NULL
);

-- 16. Devuelve las oficinas donde no trabajan ninguno de los empleados que hayan
-- sido los representantes de ventas de algún cliente que haya realizado la compra
-- de algún producto de la gama Frutales.

SELECT *
FROM oficina
WHERE pk_oficina NOT IN(
 SELECT em.fk_oficina
 FROM empleado AS em
 JOIN cliente AS cl ON cl.fk_representante_ventas = em.pk_empleado
 JOIN pedido AS pe ON pe.fk_cliente = cl.pk_cliente
 JOIN detalle_pedido AS dp ON dp.fk_pedido = pe.pk_pedido
 JOIN producto AS pr ON pr.pk_producto = dp.fk_producto
 JOIN gama_producto AS gp ON gp.pk_gama = pr.fk_gama
 WHERE gp.gama = 'Frutales'
);

-- 17. Devuelve un listado con los clientes que han realizado algún pedido pero no han realizado ningún pago.

SELECT DISTINCT cl.*
FROM cliente AS cl
JOIN pedido AS pe ON pe.fk_cliente = cl.pk_cliente
WHERE cl.pk_cliente NOT IN(
 SELECT fk_cliente
 FROM pago
 WHERE fk_cliente IS NOT NULL
);

-- Subconsultas con EXISTS y NOT EXISTS
-- 18.Devuelve un listado que muestre solamente los clientes que no han realizado ningún pago.

SELECT *
FROM cliente AS cl
WHERE NOT EXISTS(
 SELECT 1
 FROM pago AS pa
 WHERE pa.fk_cliente = cl.pk_cliente
);

-- 19. Devuelve un listado que muestre solamente los clientes que sí han realizado algún pago.

SELECT *
FROM cliente AS cl
WHERE EXISTS(
 SELECT 1
 FROM pago AS pa
 WHERE pa.fk_cliente = cl.pk_cliente
);

-- 20.Devuelve un listado de los productos que nunca han aparecido en un pedido.

SELECT *
FROM producto AS pr
WHERE NOT EXISTS(
 SELECT 1
 FROM detalle_pedido AS dp
 WHERE dp.fk_producto = pr.pk_producto
);

-- 21. Devuelve un listado de los productos que han aparecido en un pedido alguna vez.

SELECT *
FROM producto AS pr
WHERE EXISTS(
 SELECT 1
 FROM detalle_pedido AS dp
 WHERE dp.fk_producto = pr.pk_producto
);

-- Common Table Expressions (WITH)
-- 22.Elige dos subconsultas que se encuentren en la cláusula FROM y reescribelas utilizando la sintaxis moderna (con una CTE).

-- 1

WITH subconsulta_totales AS(
 SELECT fk_producto, SUM(cantidad) AS total_unidades
 FROM detalle_pedido
 GROUP BY fk_producto
)
SELECT pr.nombre
FROM producto AS pr
JOIN subconsulta_totales AS st ON pr.pk_producto = st.fk_producto
WHERE st.total_unidades = (
 SELECT MAX(total_unidades)
 FROM subconsulta_totales
);


-- 2

WITH pagos_por_cliente AS (
 SELECT fk_cliente, SUM(total) AS total_pagado
 FROM pago
 GROUP BY fk_cliente
)
SELECT cl.pk_cliente, cl.nombre_cliente, cl.limite_credito
FROM cliente AS cl
LEFT JOIN pagos_por_cliente AS ppc ON cl.pk_cliente = ppc.fk_cliente
WHERE cl.limite_credito > COALESCE(ppc.total_pagado, 0);




