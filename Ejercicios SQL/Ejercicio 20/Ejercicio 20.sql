USE tienda_eventos;

-- Ejercicio 1. Comprobación y activación del planificador:
-- o Consulta el estado actual de la variable global event_scheduler.
-- o Si no está activa, habilítala mediante sentencia SQL para que los eventos puedan ejecutarse.

SET GLOBAL event_scheduler = ON;
SHOW GLOBAL VARIABLES LIKE 'event_scheduler';

-- Ejercicio 2. Evento de una sola ejecución (AT y ON COMPLETION PRESERVE):
-- o Crea un evento llamado activar_oferta_flash que se ejecute una sola vez, exactamente
-- 2 minutos después del momento actual: NOW().
-- o El evento debe actualizar la tabla productos poniendo en_oferta = TRUE todos los productos
-- cuyo precio sea superior a 50.00.
-- o Asegúrate de que el evento no se elimine automáticamente tras ejecutarse. 

CREATE EVENT activar_oferta_flash
ON SCHEDULE AT NOW() + INTERVAL 2 MINUTE
ON COMPLETION PRESERVE
DO
UPDATE productos SET en_oferta = TRUE WHERE precio > 50.00;

SELECT * FROM productos;

-- Ejercicio 3. Evento recurrente de limpieza (EVERY e INTERVAL):
-- o Crea un evento llamado limpiar_auditoria_antigua que se ejecute cada día, comenzando a partir de mañana a las 02:00:00.
-- o Su acción será eliminar de la tabla registros_auditoria todos los registros con una antigüedad superior a 30 días.

CREATE EVENT limpiar_auditoria_antigua
ON SCHEDULE EVERY 1 DAY
STARTS '2026-12-08 02:00:00'
DO
DELETE FROM registros_auditoria WHERE fecha_registro < DATE_SUB(NOW(), INTERVAL 30 DAY);

-- Ejercicio 4. Evento recurrente acotado en el tiempo (STARTS y ENDS):
-- o Crea un evento llamado depurar_carritos_campana que se ejecute cada 6 horas.
-- o Debe iniciarse dentro de 1 hora y finalizar exactamente 7 días después de su inicio.
-- o En cada ejecución, eliminará de la tabla carritos_abandonados aquellos carritos creados hace más de 7 días.

CREATE EVENT depurar_carritos_campana
ON SCHEDULE EVERY 6 HOUR
STARTS '2026-12-07 20:00:00'
ENDS '2026-12-14 20:00:00'
DO
DELETE FROM carritos_abandonados WHERE fecha_creacion < DATE_SUB(NOW(), INTERVAL 7 DAY);

-- Ejercicio 5. Consulta y verificación de metadatos:
-- o Muestra los eventos de la base de datos tienda_eventos usando SHOW EVENTS.
-- o Realiza una consulta contra INFORMATION_SCHEMA.EVENTS para obtener el nombre del
-- evento (EVENT_NAME), su estado (STATUS), el tipo (EVENT_TYPE), su definición
-- (EVENT_DEFINITION) y las fechas de inicio y fin (STARTS, ENDS) únicamente para la base de datos tienda_eventos

SHOW EVENTS;

SELECT EVENT_NAME, STATUS, EVENT_TYPE, EVENT_DEFINITION, STARTS, ENDS
FROM INFORMATION_SCHEMA.EVENTS 
WHERE EVENT_SCHEMA = 'tienda_eventos';

-- Ejercicio 6. Gestión y ciclo de vida:
-- o Deshabilita temporalmente el evento limpiar_auditoria_antigua sin borrarlo.
-- o Elimina el evento depurar_carritos_campana (evitando errores si no existiera).

ALTER EVENT limpiar_auditoria_antigua DISABLE;
DROP EVENT IF EXISTS depurar_carritos_campana;





