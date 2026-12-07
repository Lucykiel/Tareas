USE jardineria;

-- Ejercicio: Cálculo de bonificación escalonada por empleado (CURSOR + NOT FOUND handler)
-- Crea un procedimiento almacenado llamado sp_calcular_bonificaciones_empleados que
-- recorra mediante un cursor los empleados que atienden clientes con pagos registrados y
-- calcule una bonificación escalonada según el importe total cobrado de sus clientes asignados:

-- 1. Tabla de destino: Crea (si no existe) una tabla permanente llamada
-- bonificacion_empleados con las columnas:
-- o codigo_empleado INT PRIMARY KEY
-- o nombre_completo VARCHAR(160)
-- o total_cobrado DECIMAL(15,2)
-- o porcentaje_bono DECIMAL(5,2)
-- o importe_bono DECIMAL(15,2)
-- Vacía la tabla antes de cada ejecución para reflejar los datos vigentes.

-- 2. Cursor: Declara un cursor que obtenga, por cada empleado con pagos asociados a sus
-- clientes (empleado → cliente → pago), su pk_empleado, su nombre_completo y la suma total cobrada (COALESCE(SUM(p.total), 0)).

-- 3. Manejador de fin de cursor: Declara una variable de control (v_fin INT DEFAULT 0) y un
-- DECLARE CONTINUE HANDLER FOR NOT FOUND SET v_fin = 1; para salir limpiamente del bucle LOOP cuando no haya más filas.

-- 4. Reglas de bonificación (condicionales dentro del bucle):
-- o Si total_cobrado es mayor que 50000: porcentaje_bono = 5.00 (5 %).
-- o Si total_cobrado está entre 20000 y 50000 (inclusive): porcentaje_bono = 3.00 (3%).
-- o Si total_cobrado es menor que 20000: porcentaje_bono = 1.00 (1%).
-- o Calcula importe_bono = ROUND(total_cobrado * (porcentaje_bono / 100), 2)
-- e inserta el registro en la tabla bonificacion_empleados.

-- Puntos clave:
-- o Orden de declaraciones en BEGIN ... END:
-- En MySQL, las variables (DECLARE v_...), el CURSOR y el HANDLER deben declararse antes
-- de cualquier sentencia ejecutable (CREATE TABLE, TRUNCATE, OPEN, IF, etc.).
-- Este es uno de los errores de sintaxis más habituales.
-- o Comprobación de v_fin justo después de FETCH:
-- Tras FETCH, cuando no quedan más filas, el handler pone v_fin = 1;
-- Comprobarlo inmediatamente con IF v_fin = 1 THEN LEAVE ... END IF;
-- evita procesar la última fila por duplicado.
-- o Cierre del cursor:
-- Recordar cerrar siempre CLOSE cur_empleados; al terminar.

DELIMITER $$

CREATE TABLE IF NOT EXISTS bonificacion_empleados (
  codigo_empleado INT PRIMARY KEY,
  nombre_completo VARCHAR(160),
  total_cobrado DECIMAL(15,2),
  porcentaje_bono DECIMAL(5,2),
  importe_bono DECIMAL(15,2)
);
$$

DROP PROCEDURE IF EXISTS sp_calcular_bonificaciones_empleados$$

CREATE PROCEDURE sp_calcular_bonificaciones_empleados()
BEGIN

  DECLARE v_id INT;
  DECLARE v_nombre VARCHAR(160);
  DECLARE v_total_cobrado DECIMAL(15,2);
  DECLARE v_porcentaje_bono DECIMAL(5,2);
  DECLARE v_importe_bono DECIMAL(15,2);
  DECLARE v_fin INT DEFAULT 0;

  DECLARE cur_empleados CURSOR FOR
    SELECT 
      e.pk_empleado,
      TRIM(CONCAT(e.nombre, ' ', e.apellido1, IFNULL(CONCAT(' ', e.apellido2), ''))) AS nombre_completo,
      COALESCE(SUM(p.total), 0) AS total_cobrado
    FROM empleado e
    JOIN cliente c ON e.pk_empleado = c.fk_representante_ventas
    JOIN pago p ON c.pk_cliente = p.fk_cliente
    GROUP BY e.pk_empleado, e.nombre, e.apellido1, e.apellido2;

  DECLARE CONTINUE HANDLER FOR NOT FOUND SET v_fin = 1;


  TRUNCATE TABLE bonificacion_empleados;

  OPEN cur_empleados;

  bucle: LOOP
    FETCH cur_empleados INTO v_id, v_nombre, v_total_cobrado;

    IF v_fin = 1 THEN
      LEAVE bucle;
    END IF;

    IF v_total_cobrado > 50000 THEN
      SET v_porcentaje_bono = 5.00;
    ELSEIF v_total_cobrado >= 20000 THEN
      SET v_porcentaje_bono = 3.00;
    ELSE
      SET v_porcentaje_bono = 1.00;
    END IF;

    SET v_importe_bono = ROUND(v_total_cobrado * (v_porcentaje_bono / 100), 2);

    INSERT INTO bonificacion_empleados (
      codigo_empleado, 
      nombre_completo, 
      total_cobrado, 
      porcentaje_bono, 
      importe_bono
    ) 
    VALUES (
      v_id, 
      v_nombre, 
      v_total_cobrado, 
      v_porcentaje_bono, 
      v_importe_bono
    );

  END LOOP bucle;

  CLOSE cur_empleados;

END$$

DELIMITER ;

CALL sp_calcular_bonificaciones_empleados();
SELECT * FROM bonificacion_empleados;

