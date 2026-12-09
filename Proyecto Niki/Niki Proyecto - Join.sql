USE plataforma_steam;

-- ==============================================================================
-- CONSULTA: Visualización detallada del catálogo de usuarios
-- PROPÓSITO: Combinar múltiples tablas mediante INNER JOIN para mostrar 
-- la relación entre el alias del usuario, el título del videojuego y su estado actual.
-- ==============================================================================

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

-- ==============================================================================
-- CONSULTA: Listado completo de logros con formato de rareza
-- PROPÓSITO: Vincular los logros con su respectivo videojuego y aplicar 
-- funciones de cadena para formatear el valor numérico de la rareza global con el símbolo '%'.
-- ==============================================================================

SELECT l.pk_logro, cs.titulo, l.nombre_logro, l.descripción,
CONCAT(TRIM(TRAILING '0' FROM TRIM(TRAILING '.' FROM CAST(l.rareza_global AS CHAR))), '%') AS rareza_global
FROM logros AS l
JOIN catalogo_steam AS cs ON cs.pk_videojuego = l.fk_videojuego
ORDER BY l.pk_logro ASC;

-- ==============================================================================
-- CONSULTA: Demostración de funciones nativas de MySQL
-- PROPÓSITO: Aplicar diversas funciones de manipulación de cadenas, redondeo, 
-- cálculo de longitudes y fechas (UPPER, ROUND, LENGTH, DATEDIFF).
-- ==============================================================================

SELECT UPPER(titulo) AS titulo_mayus,
ROUND(precio_base, 1) AS precio_redondeado,
LENGTH(desarrollador) AS tamano_nombre_dev,
DATEDIFF(CURRENT_DATE, fecha_lanzamiento) AS dias_desde_lanzamiento
FROM catalogo_steam;

-- ==============================================================================
-- CONSULTA: Gasto total acumulado por usuario usando Funciones de Ventana
-- PROPÓSITO: Utilizar una Window Function (SUM OVER PARTITION BY) para calcular 
-- el monto total gastado por cada usuario en sus videojuegos.
-- ==============================================================================

SELECT DISTINCT u.alias,
CONCAT(TRIM(TRAILING '.' FROM CAST(SUM(CS.precio_base) OVER(PARTITION BY u.pk_usuario) AS CHAR)), ' €') AS gasto_total
FROM usuarios AS u
JOIN catalogo_usuarios AS cu ON cu.fk_usuario = u.pk_usuario
JOIN catalogo_steam AS cs ON cs.pk_videojuego = cu.fk_videojuego;

-- ==============================================================================
-- CONSULTA: Catálogo económico (juegos de 20€ o menos)
-- PROPÓSITO: Realizar una selección simple con filtrado y ordenamiento 
-- alfabético para listar videojuegos accesibles, formateando el precio con 
-- símbolo de moneda.
-- ==============================================================================

SELECT pk_videojuego, titulo,
CONCAT(TRIM(TRAILING '0' FROM TRIM(TRAILING '.' FROM CAST(precio_base AS CHAR))), ' €') AS precio_base
FROM catalogo_steam
WHERE precio_base <= 20
ORDER BY titulo;

-- ==============================================================================
-- CONSULTA: Videojuegos con precio superior al promedio de su desarrollador (CTE)
-- PROPÓSITO: Sustituir el uso de una subconsulta correlacionada mediante una 
-- Expresión de Tabla Común (CTE) que calcula previamente el precio medio por 
-- estudio, identificando los títulos más costosos dentro de cada desarrolladora.
-- ==============================================================================

WITH precio_promedio_desarrollador AS(
SELECT desarrollador,
CONCAT(TRIM(TRAILING '.' FROM CAST(ROUND(AVG(precio_base), 2) AS CHAR)), ' €') AS precio_promedio
FROM catalogo_steam
GROUP BY desarrollador
)
SELECT cs.titulo, cs.desarrollador,
CONCAT(TRIM(TRAILING '.' FROM CAST(cs.precio_base AS CHAR)), ' €') AS precio_base, pd.precio_promedio
FROM catalogo_steam AS cs
JOIN precio_promedio_desarrollador AS pd ON cs.desarrollador = pd.desarrollador
WHERE cs.precio_base > pd.precio_promedio;

-- ==============================================================================
-- CONSULTA: Conteo de videojuegos por desarrollador
-- PROPÓSITO: Agrupar los títulos del catálogo por su estudio desarrollador y 
-- utilizar la función de agregación COUNT para calcular el total de videojuegos 
-- que ha lanzado cada empresa en la plataforma.
-- ==============================================================================

SELECT desarrollador, COUNT(*) AS total_videojuego
FROM catalogo_steam
GROUP BY desarrollador
ORDER BY total_videojuego DESC;

-- ==============================================================================
-- CONSULTA: Cálculo de precios con descuento promocional
-- PROPÓSITO: Relacionar el catálogo con la tabla de promociones mediante un JOIN 
-- y calcular matemáticamente el precio final aplicando el porcentaje de descuento.
-- ==============================================================================

SELECT cs.pk_videojuego, cs.titulo, cs.desarrollador,
CONCAT(TRIM(TRAILING '0' FROM TRIM(TRAILING '.' FROM CAST(cs.precio_base AS CHAR))), ' €') AS precio_base,
CONCAT(TRIM(TRAILING '.' FROM CAST(p.porcentaje_descuento AS CHAR)), '%') AS porcentaje_descuento,
CONCAT(TRIM(TRAILING '.' FROM CAST(ROUND(cs.precio_base * (1 - p.porcentaje_descuento / 100), 2) AS CHAR)), ' €') AS precio_descuento
FROM catalogo_steam AS cs
JOIN promociones AS p ON p.fk_videojuego = cs.pk_videojuego;

-- ==============================================================================
-- CONSULTA 10: Clasificación de videojuegos por rango de precio (CASE)
-- PROPÓSITO: Utilizar una estructura condicional CASE para categorizar
-- los videojuegos en niveles comerciales (Económico, Moderado, Premium) 
-- según su precio base.
-- ==============================================================================

SELECT titulo,
CONCAT(TRIM(TRAILING '0' FROM TRIM(TRAILING '.' FROM CAST(precio_base AS CHAR))), ' €') AS precio,
CASE WHEN precio_base = 0 THEN 'Gratuito (Free-to-Play)'
WHEN precio_base BETWEEN 0.01 AND 20 THEN 'Económico'
WHEN precio_base BETWEEN 20.01 AND 50 THEN 'Moderado'
ELSE 'Premium / AAA'
END AS categoria_precio
FROM catalogo_steam
ORDER BY precio_base DESC;

SELECT
    cs.pk_videojuego,
    cs.titulo,
    cs.precio_base,
    p.porcentaje_descuento,
    calcular_precio_descuento(cs.precio_base, p.porcentaje_descuento) AS precio_final
FROM catalogo_steam AS cs
JOIN promociones AS p ON p.fk_videojuego = cs.pk_videojuego;

-- Uso de porcentaje_logros_usuario sobre los juegos del catálogo de cada usuario
SELECT
    u.alias,
    cs.titulo,
    porcentaje_logros_usuario(cu.fk_usuario, cu.fk_videojuego) AS pct_logros
FROM catalogo_usuarios AS cu
JOIN usuarios AS u ON u.pk_usuario = cu.fk_usuario
JOIN catalogo_steam AS cs ON cs.pk_videojuego = cu.fk_videojuego
ORDER BY u.alias, pct_logros DESC;

-- Justificación: los descuentos en una tienda como Steam tienen fecha de caducidad; ejecutar el mantenimiento cada día (o cada semana)
-- mantiene vigentes los precios promocionales sin intervención manual y deja trazabilidad si falla alguna actualización.

-- Vista 1: Catálogo general, ofertas y logros públicos
CREATE OR REPLACE VIEW vista_catalogo_general AS
SELECT cs.*,
CONCAT(TRIM(TRAILING '.' FROM CAST(p.porcentaje_descuento AS CHAR)), '%') AS porcentaje_descuento,
calcular_precio_descuento(cs.precio_base, COALESCE(p.porcentaje_descuento, 0)) AS precio_final
FROM catalogo_steam AS cs
JOIN promociones AS p ON p.fk_videojuego = cs.pk_videojuego
AND (p.fecha_fin_oferta IS NULL OR p.fecha_fin_oferta >= CURRENT_DATE);

SELECT * FROM vista_catalogo_general;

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
WHERE u.alias = 'KiritoSwords';




