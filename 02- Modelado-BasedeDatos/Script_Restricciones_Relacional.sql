--Crear Base de Datos

create database bdconstraint;
go

--Usar la Base de Datos 
use bdconstraint;
go

-- Crear tabla paciente

CREATE TABLE paciente(
	Idpaciente INT NOT NULL,
	Nombre VARCHAR (40) NOT NULL,
	Apellido1 VARCHAR(20) NOT NULL,
	Apellido2 VARCHAR(20) NULL,
	Fechanaci DATE NOT NULL,
	CONSTRAINT pk_paciente
	PRIMARY KEY (Idpaciente)
);
GO

CREATE TABLE expediente (
	Idexp INT NOT NULL PRIMARY KEY, 
	Fechaapertura DATE NOT NULL,
	Tiposangre CHAR(3) NULL,
	Idpaciente INT NOT NULL
	CONSTRAINT unique_idpaciente
	UNIQUE (Idpaciente),
	CONSTRAINT fk_expediente_paciente
	FOREIGN KEY(Idpaciente)
	REFERENCES paciente (Idpaciente)
);
GO

--Datos para la tabla 

insert into paciente
values (1, 'jose domingo', 'perez', 'hernandez', '1995-03-21');

insert into paciente
values (2, 'jose luis', 'herrera', 'gallardo', '1978-04-06');

insert into paciente
values (3, 'Darinka', 'hernandez', 'mendez', '2005-05-10');

insert into paciente
values (4, 'patricio fernando', 'panales', 'nolasco', '1998-12-06');

