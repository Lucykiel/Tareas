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


