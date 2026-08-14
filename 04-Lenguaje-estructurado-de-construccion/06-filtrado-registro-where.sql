/*===========================================================================================

DQL (Data Query Languaje) en SQLSERVER

Archivo: 06-filtrado-registro-where.sql

Descripcion: Se recuperaran unicamente las filas que cumplen determinadas condiciones mediante la clausula WHERE

ORDEN SINTACTICO:
FROM
JOINS/ON
WHERE
GROUP BY
HAVING
ORDER BY

ORDEN DE EJECUCION:
FROM / JOINS (INNER, LEFT, RIGHT, CROSS, FULL, SELF)
WHERE
GROUP BY
HAVING
SELECT
DISTINCT
ORDER BY
TOP

=============================================================================================

/*===========================================================================================
Sintaxis 


SELECT 
    columna_1,
    columna_2,
	columna_n
From nombre_tabla
WHERE condicion

NOTA: La condicion puede ser relacional y combinacion de esta con logica
NOTA: El SELECT no filtra registros lo hacen otros comandos  
===============================================================================================*/

-- Seleccionar el producto cuyo precio es $200
SELECT 
	p.codigo AS [codigo],
	p.nombre AS [producto],
	p.precio AS [precio]
FROM productos AS p
WHERE precio = 200


-- Seleccionar el cliente cuyo identificador es 25

SELECT
	c.id_cliente AS [ID],
	c.nombre AS [Nombre],
	c.apellido_paterno AS [Apellido paterno],
	c.apellido_materno AS [Apellido materno],
	c.fecha_nacimiento AS [Fecha de nacimiento],
	c.id_ciudad AS [Ciudad],
	c.sexo AS [Sexo],
	c.telefono AS [Teléfono],
	c.correo AS [Correo]
FROM clientes AS c
WHERE id_cliente = 25;

SELECT
	c.id_cliente,
	CONCAT(c.nombre, '',
	c.apellido_paterno, '',
	c.apellido_materno, '') AS [ClienteInfo]
FROM clientes AS c
WHERE c.id_cliente = 25;

--Comparación de cadenas de texto
--Los valores de texto debe escribirse entre comillas simples
--Seleccionar las catégorías donde el nombre sea Cómputo
SELECT 
	c.nombre AS [Categoría]
	
FROM categorias AS c
WHERE c.nombre = 'Cómputo';

--Seleccionar los datos del cliente con nombre Cliente1
SELECT 
	c.nombre AS [Numero de cliente]
FROM clientes AS c
WHERE c.nombre = 'Cliente1';

--Seleccionar los datos del empleado que no pertenezcan al departamento 1
SELECT 
	d.nombre
FROM departamentos AS d
WHERE d.nombre <> 'departamento 1';

--Seleccionar los datos de los productos donse el precio sea superior a $490
SELECT
	p.precio AS [Precio]
FROM productos AS p
WHERE p.precio > 490.0;

--Seleccionar los datos de los productos con existencia critica inferior a 10 unidades

SELECT
	p.existencia AS [Existencia]
FROM productos AS p
WHERE p.existencia <= 10;

--Seleccionar los datos de los empleados donde su salario sea de $30,000 en adelante

SELECT 
	e.salario AS [Salario]
FROM empleados AS e
WHERE e.salario < 30000;

-- seleccionar los datos de los productos donde el precio sea de $10 o menos
SELECT
	p.precio AS [Precio]
FROM productos AS p
WHERE p.precio <= 10;

-- Comparacion de fechas(las fechas deben de escribirse entre comillas simples, se recomienda el formato aaaa/mm/dd)


-- Seleccionar los datos de las ventas realizadas el 24 de Diciembre de 2025
SELECT
	v.id_venta,
	v.id_cliente,
	v.id_empleado,
	v.fecha,
FROM ventas AS v
WHERE fecha = '2025-12-24'

-- selecionar los datos de las ventas realizadas en los meses de abril
SELECT
	v.id_venta,
	v.id_cliente,
	v.id_empleado,
	v.fecha,
	YEAR(v.fecha) AS [Anio],
	MONTH(v.fecha) AS [Mes],
	DAY(v.fecha) AS [Dia]
FROM ventas AS v
WHERE MONTH (fecha) = 4

-- selecionar todas las ventas anteriores al 01 de febrero de 2025
SELECT
	v.id_venta,
	v.id_cliente,
	v.id_empleado,
	v.fecha,
	YEAR(v.fecha) AS [Anio],
	MONTH(v.fecha) AS [Mes],
	DAY(v.fecha) AS [Dia]
FROM ventas AS v
WHERE MONTH (fecha) = 4


-- Seleccionar las ventas anteriores al 01 de febrero del 2025

-- DISTINCT = quita elementos repetidos de una o la combinacion de columnas
SELECT DISTINCT
	sexo 
FROM clientes AS c


SELECT DISTINCT
	id_ciudad
FROM clientes


SELECT DISTINCT
	cu.nombre
FROM clientes AS c
INNER JOIN ciudades AS cu
ON c.id_ciudad = cu.id_ciudad

-- seleccionar los descuentos unicos de las ventas 
SELECT DISTINCT
	dv.descuento
FROM detalle_ventas AS dv
ORDER BY dv.descuento DESC


SELECT DISTINCT
	p.id_categoria
	p.id_proveedor
FROM productos AS p


--TOP = LIMITA LA CANTIDAD DE FILAS DEVUELTAS POR UNA CONSULTA
SELECT TOP (10) 
	dv.id_venta
	dv.precio
	dv.cantidad
	dv.descuento
FROM detalle_ventas AS dv


SELECT TOP (10) = PERCENT = muestra el porcentaje 
	dv.id_venta
	dv.precio
	dv.cantidad
	dv.descuento
FROM detalle_ventas AS dv

-- Seleccionar las fechas anteriores al 1 de febrero del 2025
SELECT
	v.id_venta,
	v.fecha,
	YEAR(v.fecha) AS [AÑO],
	MONTH(v.fecha) AS [MES],
	DAY(v.fecha) AS [DÍA],
	FORMAT (v.fecha, 'MMMM') AS [MES EN INGLÉS],
	UPPER (FORMAT (v.fecha, 'MMMM', 'es-ES')) AS [MES EN ESPAÑOL],
	FORMAT(v.fecha, 'MMMM') AS [MES ABREVIADO],
	FORMAT(v.fecha, 'MMM', 'es-ES') AS [MES ABREVIADO],
	FORMAT (v.fecha, 'dddd') AS [DÍA EN INLÉS],
	FORMAT (v.fecha, 'dddd', 'es-ES') AS [DÍA EN INGLÉS],
	v.id_cliente,
	v.id_empleado
FROM ventas AS v
WHERE fecha < '2025-02-01';

-- Seleccionar los datos de los productos mostraando el codigo y el valor del inventario donde el valor 
-- del inventario debe ser mayor a 50,000
SELECT 
	p.codigo AS codigo_producto
	p.existencia AS existencia 
	p.precio AS precio
	(p.precio * p.existencia) AS valor_inventario
FROM productos AS p
WHERE (p.precio * p.existencia) > 50000


--Mostrar los productos con precio que este entre $200 y $300 pesos
SELECT 
	p.codigo AS codigo_producto
	p.existencia AS existencia 
	p.precio AS precio
	(p.precio * p.existencia) AS valor_inventario
FROM productos AS p
WHERE precio >= 200 AND precio <= 300

-- INSTRUCCION BETWEEN 
SELECT 
	p.codigo AS codigo_producto
	p.existencia AS existencia 
	p.precio AS precio
	(p.precio * p.existencia) AS valor_inventario
FROM productos AS p
WHERE precio BETWEEN 200 AND precio <= 300










































