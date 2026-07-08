/* Construccion de Base de Datos con SQL-LDD (CREATE, ALTER, DROP)

-- Crear una Base de Datos:

CREATE DATABASE empresa_patito;
GO

-- Utilizar la base de datos:

USE empresa_patito;
GO

-- Crear Tabla:

CREATE TABLE alumno(
	alumno_id INT,
	nombre VARCHAR(30),
	apellido_paterno VARCHAR(20),
	apellido_materno VARCHAR(20),
	fecha_nacimiento DATE, 
	correo VARCHAR(25)
);
GO

INSERT INTO alumno
VALUES (1, 'DOMINGO', 'SARABIA', 'MENDEZ', '1942-03-14', 'domingo@domingo.com');

VALUES (1, 'PATRICIO', 'PINEDA', 'ROBLES', '1912-05-14', 'patricio@patito.com');
GO

SELECT *
FROM alumno

DROP TABLE alumno*/

-- Sin restricciones 
--Primary Key

CREATE TABLE alumno(
	alumno_id INT PRIMARY KEY,
	nombre VARCHAR(30),
	apellido_paterno VARCHAR(20),
	apellido_materno VARCHAR(20),
	fecha_nacimiento DATE, 
	correo VARCHAR(25)
);
GO

INSERT INTO alumno
VALUES (1, 'DOMINGO', 'SARABIA', 'MENDEZ', '1942-03-14', 'domingo@domingo.com');

INSERT INTO alumno
VALUES (2, 'PATRICIO', 'PINEDA', 'ROBLES', '1912-05-14', 'patricio@patito.com');
GO

SELECT *
FROM alumno

DROP TABLE alumno

-- Segunda forma:

CREATE TABLE alumno(
	alumno_id INT NOT NULL,
	-- Restrincciones
	CONSTRAINT pk_alumno
	PRIMARY KEY(alumno_id),
	nombre VARCHAR(30),
	apellido_paterno VARCHAR(20),
	apellido_materno VARCHAR(20),
	fecha_nacimiento DATE, 
	correo VARCHAR(25)
);
GO

INSERT INTO alumno
VALUES (1, 'DOMINGO', 'SARABIA', 'MENDEZ', '1942-03-14', 'domingo@domingo.com');

INSERT INTO alumno
VALUES (2, 'PATRICIO', 'PINEDA', 'ROBLES', '1912-05-14', 'patricio@patito.com');
GO

SELECT *
FROM alumno

DROP TABLE alumno
GO

-- Tercera Forma:

CREATE TABLE alumno(
	alumno_id INT NOT NULL,
	nombre VARCHAR(30),
	apellido_paterno VARCHAR(20),
	apellido_materno VARCHAR(20),
	fecha_nacimiento DATE, 
	correo VARCHAR(25)
	-- Restrincciones
	CONSTRAINT pk_alumno
	PRIMARY KEY(alumno_id)
);
GO

INSERT INTO alumno
VALUES (1, 'DOMINGO', 'SARABIA', 'MENDEZ', '1942-03-14', 'domingo@domingo.com');

INSERT INTO alumno
VALUES (2, 'PATRICIO', 'PINEDA', 'ROBLES', '1912-05-14', 'patricio@patito.com');
GO

SELECT *
FROM alumno

-- Primary Key con IDENTIDY

CREATE TABLE categoria(
categoria_id INT IDENTITY (1,1) PRIMARY KEY,
nombre VARCHAR(25) NOT NULL,
activo BIT NOT NULL
);
GO

INSERT INTO categoria
VALUES ('carnes frias',1);

INSERT INTO categoria
VALUES ('carnes frias',1);

SELECT *
FROM categoria

DROP TABLE categoria;

-- RESTRINCCION CHEK

CREATE TABLE categoria(
categoria_id INT IDENTITY (1,1),
CONSTRAINT pk_categoria
PRIMARY KEY(categoria_id),
nombre VARCHAR(25) NOT NULL UNIQUE,
activo BIT NOT NULL
);
GO

INSERT INTO categoria
VALUES ('carnes frias',1);

INSERT INTO categoria
VALUES ('carnes frias',1);

SELECT *
FROM categoria

DROP TABLE categoria;

-- Segunda forma

CREATE TABLE categoria(
categoria_id INT IDENTITY (1,1),
CONSTRAINT pk_categoria
PRIMARY KEY(categoria_id),
nombre VARCHAR(25) NOT NULL
CONSTRAINT uq_categoria_nombre
UNIQUE,
activo BIT NOT NULL
);
GO

INSERT INTO categoria
VALUES ('carnes frias',1);

INSERT INTO categoria
VALUES ('carnes frias',1);

SELECT *
FROM categoria

DROP TABLE categoria;

--Tercera:

CREATE TABLE categoria(
categoria_id INT IDENTITY (1,1),
nombre VARCHAR(25) NOT NULL,
activo BIT NOT NULL,
CONSTRAINT uq_categoria_nombre
UNIQUE(nombre),
CONSTRAINT pk_categoria
PRIMARY KEY(categoria_id)
);
GO