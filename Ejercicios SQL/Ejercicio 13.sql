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
 FROM (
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





12. Devuelve un listado que muestre solamente los clientes que no han realizado
ningún pago.
13. Devuelve un listado que muestre solamente los clientes que sí han realizado algún
pago.
14.Devuelve un listado de los productos que nunca han aparecido en un pedido.
15.Devuelve el nombre, apellidos, puesto y teléfono de la oficina de aquellos
empleados que no sean representante de ventas de ningún cliente.


