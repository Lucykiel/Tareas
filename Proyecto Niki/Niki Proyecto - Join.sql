USE plataforma_steam;

-- CONSULTA: Vizualizar mejor la tabla Catalogo Usuarios

SELECT u.alias, cs.titulo, ev.nombre_estado 
FROM catalogo_usuarios AS cu
JOIN usuarios AS u ON u.pk_usuario = fk_usuario
JOIN catalogo_steam AS cs ON cs. pk_videojuego = cu.fk_videojuego
JOIN estado_videojuego_usuarios AS ev ON ev.pk_estado = cu.fk_estado
ORDER BY cs.pk_videojuego ASC;

-- ==============================================================================
-- CONSULTA: Detección de videojuegos huérfanos (sin usuarios asociados)
-- PROPÓSITO: Utilizar un LEFT JOIN combinado con un filtro IS NULL para 
-- identificar si existen registros en el catálogo general de Steam que ningún 
-- usuario haya añadido a su lista personal.
-- RESULTADO ESPERADO/JUSTIFICACIÓN: Devuelve un conjunto vacío, lo cual comprueba 
-- que el 100% de los 100 videojuegos del catálogo tienen al menos un usuario 
-- asociado en la tabla intermedia catalogo_usuarios.
-- ==============================================================================

SELECT cs.pk_videojuego, cs.titulo
FROM catalogo_steam AS cs
LEFT JOIN catalogo_usuarios AS cu ON cs.pk_videojuego = cu.fk_videojuego
WHERE cu.fk_videojuego IS NULL;

-- CONSULTA: Tabla Logros, vista completa
-- Se le agrego el simbolo de porcentaje, al numero entero de rareza global

SELECT l.pk_logro, cs.titulo, l.nombre_logro, l.descripción,
CONCAT(TRIM(TRAILING '0' FROM TRIM(TRAILING '.' FROM CAST(l.rareza_global AS CHAR))), '%') AS rareza_global
FROM logros AS l
JOIN catalogo_steam AS cs ON cs.pk_videojuego = l.fk_videojuego
ORDER BY l.pk_logro ASC;

-- CONSULTA: Practica funciones

SELECT UPPER(titulo) AS titulo_mayus,
ROUND(precio_base, 1) AS precio_redondeado,
LENGTH(desarrollador) AS tamano_nombre_dev,
DATEDIFF(CURRENT_DATE, fecha_lanzamiento) AS dias_desde_lanzamiento
FROM catalogo_steam;

-- CONSULTA: Mostrar todo el dinero que han gastado cada usuario, en sus videojuegos

SELECT DISTINCT u.alias,
SUM(CS.precio_base) OVER(PARTITION BY u.pk_usuario) AS Gasto_Total
FROM usuarios AS u
JOIN catalogo_usuarios AS cu ON cu.fk_usuario = u.pk_usuario
JOIN catalogo_steam AS cs ON cs.pk_videojuego = cu.fk_videojuego;





