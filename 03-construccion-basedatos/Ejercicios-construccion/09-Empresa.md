## Empresa_2

```sql
CREATE DATABASE empresa_2;

USE empresa_2;

CREATE TABLE sucursal (
sucursal_id INT PRIMARY KEY IDENTITY(1,1),
clave VARCHAR(20) UNIQUE NOT NULL,
nombre VARCHAR(100) NOT NULL,
ciudad VARCHAR(100) NOT NULL,
direccion VARCHAR(200)
);

CREATE TABLE departamento (
departamento_id INT PRIMARY KEY IDENTITY(1,1),
numero_departamento INT UNIQUE NOT NULL,
nombre VARCHAR(100) NOT NULL,
ubicacion VARCHAR(100),
sucursal_id INT NOT NULL,
FOREIGN KEY (sucursal_id) REFERENCES sucursal(sucursal_id)
);

CREATE TABLE puesto (
puesto_id INT PRIMARY KEY IDENTITY(1,1),
clave VARCHAR(20) UNIQUE NOT NULL,
nombre VARCHAR(100) NOT NULL,
salario DECIMAL(12,2) CHECK (salario > 0) NOT NULL,
sucursal_id INT NOT NULL,
FOREIGN KEY (sucursal_id) REFERENCES sucursal(sucursal_id)
);

CREATE TABLE empleado (
empleado_id INT PRIMARY KEY IDENTITY(1,1),
numero_empleado VARCHAR(20) UNIQUE NOT NULL,
nombre VARCHAR(100) NOT NULL,
apellido VARCHAR(100) NOT NULL,
antiguedad INT,
salario DECIMAL(12,2) CHECK (salario >= 0) NOT NULL,
departamento_id INT NOT NULL,
puesto_id INT NOT NULL,
FOREIGN KEY (departamento_id) REFERENCES departamento(departamento_id),
FOREIGN KEY (puesto_id) REFERENCES puesto(puesto_id)
);

CREATE TABLE proyecto (
proyecto_id INT PRIMARY KEY IDENTITY(1,1),
clave VARCHAR(20) UNIQUE NOT NULL,
nombre VARCHAR(100) NOT NULL,
fecha_inicio DATE,
fecha_fin DATE,
estatus VARCHAR(50),
departamento_id INT NOT NULL,
FOREIGN KEY (departamento_id) REFERENCES departamento(departamento_id)
);

CREATE TABLE capacitacion (
capacitacion_id INT PRIMARY KEY IDENTITY(1,1),
nombre VARCHAR(100) NOT NULL,
tema VARCHAR(100),
fecha_inicio DATE,
fecha_fin DATE,
duracion_horas INT CHECK (duracion_horas >= 0),
departamento_id INT NOT NULL,
FOREIGN KEY (departamento_id) REFERENCES departamento(departamento_id)
);

CREATE TABLE participa_proyecto (
empleado_id INT NOT NULL,
proyecto_id INT NOT NULL,
rol VARCHAR(50),
horas INT CHECK (horas >= 0),
PRIMARY KEY (empleado_id, proyecto_id),
FOREIGN KEY (empleado_id) REFERENCES empleado(empleado_id), 
FOREIGN KEY (proyecto_id) REFERENCES proyecto(proyecto_id)
);

CREATE TABLE empleado_capacitacion (
empleado_id INT NOT NULL,
capacitacion_id INT NOT NULL,
fecha_asistencia DATE,
PRIMARY KEY (empleado_id, capacitacion_id),
FOREIGN KEY (empleado_id) REFERENCES empleado(empleado_id),
FOREIGN KEY (capacitacion_id) REFERENCES capacitacion(capacitacion_id)
);
```

![Empresa_2](../../Img/SQL/empresa_2%20-%20dbo.png)