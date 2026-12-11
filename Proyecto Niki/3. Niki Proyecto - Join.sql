USE plataforma_steam;

-- ==============================================================================
-- CONSULTA 1: Visualización detallada del catálogo de usuarios
-- PROPÓSITO: Combinar múltiples tablas mediante INNER JOIN para mostrar 
-- la relación entre el alias del usuario, el título del videojuego y su estado actual.
-- ==============================================================================

SELECT u.alias, cs.titulo, ev.nombre_estado
FROM catalogo_usuarios AS cu
JOIN usuarios AS u ON u.pk_usuario = cu.fk_usuario
JOIN catalogo_steam AS cs ON cs.pk_videojuego = cu.fk_videojuego
JOIN estado_videojuego_usuarios AS ev ON ev.pk_estado = cu.fk_estado
ORDER BY cs.pk_videojuego ASC;

-- ==============================================================================
-- CONSULTA 2: Detección de videojuegos huérfanos (sin usuarios asociados)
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

-- ==============================================================================
-- CONSULTA 3: Listado completo de logros con formato de rareza
-- PROPÓSITO: Vincular los logros con su respectivo videojuego y aplicar 
-- funciones de cadena para formatear el valor numérico de la rareza global con el símbolo '%'.
-- ==============================================================================

SELECT l.pk_logro, cs.titulo, l.nombre_logro, l.descripcion,
CONCAT(l.rareza_global, '%') AS rareza_global
FROM logros AS l
JOIN catalogo_steam AS cs ON cs.pk_videojuego = l.fk_videojuego
ORDER BY l.pk_logro ASC;

-- ==============================================================================
-- CONSULTA 4: Demostración de funciones nativas de MySQL
-- PROPÓSITO: Aplicar diversas funciones de manipulación de cadenas, redondeo, 
-- cálculo de longitudes y fechas (UPPER, ROUND, LENGTH, DATEDIFF).
-- ==============================================================================

SELECT UPPER(titulo) AS titulo_mayus,
ROUND(precio_base, 1) AS precio_redondeado,
LENGTH(desarrollador) AS tamano_nombre_dev,
DATEDIFF(CURRENT_DATE, fecha_lanzamiento) AS dias_desde_lanzamiento
FROM catalogo_steam;

-- ==============================================================================
-- CONSULTA 5: Gasto total acumulado por usuario usando Funciones de Ventana
-- PROPÓSITO: Utilizar una Window Function (SUM OVER PARTITION BY) para calcular 
-- el monto total gastado por cada usuario en sus videojuegos.
-- ==============================================================================

SELECT DISTINCT u.alias,
CONCAT(SUM(cs.precio_base) OVER(PARTITION BY u.pk_usuario), ' €') AS gasto_total
FROM usuarios AS u
JOIN catalogo_usuarios AS cu ON cu.fk_usuario = u.pk_usuario
JOIN catalogo_steam AS cs ON cs.pk_videojuego = cu.fk_videojuego;

-- ==============================================================================
-- CONSULTA 6: Catálogo económico (juegos de 20€ o menos)
-- PROPÓSITO: Realizar una selección simple con filtrado y ordenamiento 
-- alfabético para listar videojuegos accesibles.
-- ==============================================================================

SELECT pk_videojuego, titulo, precio_base
FROM catalogo_steam
WHERE precio_base <= 20
ORDER BY titulo;

-- ==============================================================================
-- CONSULTA 7: Videojuegos con precio superior al promedio de su desarrollador (CTE)
-- PROPÓSITO: Sustituir el uso de una subconsulta correlacionada mediante una 
-- Expresión de Tabla Común (CTE) que calcula previamente el precio medio por 
-- estudio, identificando los títulos más costosos dentro de cada desarrolladora.
-- ==============================================================================

WITH precio_promedio_desarrollador AS(
SELECT desarrollador,
ROUND(AVG(precio_base), 2) AS precio_promedio_num
FROM catalogo_steam
GROUP BY desarrollador
)
SELECT cs.titulo, cs.desarrollador, cs.precio_base,
CONCAT(pd.precio_promedio_num, ' €') AS precio_promedio
FROM catalogo_steam AS cs
JOIN precio_promedio_desarrollador AS pd ON cs.desarrollador = pd.desarrollador
WHERE cs.precio_base > pd.precio_promedio_num;

-- ==============================================================================
-- CONSULTA 8: Conteo de videojuegos por desarrollador
-- PROPÓSITO: Agrupar los títulos del catálogo por su estudio desarrollador y 
-- utilizar la función de agregación COUNT para calcular el total de videojuegos 
-- que ha lanzado cada empresa en la plataforma.
-- ==============================================================================

SELECT desarrollador, COUNT(*) AS total_videojuego
FROM catalogo_steam
GROUP BY desarrollador
ORDER BY total_videojuego DESC;

-- ==============================================================================
-- CONSULTA 9: Cálculo de precios con descuento promocional mediante función UDF
-- PROPÓSITO: Relacionar el catálogo con la tabla de promociones mediante un JOIN 
-- y calcular el precio final reutilizando la función calcular_precio_descuento.
-- ==============================================================================

SELECT cs.pk_videojuego, cs.titulo, cs.desarrollador, cs.precio_base,
CONCAT(p.porcentaje_descuento, '%') AS porcentaje_descuento,
CONCAT(calcular_precio_descuento(cs.precio_base, p.porcentaje_descuento), ' €') AS precio_descuento
FROM catalogo_steam AS cs
JOIN promociones AS p ON p.fk_videojuego = cs.pk_videojuego;

-- ==============================================================================
-- CONSULTA 10: Clasificación de videojuegos por rango de precio (CASE)
-- PROPÓSITO: Utilizar una estructura condicional CASE para categorizar
-- los videojuegos en niveles comerciales (Económico, Moderado, Premium) 
-- según su precio base.
-- ==============================================================================

SELECT titulo, precio_base,
CASE WHEN precio_base = 0 THEN 'Gratuito (Free-to-Play)'
WHEN precio_base BETWEEN 0.01 AND 20 THEN 'Económico'
WHEN precio_base BETWEEN 20.01 AND 50 THEN 'Moderado'
ELSE 'Premium / AAA'
END AS categoria_precio
FROM catalogo_steam
ORDER BY precio_base DESC;

-- ==============================================================================
-- PRUEBA DE FUNCIÓN UDF: Cálculo de porcentaje de logros por usuario y juego
-- PROPÓSITO: Invocar la función almacenada porcentaje_logros_usuario() sobre
-- la biblioteca de cada jugador para verificar su funcionamiento y obtener el
-- porcentaje real de logros desbloqueados en cada título adquirido.
-- ==============================================================================
SELECT u.alias, cs.titulo,
porcentaje_logros_usuario(cu.fk_usuario, cu.fk_videojuego) AS pct_logros
FROM catalogo_usuarios AS cu
JOIN usuarios AS u ON u.pk_usuario = cu.fk_usuario
JOIN catalogo_steam AS cs ON cs.pk_videojuego = cu.fk_videojuego
ORDER BY u.alias, pct_logros DESC;

-- Vista 1: Catálogo general y ofertas
CREATE OR REPLACE VIEW vista_catalogo_general AS
SELECT cs.pk_videojuego, cs.titulo, cs.desarrollador, cs.fecha_lanzamiento, cs.almacenamiento,
CONCAT(TRIM(TRAILING '0' FROM TRIM(TRAILING '.' FROM CAST(cs.precio_base AS CHAR))), ' €') AS precio_base,
CONCAT(TRIM(TRAILING '.' FROM CAST(p.porcentaje_descuento AS CHAR)), '%') AS porcentaje_descuento,
CONCAT(TRIM(TRAILING '.' FROM CAST(calcular_precio_descuento(cs.precio_base, p.porcentaje_descuento) AS CHAR)), ' €') AS precio_descuento
FROM catalogo_steam AS cs
JOIN promociones AS p ON p.fk_videojuego = cs.pk_videojuego
AND (p.fecha_fin_oferta IS NULL OR p.fecha_fin_oferta >= CURRENT_DATE);

SELECT * FROM vista_catalogo_general;

-- Vista 2: Biblioteca personal de un usuario concreto, junto a su porcentaje de logros
CREATE OR REPLACE VIEW vista_mi_biblioteca AS
SELECT u.alias, u.pais, cs.titulo, ev.nombre_estado, cu.fecha_adquisicion,
CONCAT(TRIM(TRAILING '.' FROM CAST(cu.horas_jugadas AS CHAR)), ' h') AS horas_jugadas,
cu.ultima_sesion,
porcentaje_logros_usuario(cu.fk_usuario, cu.fk_videojuego) AS pct_logros
FROM catalogo_usuarios AS cu
JOIN usuarios AS u ON u.pk_usuario = cu.fk_usuario
JOIN catalogo_steam AS cs ON cs.pk_videojuego = cu.fk_videojuego
JOIN estado_videojuego_usuarios AS ev ON ev.pk_estado = cu.fk_estado
WHERE u.alias = 'KiritoSwords';

SELECT * FROM vista_mi_biblioteca;


