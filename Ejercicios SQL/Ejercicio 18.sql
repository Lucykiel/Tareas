USE jardineria;

-- Registrar un pago con control de errores y ROLLBACK
-- Crea un procedimiento almacenado llamado sp_insertar_pago_simple que reciba como
-- parámetros de entrada:
-- o p_codigo_cliente INT
-- o p_forma_pago VARCHAR(40)
-- o p_id_transaccion VARCHAR(50)
-- o p_fecha_pago DATE
-- o p_total DECIMAL(15,2)
-- El procedimiento debe:
-- 1. Declarar un manejador de salida (DECLARE EXIT HANDLER FOR SQLEXCEPTION) que haga
-- ROLLBACK y muestre el mensaje 'Error al insertar el pago. Se ha hecho ROLLBACK.'.
-- 2. Comprobar que p_total > 0.
-- Si no lo es, mostrar el mensaje 'El importe debe ser mayor que 0.' y no insertar nada.
-- 3. Si p_total > 0, iniciar una transacción (START TRANSACTION), insertar la fila en la tabla
-- pago y confirmar con COMMIT, mostrando el mensaje 'Pago insertado correctamente.'.

DELIMITER //

DROP PROCEDURE IF EXISTS sp_insertar_pago_simple //
CREATE PROCEDURE sp_insertar_pago_simple(IN p_codigo_cliente INT,
 IN p_forma_pago VARCHAR(40),
 IN p_id_transaccion VARCHAR(50),
 IN p_fecha_pago DATE,
 IN p_total DECIMAL(15,2))
BEGIN
 DECLARE EXIT HANDLER FOR SQLEXCEPTION
  BEGIN
  ROLLBACK;
  SELECT 'Error al insertar el pago. Se ha hecho ROLLBACK.' AS mensaje;
 END;
 IF p_total <= 0 OR p_total IS NULL THEN
    SELECT 'El importe debe ser mayor que 0.' AS mensaje;
  ELSE
    START TRANSACTION;

    INSERT INTO pago (
      fk_cliente,
      forma_pago,
      id_transaccion,
      fecha_pago,
      total
    )
    VALUES (
      p_codigo_cliente,
      p_forma_pago,
      p_id_transaccion,
      p_fecha_pago,
      p_total
    );

    COMMIT;
    SELECT 'Pago insertado correctamente.' AS mensaje;
  END IF;
END //

DELIMITER ;


-- 1) Importe inválido (-10 <= 0): entra en el IF, muestra el aviso y no inserta nada
CALL sp_insertar_pago_simple(1, 'PayPal', 'TEST-1', '2026-12-01', -10);

-- 2) Error SQL (cliente 999999 inexistente): salta SQLEXCEPTION, ejecuta ROLLBACK y avisa
CALL sp_insertar_pago_simple(999999, 'PayPal', 'TEST-2', '2026-12-01', 150.00);

SELECT pk_cliente, nombre_cliente
FROM cliente
ORDER BY pk_cliente
LIMIT 5;

CALL sp_insertar_pago_simple(1, 'PayPal', 'TEST-4', '2026-12-01', 250.00);

SELECT fk_cliente, forma_pago, id_transaccion, fecha_pago, total
FROM pago
WHERE fk_cliente = 1 AND id_transaccion = 'TEST-4';

