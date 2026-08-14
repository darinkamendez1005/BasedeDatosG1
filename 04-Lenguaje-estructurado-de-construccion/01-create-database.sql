/*==================================================================================
DQL (Data Query Languaje) en SQLServer

Archivo: 01-create-database.sql

Descripción: Crear la base de datos para la práctica de las consultas

====================================================================================*/

USE MASTER

IF DB_ID('comercial_db') IS NOT NULL
BEGIN
	ALTER DATABASE comercial_db
	SET SINGLE_USER
	WITH ROLLBACK IMMEDIATE

	DROP DATABASE comercial_db

END


CREATE DATABASE comercial_db


USE comercial_db


PRINT 'La base de datos se creó correctamente'

--SELECT DB_ID('comercial_db')