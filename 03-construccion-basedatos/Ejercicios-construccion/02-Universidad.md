## Universidad

```sql
CREATE DATABASE control_universidad;

USE control_universidad;

CREATE TABLE profesor (
    id_profesor INT PRIMARY KEY IDENTITY(1,1),
    clave_profesor VARCHAR(15) UNIQUE NOT NULL,
    nombre VARCHAR(30) NOT NULL,
    apellido1 VARCHAR(50) NOT NULL,
    apellido2 VARCHAR(50)
);

CREATE TABLE especialidad (
    id_especialidad INT PRIMARY KEY IDENTITY(1,1),
    nombre_especialidad VARCHAR(100) NOT NULL,
    id_profesor INT NOT NULL,
    FOREIGN KEY (id_profesor) REFERENCES profesor(id_profesor)
);

CREATE TABLE curso (
    id_curso INT PRIMARY KEY IDENTITY(1,1),
    nombre_curso VARCHAR(100) NOT NULL,
    creditos INT CHECK (creditos > 0) NOT NULL,
    id_profesor INT NOT NULL,
    FOREIGN KEY (id_profesor) REFERENCES profesor(id_profesor)
);
```

## Diagrama 
![Universidad](../../Img/SQL/Universidad.jpg)