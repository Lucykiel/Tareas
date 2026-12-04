USE nomina;

-- Ejercicio 1. Función: fx_nombre_resumido
-- Crear una función UDF llamada nombre_resumido que reciba como parámetros un nombre
-- y un apellido y retorne un nombre en formato inicial de nombre + "." + apellido
-- en mayúsculas. Ejemplo: M. RODRIGUEZ.
-- Probar la función con una consulta basada en la tabla empleado. La consulta deberá mostrar
-- el pk_empleado, el nombre resumido (proveniente de la función) además de sus nombres y
-- apellidos y estar ordenadas por su apellido.

DELIMITER //

CREATE FUNCTION IF NOT EXISTS nombre_resumido(p_nombre VARCHAR(25), p_apellido VARCHAR(25))
RETURNS VARCHAR(30)
DETERMINISTIC
BEGIN
RETURN CONCAT(LEFT(p_nombre, 1), '. ', UPPER(p_apellido));
END;

DELIMITER ;

SELECT pk_empleado,
nombre_resumido(nombre, apellido) AS nombre_corto, nombre, apellido
FROM empleado
ORDER BY apellido;


-- Ejercicio 2. Función: fx_bonos_mes
-- 1. Crea una función llamado fx_bonos_mes que reciba como parámetros:
-- un mes (entre 1 y 12), la fecha de nacimiento, la fecha de contratación y el sueldo de un empleado.
-- o Si el empleado cumple años ese mes, entonces tendrá un bono de 500€
-- o Si el empleado cumple años en la empresa ese mes, entonces tendrá un bono del 10% de su sueldo.
-- 2. Probar la función creando una consulta basada en la tabla empleado.
-- La consulta deberá mostrar el código del empleado, su nombre y apellidos
-- concatenados, el mes actual, el sueldo, la fecha de contratación y la de nacimiento
-- además del bono a cobrar y estar ordenada por el Bono de forma descendente.
-- 3. Guarda la consulta como una vista llamada vista_bonos_del_mes.

DELIMITER //

CREATE FUNCTION IF NOT EXISTS fx_bonos_mes(p_mes INT, p_fecha_nacimiento DATE, p_fecha_contrato DATE, p_sueldo DECIMAL(10,2))
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
DECLARE v_bono DECIMAL(10,2);
SET v_bono = 0.00;
IF MONTH(p_fecha_nacimiento) = p_mes THEN
    SET v_bono = v_bono + 500.00;
END IF;
IF MONTH(p_fecha_contrato) = p_mes AND YEAR(p_fecha_contrato) < YEAR(CURRENT_DATE()) THEN
    SET v_bono = v_bono + (p_sueldo * 0.10);
END IF;
RETURN v_bono;
END;

DELIMITER ;

SELECT pk_empleado AS codigo_empleado,
CONCAT(nombre, ' ', apellido) AS nombre_completo,
MONTH(CURRENT_DATE()) AS mes_actual, sueldo, fecha_contrato, fecha_nacimiento,
fx_bonos_mes(MONTH(CURRENT_DATE()), fecha_nacimiento, fecha_contrato, sueldo) AS bono
FROM empleado
WHERE MONTH(fecha_nacimiento) = MONTH(CURRENT_DATE()) OR MONTH(fecha_contrato) = MONTH(CURRENT_DATE())
ORDER BY bono DESC;

CREATE OR REPLACE VIEW vista_bonos_del_mes AS
SELECT 
    pk_empleado AS codigo_empleado,
    CONCAT(nombre, ' ', apellido) AS nombre_completo,
    MONTH(CURRENT_DATE()) AS mes_actual,
    sueldo,
    fecha_contrato,
    fecha_nacimiento,
    fx_bonos_mes(MONTH(CURRENT_DATE()), fecha_nacimiento, fecha_contrato, sueldo) AS bono
FROM empleado
WHERE fx_bonos_mes(MONTH(CURRENT_DATE()), fecha_nacimiento, fecha_contrato, sueldo) > 0
ORDER BY bono DESC;

SELECT * FROM vista_bonos_del_mes;


-- Utilizando la Base de Datos jardinería:
-- Ejercicio 3: Stored Procedure sp_mayor_limite_credito(IN lc)
-- Crea un Stored Procedure que devuelva el nombre de los clientes con un límite de Crédito
-- superior al argumento lc del Stored Procedure.
USE jardineria;

DELIMITER --

DROP PROCEDURE IF EXISTS sp_mayor_limite_credito --

CREATE PROCEDURE sp_mayor_limite_credito(IN p_lc NUMERIC(15,2))
BEGIN
    SELECT nombre_cliente, limite_credito
    FROM cliente
    WHERE limite_credito > p_lc
    ORDER BY limite_credito DESC;
END --

DELIMITER ;

CALL sp_mayor_limite_credito(50000.00);




