USE jardineria;

-- 1) Usuario lector: solo SELECT en todas las tablas de jardineria desde localhost
CREATE USER IF NOT EXISTS 'lector_jardineria'@'localhost'
  IDENTIFIED BY 'CambiarClaveLector_2026!';

GRANT SELECT ON jardineria.* TO 'lector_jardineria'@'localhost';

-- 2) Usuario gestor de pedidos y pagos:
--    SELECT en todas las tablas de jardineria
--    INSERT y UPDATE solo en pedido y pago (sin DELETE ni permisos de esquema/admin)
CREATE USER IF NOT EXISTS 'gestor_ventas_jardineria'@'localhost'
  IDENTIFIED BY 'CambiarClaveGestor_2026';

GRANT SELECT ON jardineria.* TO 'gestor_ventas_jardineria'@'localhost';
GRANT INSERT, UPDATE ON jardineria.pedido TO 'gestor_ventas_jardineria'@'localhost';
GRANT INSERT, UPDATE ON jardineria.pago TO 'gestor_ventas_jardineria'@'localhost';

FLUSH PRIVILEGES;

SHOW GRANTS FOR 'lector_jardineria'@'localhost';
SHOW GRANTS FOR 'gestor_ventas_jardineria'@'localhost';

-- Cambiar la contraseña del usuario lector
ALTER USER 'lector_jardineria'@'localhost' IDENTIFIED BY 'paco';

-- Cambiar la contraseña del usuario gestor de pedidos y pagos
ALTER USER 'gestor_ventas_jardineria'@'localhost' IDENTIFIED BY 'paco';
