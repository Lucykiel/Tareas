USE plataforma_steam;

-- Tabla auxiliar para dejar trazabilidad de las ejecuciones de mantenimiento
CREATE TABLE IF NOT EXISTS log_mantenimiento (
    pk_log INT AUTO_INCREMENT PRIMARY KEY,
    fecha_ejecucion DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    promociones_caducadas_reset INT NOT NULL DEFAULT 0,
    estado VARCHAR(20) NOT NULL,
    detalle VARCHAR(255) NOT NULL
);

DELIMITER //

CREATE PROCEDURE mantenimiento_plataforma_steam()
BEGIN
    DECLARE v_filas_afectadas INT DEFAULT 0;
    DECLARE v_mensaje_error VARCHAR(255) DEFAULT '';

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        GET DIAGNOSTICS CONDITION 1 v_mensaje_error = MESSAGE_TEXT;
        ROLLBACK;

        INSERT INTO log_mantenimiento (promociones_caducadas_reset, estado, detalle)
        VALUES (0, 'ERROR', LEFT(CONCAT('Fallo en mantenimiento: ', v_mensaje_error), 255));
    END;

    START TRANSACTION;

    -- Reinicia el descuento a 0 en promociones cuya fecha de fin ya pasó
    UPDATE promociones
    SET porcentaje_descuento = 0
    WHERE fecha_fin_oferta IS NOT NULL
      AND fecha_fin_oferta < CURRENT_DATE
      AND porcentaje_descuento > 0;

    SET v_filas_afectadas = ROW_COUNT();

    INSERT INTO log_mantenimiento (promociones_caducadas_reset, estado, detalle)
    VALUES (
        v_filas_afectadas,
        'OK',
        CONCAT('Promociones caducadas actualizadas a 0% descuento: ', v_filas_afectadas)
    );

    COMMIT;
END //

CREATE EVENT IF NOT EXISTS ev_mantenimiento_diario
ON SCHEDULE EVERY 1 DAY
STARTS (CURRENT_DATE + INTERVAL 1 DAY + INTERVAL 3 HOUR)
DO
    CALL mantenimiento_plataforma_steam();

DELIMITER ;

CALL mantenimiento_plataforma_steam();
SELECT * FROM log_mantenimiento;

-- Justificación: los descuentos en una tienda como Steam tienen fecha de caducidad; ejecutar el mantenimiento cada día (o cada semana)
-- mantiene vigentes los precios promocionales sin intervención manual y deja trazabilidad si falla alguna actualización.


