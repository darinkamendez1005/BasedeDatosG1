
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