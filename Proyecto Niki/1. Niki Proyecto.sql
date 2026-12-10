-- DROP DATABASE plataforma_steam;

CREATE DATABASE IF NOT EXISTS plataforma_steam;
USE plataforma_steam;

-- Tabla auxiliar para dejar trazabilidad de las ejecuciones de mantenimiento
CREATE TABLE IF NOT EXISTS log_mantenimiento (
    pk_log INT AUTO_INCREMENT PRIMARY KEY,
    fecha_ejecucion DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    promociones_caducadas_reset INT NOT NULL DEFAULT 0,
    estado VARCHAR(20) NOT NULL,
    detalle VARCHAR(255) NOT NULL
);

CREATE TABLE IF NOT EXISTS usuarios(
 pk_usuario INT AUTO_INCREMENT PRIMARY KEY,
 alias VARCHAR(20) UNIQUE NOT NULL,
 contrasena_encriptada VARCHAR(10) UNIQUE NOT NULL,
 pais VARCHAR(20) NOT NULL
);

CREATE TABLE IF NOT EXISTS catalogo_steam(
 pk_videojuego INT AUTO_INCREMENT PRIMARY KEY,
 titulo VARCHAR(150) UNIQUE NOT NULL,
 desarrollador VARCHAR(100) NOT NULL,
 fecha_lanzamiento DATE NOT NULL,
 almacenamiento VARCHAR(20) NOT NULL,
 precio_base DECIMAL(5,2) NOT NULL CHECK (precio_base >= 0)
);

CREATE TABLE IF NOT EXISTS promociones(
 pk_promocion INT AUTO_INCREMENT PRIMARY KEY,
 fk_videojuego INTEGER NOT NULL,
 porcentaje_descuento TINYINT UNSIGNED DEFAULT 0,
 fecha_inicio_oferta DATE,
 fecha_fin_oferta DATE
);

CREATE TABLE IF NOT EXISTS logros(
 pk_logro INT AUTO_INCREMENT PRIMARY KEY,
 fk_videojuego INTEGER NOT NULL,
 nombre_logro VARCHAR(50) NOT NULL,
 descripcion VARCHAR(200) NOT NULL,
 rareza_global DECIMAL(4,2) NOT NULL
);

CREATE TABLE IF NOT EXISTS logros_usuarios(
 fk_usuario INTEGER NOT NULL,
 fk_logro INTEGER NOT NULL,
 fecha_desbloqueado DATE NOT NULL DEFAULT (CURRENT_DATE)
);

CREATE TABLE IF NOT EXISTS estado_videojuego_usuarios(
 pk_estado INT AUTO_INCREMENT PRIMARY KEY,
 nombre_estado ENUM('Cinta Azul', 'Terminado', 'Pendiente', 'Oculto', 'No Instalado', 'Wishlist') NOT NULL
);

CREATE TABLE IF NOT EXISTS catalogo_usuarios(
 fk_usuario INTEGER NOT NULL,
 fk_videojuego INTEGER NOT NULL,
 fk_estado INTEGER NOT NULL,
 fecha_agregado DATE,
 fecha_adquisicion DATE,
 horas_jugadas INT,
 ultima_sesion DATE
);


ALTER TABLE catalogo_steam AUTO_INCREMENT = 1;
ALTER TABLE promociones AUTO_INCREMENT = 1;
ALTER TABLE logros AUTO_INCREMENT = 1;

ALTER TABLE promociones
ADD FOREIGN KEY (fk_videojuego) REFERENCES catalogo_steam(pk_videojuego)
ON UPDATE CASCADE ON DELETE CASCADE,
ADD CONSTRAINT chk_porcentaje CHECK (porcentaje_descuento <= 100),
ADD CONSTRAINT chk_fechas_oferta CHECK (fecha_fin_oferta >= fecha_inicio_oferta);

ALTER TABLE logros
ADD FOREIGN KEY (fk_videojuego) REFERENCES catalogo_steam(pk_videojuego)
ON UPDATE CASCADE ON DELETE CASCADE;

ALTER TABLE logros_usuarios
ADD PRIMARY KEY (fk_usuario, fk_logro),
ADD CONSTRAINT logros_usuarios_usuario
FOREIGN KEY (fk_usuario) REFERENCES usuarios(pk_usuario)
ON UPDATE CASCADE ON DELETE CASCADE,
ADD CONSTRAINT logros_usuarios_logro
FOREIGN KEY (fk_logro) REFERENCES logros(pk_logro)
ON UPDATE CASCADE ON DELETE CASCADE;

ALTER TABLE catalogo_usuarios
ADD PRIMARY KEY (fk_usuario, fk_videojuego),
ADD FOREIGN KEY (fk_usuario) REFERENCES usuarios(pk_usuario)
ON UPDATE CASCADE ON DELETE CASCADE,
ADD FOREIGN KEY (fk_videojuego) REFERENCES catalogo_steam(pk_videojuego)
ON UPDATE CASCADE ON DELETE CASCADE,
ADD FOREIGN KEY (fk_estado) REFERENCES estado_videojuego_usuarios(pk_estado)
ON UPDATE CASCADE ON DELETE CASCADE;


DELIMITER //
CREATE TRIGGER generar_contrasena_azar
BEFORE INSERT ON usuarios
FOR EACH ROW
 BEGIN
  IF NEW.contrasena_encriptada IS NULL OR NEW.contrasena_encriptada = '' THEN
   SET NEW.contrasena_encriptada = SUBSTRING(MD5(RAND()), 1, 10);
  END IF;
END //

DELIMITER ;

DELIMITER //

CREATE TRIGGER verificar_posesion_juego_logro
BEFORE INSERT ON logros_usuarios
FOR EACH ROW
BEGIN
    DECLARE v_videojuego INT;
    DECLARE v_posee_juego INT;

    -- 1. Obtener el id del videojuego al que pertenece el logro que se intenta insertar
    SELECT fk_videojuego INTO v_videojuego
    FROM logros
    WHERE pk_logro = NEW.fk_logro;

    -- 2. Comprobar si el usuario tiene ese videojuego registrado en su catálogo
    SELECT COUNT(*) INTO v_posee_juego
    FROM catalogo_usuarios
    WHERE fk_usuario = NEW.fk_usuario 
      AND fk_videojuego = v_videojuego;

    -- 3. Si el resultado es 0 (no lo tiene), cancelar la inserción con un error
    IF v_posee_juego = 0 THEN
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'Error: El usuario no posee este videojuego en su catálogo, por lo que no puede desbloquear sus logros.';
    END IF;
END //

DELIMITER ;

DELIMITER //

-- 1. Calcula el precio final aplicando un porcentaje de descuento, funcion UDF 1
CREATE FUNCTION calcular_precio_descuento(
    p_precio DECIMAL(5,2),
    p_descuento TINYINT UNSIGNED
)
RETURNS DECIMAL(6,2)
DETERMINISTIC
BEGIN
    DECLARE v_precio DECIMAL(6,2);
    DECLARE v_desc TINYINT UNSIGNED;

    SET v_precio = COALESCE(p_precio, 0.00);
    SET v_desc = LEAST(COALESCE(p_descuento, 0), 100);

    RETURN ROUND(v_precio * (1 - (v_desc / 100)), 2);
END //

-- 2. Calcula el porcentaje de logros desbloqueados por un usuario en un videojuego, funcion UDF 2
CREATE FUNCTION porcentaje_logros_usuario(
    p_usuario INT,
    p_videojuego INT
)
RETURNS DECIMAL(5,2)
READS SQL DATA
BEGIN
    DECLARE v_total_logros INT DEFAULT 0;
    DECLARE v_logros_desbloqueados INT DEFAULT 0;

    SELECT COUNT(*) INTO v_total_logros
    FROM logros
    WHERE fk_videojuego = p_videojuego;

    IF v_total_logros = 0 THEN
        RETURN 0.00;
    END IF;

    SELECT COUNT(*) INTO v_logros_desbloqueados
    FROM logros_usuarios AS lu
    JOIN logros AS l ON l.pk_logro = lu.fk_logro
    WHERE lu.fk_usuario = p_usuario
      AND l.fk_videojuego = p_videojuego;

    RETURN ROUND((v_logros_desbloqueados / v_total_logros) * 100, 2);
END //

DELIMITER ;

-- 1. Vista info_tablas (Estructura de columnas)
CREATE OR REPLACE VIEW info_tablas AS
SELECT 
 TABLE_NAME AS 'Tabla',
 COLUMN_NAME AS 'Campo',
 DATA_TYPE AS 'Tipo',
 CHARACTER_MAXIMUM_LENGTH AS 'Tamano',
 COLUMN_KEY AS 'Claves',
 COLUMN_COMMENT AS 'Comentarios del campo'
FROM information_schema.COLUMNS
WHERE TABLE_SCHEMA = 'plataforma_steam';

SELECT * FROM info_tablas;

-- 2. Vista registros_tablas (Nombre y número de registros usando UNION)
CREATE OR REPLACE VIEW registros_tablas AS
SELECT 'usuarios' AS Tabla, COUNT(*) AS Total_Registros FROM usuarios
UNION
SELECT 'catalogo_steam', COUNT(*) FROM catalogo_steam
UNION
SELECT 'promociones', COUNT(*) FROM promociones
UNION
SELECT 'logros', COUNT(*) FROM logros
UNION
SELECT 'logros_usuarios', COUNT(*) FROM logros_usuarios
UNION
SELECT 'estado_videojuego_usuarios', COUNT(*) FROM estado_videojuego_usuarios
UNION
SELECT 'catalogo_usuarios', COUNT(*) FROM catalogo_usuarios;

SELECT * FROM registros_tablas;

-- 3. Vista estructura_bbdd (Objetos, tablas, triggers y rutinas)
CREATE OR REPLACE VIEW estructura_bbdd AS
SELECT TABLE_NAME AS 'Objeto', TABLE_TYPE AS 'Tipo'
FROM information_schema.TABLES
WHERE TABLE_SCHEMA = 'plataforma_steam'
UNION
SELECT EVENT_OBJECT_TABLE AS 'Tabla', TRIGGER_NAME AS 'Trigger'
FROM information_schema.TRIGGERS
WHERE TRIGGER_SCHEMA = 'plataforma_steam'
UNION
SELECT ROUTINE_NAME AS 'Objeto', ROUTINE_TYPE AS 'Tipo'
FROM information_schema.ROUTINES
WHERE ROUTINE_SCHEMA = 'plataforma_steam';

SELECT * FROM estructura_bbdd;




