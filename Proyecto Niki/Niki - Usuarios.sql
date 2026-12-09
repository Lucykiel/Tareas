USE plataforma_steam;

CREATE ROLE IF NOT EXISTS 'Administrador';
GRANT 



CREATE USER IF NOT EXISTS 'Michael'@'localhost'
IDENTIFIED BY 'Ruben';



-- 1. Crear roles
CREATE ROLE IF NOT EXISTS 'rol_admin_steam';
CREATE ROLE IF NOT EXISTS 'rol_jugador_steam';

-- 2. Privilegios del rol administrador (gestiona datos de tablas y consulta todo)
GRANT SELECT, INSERT, UPDATE, DELETE ON plataforma_steam.* TO 'rol_admin_steam';

-- 3. Privilegios del rol jugador (solo lectura en vistas filtradas)
GRANT SELECT ON plataforma_steam.vista_catalogo_general TO 'rol_jugador_steam';
GRANT SELECT ON plataforma_steam.vista_mi_biblioteca TO 'rol_jugador_steam';

-- 4. Crear usuarios (cuentas reales con contraseña para entrar en Workbench)
CREATE USER IF NOT EXISTS 'admin_steam'@'localhost' IDENTIFIED BY 'AdminSteam2026!';
CREATE USER IF NOT EXISTS 'jugador_01'@'localhost' IDENTIFIED BY 'JugadorSteam2026!';

-- 5. Asignar roles y activarlos por defecto al conectarse
GRANT 'rol_admin_steam' TO 'admin_steam'@'localhost';
SET DEFAULT ROLE 'rol_admin_steam' TO 'admin_steam'@'localhost';

GRANT 'rol_jugador_steam' TO 'jugador_01'@'localhost';
SET DEFAULT ROLE 'rol_jugador_steam' TO 'jugador_01'@'localhost';

FLUSH PRIVILEGES;


-- Vista 1: Catálogo general, ofertas y logros públicos
CREATE OR REPLACE VIEW vista_catalogo_general AS
SELECT
    cs.pk_videojuego,
    cs.titulo,
    cs.desarrollador,
    cs.fecha_lanzamiento,
    cs.almacenamiento,
    cs.precio_base,
    COALESCE(p.porcentaje_descuento, 0) AS porcentaje_descuento,
    calcular_precio_descuento(cs.precio_base, COALESCE(p.porcentaje_descuento, 0)) AS precio_final
FROM catalogo_steam AS cs
LEFT JOIN promociones AS p
    ON p.fk_videojuego = cs.pk_videojuego
   AND (p.fecha_fin_oferta IS NULL OR p.fecha_fin_oferta >= CURRENT_DATE);

-- Vista 2: Biblioteca personal de un usuario concreto ('jugador_01') sin estado 'Oculto'
-- Sustituye 'jugador_01' por el alias exacto de uno de tus 15 usuarios
CREATE OR REPLACE VIEW vista_mi_biblioteca AS
SELECT
    u.alias,
    u.pais,
    cs.titulo,
    ev.nombre_estado,
    cu.fecha_adquisicion,
    cu.horas_jugadas,
    cu.ultima_sesion,
    porcentaje_logros_usuario(cu.fk_usuario, cu.fk_videojuego) AS pct_logros
FROM catalogo_usuarios AS cu
JOIN usuarios AS u ON u.pk_usuario = cu.fk_usuario
JOIN catalogo_steam AS cs ON cs.pk_videojuego = cu.fk_videojuego
JOIN estado_videojuego_usuarios AS ev ON ev.pk_estado = cu.fk_estado
WHERE u.alias = 'jugador_01'
  AND ev.nombre_estado <> 'Oculto';







