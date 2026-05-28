
--crear base de datos prueba G1

--este permite crear una base de datos (SQL-LDD)
CREATE DATABASE prueba1;

--UTILIZAR LA BASE DE DATOS 
USE prueba1;

--CREAR UNA TABLA (SQL-LDD)
CREATE TABLE alumno (
id int not null,
nombre varchar(20) not null,
edad int not null,
matricula int not null,
direccion varchar (30) null,
CONSTRAINT pk_alumno
PRIMARY key (id),
CONSTRAINT unique_matricula
unique (matricula)
);

--agregar 2 alumnos (SQL-LMD)
insert into alumno (id, nombre, edad, matricula, direccion)
values (1, 'DARINKA', 21, 25301765, 'LOSFOKIN LAGOS'),
	   (2, 'PATRICIO', 27, 25300739, 'TEPEXIC');
	   
-- SELECCIONAR LOS ALUMNOS
SELECT *
FROM alumno;

--cambiar datos 
update alumno 
set nombre = 'DARINKIS'
WHERE ID = 1;




CREATE DATABASE pruebaatributos;

CREATE TABLE alumno(
num_alumno int not null PRIMARY KEY,
nombre varchar(50) not null, 
apellido_1 varchar(30) not null,
apellido_2 varchar(30) NULL,
fecha_naci date NOT NULL
);

INSERT INTO alumno
VALUES (1, 'Angel Patricio', 'Perez', 'Hernandez', '1998-12-08');


INSERT INTO alumno
VALUES (2, 'Ian Uriel', 'Rizo', NULL, '2007-07-25');

SELECT *
FROM alumno;

SELECT
	nombre, apellido_1, apellido_2, YEAR(fecha_naci),
	MONTH(fecha_naci), DAY(fecha_naci),
	(DATEDIFF(YEAR, fecha_naci, GETDATE())) AS Edad
FROM alumno;