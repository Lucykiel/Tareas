USE jardineria;

-- 1. Crea la siguiente consulta de UNION con la tabla de cliente, empleado y oficina.
-- La consulta deberá tener los siguientes campos: inicial, id, contacto, tipo, teléfono.
-- El campo inicial será la inicial del apellido
-- El campo id será el pk del cliente/empleado. Usa la función LPAD() para rellenar con ceros a la izquierda
-- El campo contacto será la concatenación del nombre + el (los) apellidos
-- El campo tipo será un valor literal que indique el tipo de contacto “cliente” o “empleado”.
-- El campo teléfono viene de la tabla cliente u oficina según el origen de datos. La consulta deberá ordenarse por el apellido.
-- Guarda la consulta como una vista, con el nombre vista_contactos.
CREATE OR REPLACE VIEW vista_contactos AS
WITH datos_combinados AS (
SELECT LEFT(apellido_contacto, 1) AS inicial,
LPAD(pk_cliente, 3, '0') AS id, TRIM(CONCAT(nombre_contacto, ' ', apellido_contacto)) AS contacto,
'cliente' AS tipo, telefono AS telefono, apellido_contacto AS apellido
FROM cliente
UNION
SELECT LEFT(e.apellido1, 1) AS inicial, LPAD(e.pk_empleado, 3, '0') AS id,
TRIM(CONCAT_WS(' ', e.nombre, e.apellido1, e.apellido2)) AS contacto, 'empleado' AS tipo,
o.telefono AS telefono, e.apellido1 AS apellido
FROM empleado AS e
JOIN oficina AS o ON e.fk_oficina = o.pk_oficina)
SELECT inicial, id, contacto, tipo, telefono
FROM datos_combinados
ORDER BY apellido;

SELECT * FROM vista_contactos;

-- 2. Usando el campo fk_cliente y una de las consultas de operaciones de conjunto (UNION,
-- INTERCEPT, EXCEPT), genera una lista de códigos de clientes que hayan hecho pedidos que
-- estén entregados y no tengan pagos. Guarda esta consulta como una vista con el nombre clientes_morosos.
CREATE OR REPLACE VIEW clientes_morosos AS
SELECT fk_cliente
FROM pedido
WHERE estado = 'Entregado'
EXCEPT
SELECT fk_cliente
FROM pago;

SELECT * FROM clientes_morosos;

-- 3. Usa la vista clientes_morosos junto con un INNER JOIN para mostrar los datos de los clientes sin pagos.
SELECT c.*
FROM cliente AS c
INNER JOIN clientes_morosos AS cm ON c.pk_cliente = cm.fk_cliente;

-- 4. Repite los puntos 2 y 3 para tener la lista de clientes con pagos. Al generar la lista de
-- clientes que hayan pagado (equivalente al punto 3) indica la fecha del pago y el importe.
CREATE OR REPLACE VIEW clientes_pagos AS
SELECT fk_cliente
FROM pedido
INTERSECT
SELECT fk_cliente
FROM pago;

SELECT * FROM clientes_pagos;

SELECT c.*, pa.fecha_pago, pa.total
FROM cliente AS c
INNER JOIN clientes_pagos AS cp ON c.pk_cliente = cp.fk_cliente
JOIN pago AS pa ON c.pk_cliente = pa.fk_cliente;






