-- =================================================================
-- TALLER: CONSULTAS SQL DML - SOLUCIONARIO OFICIAL
-- Motor de Base de Datos: PostgreSQL
-- Base de Datos / Esquema: TiendaTech
-- =================================================================

-- -----------------------------------------------------------------
-- 🔹 BLOQUE 1: CONSULTAS BÁSICAS, FILTROS Y ORDENAMIENTO
-- -----------------------------------------------------------------

-- Ejercicio 1: Consulta general
-- Obtener nombre, email, ciudad y saldo de todos los clientes activos, ordenados alfabéticamente por su nombre.
SELECT nombre, email, ciudad
FROM clientes
WHERE activo = TRUE
ORDER BY nombre ASC;


-- Ejercicio 2: Filtrado por rango
-- Listar el nombre, precio y stock de todos los productos cuyo precio esté entre $100.00 y $500.00.
SELECT nombre, precio, stock
FROM productos
WHERE precio BETWEEN 100.00 AND 500.00;


-- Ejercicio 3: Búsqueda por patrones y operadores lógicos
-- Consultar todos los clientes cuyo correo electrónico termine en '@mail.com' y cuya ciudad sea 'Bogotá' o 'Medellín'.
SELECT id_cliente, nombre, email, ciudad
FROM clientes
WHERE email LIKE '%@mail.com'
  AND (ciudad = 'Bogotá' OR ciudad = 'Medellín');


-- Ejercicio 4: Valores nulos y operadores lógicos
-- Mostrar el nombre y ciudad de los clientes que no tienen registrado un número de teléfono (IS NULL).
SELECT nombre, ciudad
FROM clientes
WHERE telefono IS NULL;


-- Ejercicio 5: Cálculo de columnas derivadas
-- Listar el nombre de cada producto, su precio original, su porcentaje de descuento y el precio final con el descuento aplicado (alias: precio_con_descuento).
SELECT 
    nombre,
    precio AS precio_original,
    descuento_porcentaje,
    (precio - (precio * (descuento_porcentaje / 100.0))) AS precio_con_descuento
FROM productos;


-- Ejercicio 6: Top y ordenamiento descendente
-- Obtener los 3 productos más caros que se encuentren actualmente disponibles (disponible = TRUE).
SELECT nombre, precio, stock
FROM productos
WHERE disponible = TRUE
ORDER BY precio DESC
LIMIT 3;


-- -----------------------------------------------------------------
-- 🔹 BLOQUE 2: AGRUPACIÓN Y FUNCIONES DE AGREGACIÓN
-- -----------------------------------------------------------------

-- Ejercicio 7: Métricas globales
-- Calcular el total de productos en catálogo, el precio promedio, el precio mínimo y el precio máximo de todos los productos.
SELECT 
    COUNT(*) AS total_productos,
    AVG(precio) AS precio_promedio,
    MIN(precio) AS precio_minimo,
    MAX(precio) AS precio_maximo
FROM productos;


-- Ejercicio 8: Conteo agrupado
-- Contar cuántos clientes activos hay registrados por cada ciudad.
SELECT 
    ciudad,
    COUNT(*) AS total_clientes_activos
FROM clientes
WHERE activo = TRUE
GROUP BY ciudad
ORDER BY total_clientes_activos DESC;


-- Ejercicio 9: Suma acumulada agrupada
-- Calcular el total de ingresos recaudados (SUM(total)) por cada estado de pedido.
SELECT 
    estado,
    COUNT(*) AS total_pedidos,
    SUM(total) AS total_recaudado
FROM pedidos
GROUP BY estado
ORDER BY total_recaudado DESC;


-- Ejercicio 10: Promedio y filtrado de grupos con HAVING
-- Obtener el ID de la categoría y el precio promedio de sus productos, mostrando únicamente aquellas categorías cuyo precio promedio sea mayor a $300.00.
SELECT 
    id_categoria,
    AVG(precio) AS precio_promedio
FROM productos
GROUP BY id_categoria
HAVING AVG(precio) > 300.00;


-- Ejercicio 11: Conteo con condición agrupada
-- Mostrar la lista de clientes (id_cliente) que han realizado más de 1 pedido, indicando cuántos pedidos tienen en total.
SELECT 
    id_cliente,
    COUNT(*) AS total_pedidos
FROM pedidos
GROUP BY id_cliente
HAVING COUNT(*) > 1;


-- Ejercicio 12: Métricas de inventario
-- Mostrar por cada categoría (id_categoria) la suma total de unidades en stock, ordenando el resultado de mayor a menor stock.
SELECT 
    id_categoria,
    SUM(stock) AS stock_total
FROM productos
GROUP BY id_categoria
ORDER BY stock_total DESC;


-- -----------------------------------------------------------------
-- 🔹 BLOQUE 3: MODIFICACIÓN Y ACTUALIZACIÓN DE DATOS (UPDATE)
-- -----------------------------------------------------------------

-- Ejercicio 13: Actualización simple
-- Modificar el saldo del cliente con id_cliente = 2, asignándole un nuevo saldo de $100.00.
UPDATE clientes
SET saldo = 100.00
WHERE id_cliente = 2;


-- Ejercicio 14: Actualización con cálculo porcentual
-- Aumentar en un 10% el precio de todos los productos pertenecientes a la categoría 1 (Laptops).
UPDATE productos
SET precio = precio * 1.10
WHERE id_categoria = 1;


-- Ejercicio 15: Actualización condicional múltiple
-- Marcar como no disponibles (disponible = FALSE) todos los productos cuyo stock sea igual a 0.
UPDATE productos
SET disponible = FALSE
WHERE stock = 0;


-- Ejercicio 16: Actualización masiva de estado
-- Cambiar el estado a 'Entregado' a todos los pedidos que actualmente se encuentren en estado 'Enviado'.
UPDATE pedidos
SET estado = 'Entregado'
WHERE estado = 'Enviado';


-- -----------------------------------------------------------------
-- 🔹 BLOQUE 4: INSERCIONES ADICIONALES, SUBCONSULTAS Y ELIMINACIÓN
-- -----------------------------------------------------------------

-- Ejercicio 17: Inserción de nuevo registro
-- Insertar un nuevo cliente con datos ficticios con saldo de $250.00, estado activo y la fecha actual.
INSERT INTO clientes (nombre, email, ciudad, telefono, saldo, activo, fecha_registro)
VALUES ('Santiago Ospina', 'santiago.o@mail.com', 'Medellín', '3001234567', 250.00, TRUE, CURRENT_DATE);


-- Ejercicio 18: Subconsulta de comparación
-- Consultar el nombre y precio de todos los productos cuyo precio sea superior al precio promedio de todos los productos de la tienda.
SELECT nombre, precio
FROM productos
WHERE precio > (
    SELECT AVG(precio) 
    FROM productos
);


-- Ejercicio 19: Eliminación condicional
-- Eliminar todos los clientes que se encuentren inactivos (activo = FALSE) y que tengan un saldo igual a $0.00.
DELETE FROM clientes
WHERE activo = FALSE 
  AND saldo = 0.00;


-- Ejercicio 20: Subconsulta con borrado selectivo
-- Eliminar los pedidos cuyo estado sea 'Cancelado'.
DELETE FROM pedidos
WHERE estado = 'Cancelado';
