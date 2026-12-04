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





