USE nomina;

-- Ejercicio 16. Stored Procedures
-- Utilizando la Base de Datos nomina:
-- Ejercicio 1. Stored Procedure: sp_empleados_departamento
-- Crear un Stored Procedure al cual se le envíe como parámetro de entrada el
-- pk_departamento y que devuelva los empleados que trabajan en el mismo: o Campos a devolver:
-- pk_empleado, nombre_completo, fk_departamento, nombre departamento
-- o Si el departamento no existe, que devuelva el mensaje:
-- 'El departamento no existe'
-- o Si no hay empleados en el departamento, que devuelva el mensaje:
-- 'El departamento no tiene empleados'

DELIMITER --

DROP PROCEDURE IF EXISTS sp_empleados_departamento --
CREATE PROCEDURE sp_empleados_departamento(IN p_id_departamento INT)
BEGIN
 IF NOT EXISTS (SELECT 1 FROM departamento WHERE pk_departamento = p_id_departamento) THEN
  SELECT 'El departamento no existe' AS mensaje;
 ELSEIF NOT EXISTS (SELECT 1 FROM empleado WHERE fk_departamento = p_id_departamento) THEN
  SELECT 'El departamento no tiene empleados' AS mensaje;
ELSE
 SELECT e.pk_empleado, CONCAT(e.nombre, ' ', e.apellido) AS nombre_completo,
 e.fk_departamento, d.departamento AS nombre_departamento
 FROM empleado AS e
 JOIN departamento AS d ON d.pk_departamento = e.fk_departamento
 WHERE e.fk_departamento = p_id_departamento;
 END IF;
END --

DELIMITER ;

CALL sp_empleados_departamento(7);

SELECT * FROM departamento;


USE jardineria;
-- Utilizando la Base de Datos jardinería:
-- Ejercicio 2: Clasificación del nivel de stock de un producto (IF / ELSEIF / ELSE)
-- Crea un Stored Procedure al cual denominarás sp_clasificar_stock_producto que reciba
-- como parámetro de entrada codigo_producto y devuelva mediante un parámetro de salida
-- estado_stock el nivel de inventario del producto:
-- o Si cantidad_en_stock es menor o igual a 0: 'Sin stock'.
-- o Si cantidad_en_stock está entre 1 y 15 (ambos inclusive): 'Stock bajo'.
-- o Si cantidad_en_stock es mayor que 15: 'Stock disponible'.
-- o Si el código de producto no existe en la tabla producto: 'Producto no encontrado'.

DELIMITER --

DROP PROCEDURE IF EXISTS sp_clasificar_stock_producto --
CREATE PROCEDURE sp_clasificar_stock_producto(IN p_codigo_producto VARCHAR(15), OUT p_estado_stock VARCHAR(30))
BEGIN
 DECLARE v_stock INT;
 IF NOT EXISTS (SELECT 1 FROM producto WHERE pk_producto = p_codigo_producto) THEN
  SET p_estado_stock = 'Producto no encontrado';
 ELSE
  SELECT cantidad_en_stock INTO v_stock
  FROM producto
  WHERE pk_producto = p_codigo_producto;
  IF v_stock <= 0 THEN
  SET p_estado_stock = 'Sin stock';
  ELSEIF v_stock >= 1 AND v_stock <= 15 THEN
  SET p_estado_stock = 'Stock bajo';
  ELSE
  SET p_estado_stock = 'Stock disponible';
  END IF;
 END IF;
END --

DELIMITER ;

SET @resultado = '';
CALL sp_clasificar_stock_producto('11679', @resultado);
SELECT @resultado AS estado_stock;

SELECT * FROM producto;

-- Ejercicio 3: Categorización del volumen de pagos de un cliente (CASE)
-- Crea un Stored Procedure al cual llamarás sp_evaluar_cliente_pagos que reciba el
-- parámetro codigo_cliente y muestre un mensaje (SELECT) con el nombre del cliente, el
-- total acumulado pagado en la tabla pago (usando 0 si no tiene pagos registrados) y su
-- categoría según el importe total acumulado:
-- o Menor de 1000: 'Cliente inicial'
-- o De 1000 a 10000 (inclusive): 'Cliente habitual'
-- o Mayor de 10000: 'Cliente VIP'
-- Utiliza una estructura CASE para asignar la categoría.

DELIMITER --

DROP PROCEDURE IF EXISTS sp_evaluar_cliente_pagos --
CREATE PROCEDURE sp_evaluar_cliente_pagos(IN p_id_cliente INT)
BEGIN
SELECT c.nombre_cliente, COALESCE(SUM(pa.total), 0) AS total_acumulado,
CASE 
WHEN COALESCE(SUM(pa.total), 0) < 1000 THEN 'Cliente inicial'
WHEN COALESCE(SUM(pa.total), 0) BETWEEN 1000 AND 10000 THEN 'Cliente habitual'
ELSE 'Cliente VIP'
END AS categoria_cliente
FROM cliente AS c
LEFT JOIN pago AS pa ON pa.fk_cliente = c.pk_cliente
WHERE c.pk_cliente = p_id_cliente
GROUP BY c.pk_cliente, c.nombre_cliente;
END --

DELIMITER ;

CALL sp_evaluar_cliente_pagos(1);

-- Ejercicio 4: Generación de calendario y detección de fechas sin pedidos
-- (REPEAT, tabla permanente y TEMPORARY TABLE)
-- Crea un Stored Procedure llamado sp_generar_fechas_sin_pedidos que reciba como
-- parámetro de entrada anio y realice las siguientes acciones:
-- 1. Crear una tabla permanente de calendario llamada calendario_fechas con una
-- columna fecha tipo DATE como clave primaria (PRIMARY KEY). Esta tabla debe conservar
-- las fechas de distintos años que se vayan cargando en ejecuciones sucesivas.
-- 2. Comprobación de pedidos: Verificar si existen registros en la tabla pedido
-- correspondientes al año anio: (YEAR(fecha_pedido) = anio).
-- 3. Rellenar el año haciendo uso de un bucle REPEAT: Si hay pedidos en ese año, inserta
-- todas las fechas desde el 1 de enero hasta el 31 de diciembre del anio recibido, usando
-- un bucle REPEAT ... UNTIL ... END REPEAT. Evita duplicados si el año ya estaba
-- cargado previamente en calendario_fechas. Para ello puedes usar la sentencia INSERT IGNORE.
-- 4. Tabla temporal de resultado: Si hubo pedidos en anio, crea o reemplaza una tabla
-- temporal llamada fechas_sin_pedidos que almacene todas las fechas (campo fecha) de
-- ese año en las que no haya habido pedidos, junto con una columna dia_semana que indique
-- el día de la semana en minúsculas (lunes, martes, miércoles, jueves, viernes,
-- sábado, domingo), ordenada por fecha.
-- 5. Si no hubo pedidos en anio, muestra un mensaje indicándolo.

DELIMITER //

DROP PROCEDURE IF EXISTS sp_generar_fechas_sin_pedidos //

CREATE PROCEDURE sp_generar_fechas_sin_pedidos(IN anio INT)
BEGIN
    DECLARE v_total_pedidos INT DEFAULT 0;
    DECLARE v_fecha_actual DATE;
    DECLARE v_fecha_fin DATE;

    CREATE TABLE IF NOT EXISTS calendario_fechas (
        fecha DATE PRIMARY KEY
    );

    SELECT COUNT(*) INTO v_total_pedidos
    FROM pedido
    WHERE YEAR(fecha_pedido) = anio;

    IF v_total_pedidos > 0 THEN
        SET v_fecha_actual = STR_TO_DATE(CONCAT(anio, '-01-01'), '%Y-%m-%d');
        SET v_fecha_fin = STR_TO_DATE(CONCAT(anio, '-12-31'), '%Y-%m-%d');

        REPEAT
            INSERT IGNORE INTO calendario_fechas (fecha) VALUES (v_fecha_actual);
            SET v_fecha_actual = DATE_ADD(v_fecha_actual, INTERVAL 1 DAY);
        UNTIL v_fecha_actual > v_fecha_fin
        END REPEAT;

        DROP TEMPORARY TABLE IF EXISTS fechas_sin_pedidos;
        
        CREATE TEMPORARY TABLE fechas_sin_pedidos AS
        SELECT 
            cf.fecha,
            ELT(DAYOFWEEK(cf.fecha), 'domingo', 'lunes', 'martes', 'miércoles', 'jueves', 'viernes', 'sábado') AS dia_semana
        FROM calendario_fechas cf
        WHERE YEAR(cf.fecha) = anio
          AND cf.fecha NOT IN (
              SELECT DISTINCT fecha_pedido 
              FROM pedido 
              WHERE YEAR(fecha_pedido) = anio
          )
        ORDER BY cf.fecha;

        SELECT CONCAT('¡Éxito! Se ha creado la tabla temporal "fechas_sin_pedidos" para el año ', anio) AS mensaje;

    ELSE
        SELECT CONCAT('Aviso: No existen pedidos registrados para el año ', anio, '. No se generó la tabla temporal.') AS mensaje;
    END IF;

END //

DELIMITER ;

-- Ejecutar el procedimiento para un año específico
CALL sp_generar_fechas_sin_pedidos(2009);

-- Consultar los resultados almacenados en la tabla temporal
SELECT * FROM fechas_sin_pedidos;


-- Ejercicio 5: Generación de calendario con bucle WHILE
-- Rehacer el procedimiento del ejercicio anterior usando un bucle WHILE ... DO ... END
-- WHILE en lugar de REPEAT, manteniendo exactamente el resto de la lógica (comprobación de
-- pedidos del año, tabla permanente calendario_fechas sin duplicados, tabla temporal
-- fechas_sin_pedidos con los campos fecha y dia_semana y mensaje si no hay pedidos).
-- Nombra el procedimiento sp_generar_fechas_sin_pedidos_while.

DELIMITER //

DROP PROCEDURE IF EXISTS sp_generar_fechas_sin_pedidos_while //

CREATE PROCEDURE sp_generar_fechas_sin_pedidos_while(IN anio INT)
BEGIN
    DECLARE v_total_pedidos INT DEFAULT 0;
    DECLARE v_fecha_actual DATE;
    DECLARE v_fecha_fin DATE;

    CREATE TABLE IF NOT EXISTS calendario_fechas (
        fecha DATE PRIMARY KEY
    );

    SELECT COUNT(*) INTO v_total_pedidos
    FROM pedido
    WHERE YEAR(fecha_pedido) = anio;

    IF v_total_pedidos > 0 THEN
        SET v_fecha_actual = STR_TO_DATE(CONCAT(anio, '-01-01'), '%Y-%m-%d');
        SET v_fecha_fin = STR_TO_DATE(CONCAT(anio, '-12-31'), '%Y-%m-%d');

        WHILE v_fecha_actual <= v_fecha_fin DO
            INSERT IGNORE INTO calendario_fechas (fecha) VALUES (v_fecha_actual);
            SET v_fecha_actual = DATE_ADD(v_fecha_actual, INTERVAL 1 DAY);
        END WHILE;

        DROP TEMPORARY TABLE IF EXISTS fechas_sin_pedidos;
        
        CREATE TEMPORARY TABLE fechas_sin_pedidos AS
        SELECT 
            cf.fecha,
            ELT(DAYOFWEEK(cf.fecha), 'domingo', 'lunes', 'martes', 'miércoles', 'jueves', 'viernes', 'sábado') AS dia_semana
        FROM calendario_fechas cf
        WHERE YEAR(cf.fecha) = anio
          AND cf.fecha NOT IN (
              SELECT DISTINCT fecha_pedido 
              FROM pedido 
              WHERE YEAR(fecha_pedido) = anio
          )
        ORDER BY cf.fecha;

        SELECT CONCAT('¡Éxito! Se ha creado la tabla temporal "fechas_sin_pedidos" para el año ', anio) AS mensaje;

    ELSE
        SELECT CONCAT('Aviso: No existen pedidos registrados para el año ', anio, '. No se generó la tabla temporal.') AS mensaje;
    END IF;

END //

DELIMITER ;

CALL sp_generar_fechas_sin_pedidos_while(2009);

-- Ejercicio 6: Generación de calendario con bucle LOOP
-- Rehacer el procedimiento del ejercicio anterior usando un bucle LOOP (con etiqueta y sentencia
-- LEAVE para salir al superar el 31 de diciembre) en lugar de REPEAT, manteniendo el resto de la
-- lógica y la salida esperada. Nombra el procedimiento sp_generar_fechas_sin_pedidos_loop.
-- A tomar en cuenta
--  Comprobación de existencia (IS NULL): Evita errores silenciosos o resultados confusos
-- usando IS NULL para verificar
--  COALESCE con SUM: En el segundo ejercicio, si un cliente aún no ha realizado pagos,
-- SUM(total) devolvería NULL; envolverlo con COALESCE(..., 0.00) garantiza que sea
-- reportado como 'Cliente inicial' sin problemas.

DELIMITER //

DROP PROCEDURE IF EXISTS sp_generar_fechas_sin_pedidos_loop //

CREATE PROCEDURE sp_generar_fechas_sin_pedidos_loop(IN anio INT)
BEGIN
    DECLARE v_total_pedidos INT DEFAULT 0;
    DECLARE v_fecha_actual DATE;
    DECLARE v_fecha_fin DATE;

    -- Tabla permanente de calendario
    CREATE TABLE IF NOT EXISTS calendario_fechas (
        fecha DATE PRIMARY KEY
    );

    -- Comprobar pedidos en el año asegurando el conteo con COALESCE
    SELECT COALESCE(COUNT(*), 0) INTO v_total_pedidos
    FROM pedido
    WHERE YEAR(fecha_pedido) = anio;

    IF v_total_pedidos IS NOT NULL AND v_total_pedidos > 0 THEN
        SET v_fecha_actual = STR_TO_DATE(CONCAT(anio, '-01-01'), '%Y-%m-%d');
        SET v_fecha_fin = STR_TO_DATE(CONCAT(anio, '-12-31'), '%Y-%m-%d');

        -- Bucle LOOP con etiqueta y LEAVE
        bucle_fechas: LOOP
            IF v_fecha_actual > v_fecha_fin THEN
                LEAVE bucle_fechas;
            END IF;

            INSERT IGNORE INTO calendario_fechas (fecha) VALUES (v_fecha_actual);
            SET v_fecha_actual = DATE_ADD(v_fecha_actual, INTERVAL 1 DAY);
        END LOOP bucle_fechas;

        -- Tabla temporal de resultado
        DROP TEMPORARY TABLE IF EXISTS fechas_sin_pedidos;
        
        CREATE TEMPORARY TABLE fechas_sin_pedidos AS
        SELECT 
            cf.fecha,
            ELT(DAYOFWEEK(cf.fecha), 'domingo', 'lunes', 'martes', 'miércoles', 'jueves', 'viernes', 'sábado') AS dia_semana
        FROM calendario_fechas cf
        WHERE YEAR(cf.fecha) = anio
          AND cf.fecha NOT IN (
              SELECT DISTINCT fecha_pedido 
              FROM pedido 
              WHERE YEAR(fecha_pedido) = anio
          )
        ORDER BY cf.fecha;

        SELECT CONCAT('¡Éxito! Se ha creado la tabla temporal "fechas_sin_pedidos" para el año ', anio) AS mensaje;

    ELSE
        SELECT CONCAT('Aviso: No existen pedidos registrados para el año ', anio, '. No se generó la tabla temporal.') AS mensaje;
    END IF;

END //

DELIMITER ;


CALL sp_generar_fechas_sin_pedidos_loop(2009);
SELECT * FROM fechas_sin_pedidos;


