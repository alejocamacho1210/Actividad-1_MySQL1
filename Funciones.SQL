-- Tablas

CREATE TABLE vendedores (
    id_vendedor INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(50)
);

CREATE TABLE ventas (
    id_venta INT PRIMARY KEY AUTO_INCREMENT,
    id_vendedor INT,
    monto DECIMAL(10,2),
    fecha DATE,
    FOREIGN KEY (id_vendedor) REFERENCES vendedores(id_vendedor)
);

INSERT INTO vendedores (nombre) VALUES ('Carlos Pérez'), ('Ana Gómez'), ('Luis Torres');

INSERT INTO ventas (id_vendedor, monto, fecha) VALUES
(1, 150000, '2026-01-05'),
(1, 200000, '2026-02-10'),
(2, 300000, '2026-01-15'),
(2, 120000, '2026-03-01'),
(3, 500000, '2026-02-20');

CREATE TABLE clientes (
    id_cliente INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(50),
    ciudad VARCHAR(50)
);

INSERT INTO clientes (nombre, ciudad) VALUES
('Mariana Ruiz', 'Bucaramanga'),
('Jorge Salas', 'Bogotá');

CREATE TABLE paises (
    id_pais INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(50),
    poblacion BIGINT
);

INSERT INTO paises (nombre, poblacion) VALUES
('Colombia', 52000000),
('México', 128000000),
('Argentina', 46000000);

CREATE TABLE ciudades (
    id_ciudad INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(50)
);

INSERT INTO ciudades (nombre) VALUES
('Bucaramanga'), ('Girón'), ('Floridablanca'), ('Piedecuesta');


-- Funcion iva

DELIMITER $$
CREATE FUNCTION calcular_iva(precio DECIMAL(10,2))
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    RETURN precio * 0.19;
END$$
DELIMITER ;


-- Funcion celsius a fahrenheit

DELIMITER $$
CREATE FUNCTION celsius_a_fahrenheit(temp DECIMAL(6,2))
RETURNS DECIMAL(6,2)
DETERMINISTIC
BEGIN
    RETURN (temp * 9/5) + 32;
END$$
DELIMITER ;


-- Funcion descuento segun categoria

DELIMITER $$
CREATE FUNCTION calcular_descuento(precio DECIMAL(10,2), categoria VARCHAR(20))
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    DECLARE descuento DECIMAL(10,2);

    IF categoria = 'estandar' THEN
        SET descuento = precio * 0.05;
    ELSEIF categoria = 'vip' THEN
        SET descuento = precio * 0.15;
    ELSEIF categoria = 'palco' THEN
        SET descuento = precio * 0.25;
    ELSE
        SET descuento = 0;
    END IF;

    RETURN descuento;
END$$
DELIMITER ;


-- Funcion promedio de ventas por vendedor

DELIMITER $$
CREATE FUNCTION promedio_ventas_vendedor(id INT)
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    DECLARE promedio DECIMAL(10,2);
    SELECT AVG(monto) INTO promedio FROM ventas WHERE id_vendedor = id;
    RETURN promedio;
END$$
DELIMITER ;


-- Funcion bienvenida al cliente

DELIMITER $$
CREATE FUNCTION dar_bienvenida(id INT)
RETURNS VARCHAR(150)
DETERMINISTIC
BEGIN
    DECLARE nombre_cliente VARCHAR(50);
    SELECT nombre INTO nombre_cliente FROM clientes WHERE id_cliente = id;
    RETURN CONCAT('Bienvenido ', nombre_cliente, ', gracias por preferirnos');
END$$
DELIMITER ;


-- Funcion poblacion de un pais

DELIMITER $$
CREATE FUNCTION obtener_poblacion(pais VARCHAR(50))
RETURNS BIGINT
DETERMINISTIC
BEGIN
    DECLARE poblacion BIGINT;
    SELECT p.poblacion INTO poblacion FROM paises p WHERE p.nombre = pais;
    RETURN poblacion;
END$$
DELIMITER ;


-- Numero de ciudades y hora actual (esto va como procedimiento porque una funcion solo devuelve un valor)

DELIMITER $$
CREATE PROCEDURE ciudades_y_hora()
BEGIN
    SELECT COUNT(*) AS total_ciudades, NOW() AS hora_actual FROM ciudades;
END$$
DELIMITER ;


-- Pruebas

SELECT calcular_iva(100000);
SELECT celsius_a_fahrenheit(30);
SELECT calcular_descuento(200000, 'vip');
SELECT promedio_ventas_vendedor(1);
SELECT dar_bienvenida(1);
SELECT obtener_poblacion('Colombia');
CALL ciudades_y_hora();