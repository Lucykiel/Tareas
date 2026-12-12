USE plataforma_steam;

-- Debe funcionar (lectura permitida en vistas)
SELECT * FROM plataforma_steam.vista_catalogo_general;
SELECT * FROM plataforma_steam.vista_mi_biblioteca;

-- Debe dar error de permisos (no tiene SELECT directo sobre tablas base)
SELECT * FROM plataforma_steam.usuarios;
SELECT * FROM plataforma_steam.catalogo_steam;

-- Debe dar error de permisos (no tiene INSERT, UPDATE ni DELETE)
INSERT INTO plataforma_steam.catalogo_steam (titulo, desarrollador, fecha_lanzamiento, almacenamiento, precio_base)
VALUES ('Juego Prueba', 'Estudio Test', '2025-01-01', '1 GB', 9.99);

UPDATE plataforma_steam.promociones SET porcentaje_descuento = 0 WHERE pk_promocion = 1;
DELETE FROM plataforma_steam.logros WHERE pk_logro = 1;