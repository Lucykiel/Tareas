USE plataforma_steam;

-- Crear los roles
CREATE ROLE IF NOT EXISTS 'rol_admin_steam';
CREATE ROLE IF NOT EXISTS 'rol_jugador_steam';

-- Privilegios del administrador
GRANT SELECT, INSERT, UPDATE, DELETE ON plataforma_steam.* TO 'rol_admin_steam';

-- Privilegios del rol jugador (solo lectura en vistas filtradas)
GRANT SELECT ON plataforma_steam.vista_catalogo_general TO 'rol_jugador_steam';
GRANT SELECT ON plataforma_steam.vista_mi_biblioteca TO 'rol_jugador_steam';

-- Crear usuarios
CREATE USER IF NOT EXISTS 'admin_steam'@'localhost' IDENTIFIED BY 'Paco';
CREATE USER IF NOT EXISTS 'KiritoSwords'@'localhost' IDENTIFIED BY 'Ruben';

-- Asignar roles y activarlos por defecto al conectarse
GRANT 'rol_admin_steam' TO 'admin_steam'@'localhost';
SET DEFAULT ROLE 'rol_admin_steam' TO 'admin_steam'@'localhost';

GRANT 'rol_jugador_steam' TO 'KiritoSwords'@'localhost';
SET DEFAULT ROLE 'rol_jugador_steam' TO 'KiritoSwords'@'localhost';

FLUSH PRIVILEGES;







