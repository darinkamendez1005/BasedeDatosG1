## Hospital

```sql
CREATE DATABASE hospital;

USE hospital;

CREATE TABLE paciente (
    id_paciente INT PRIMARY KEY IDENTITY(1,1),
    nombre VARCHAR(30) NOT NULL,
    apellido1 VARCHAR(50) NOT NULL,
    apellido2 VARCHAR(50),
    fecha_nacimiento DATE NOT NULL
);

CREATE TABLE expediente_medico (
    id_expediente INT PRIMARY KEY IDENTITY(1,1),
    numero_expediente VARCHAR(20) UNIQUE NOT NULL,
    fecha_apertura DATE NOT NULL,
    tipo_sangre VARCHAR(5) NOT NULL,
    id_paciente INT UNIQUE NOT NULL,
    FOREIGN KEY (id_paciente) REFERENCES paciente(id_paciente)
);
```

## Diagrama:
![Hospital](../../Img/SQL/Hospital.jpg)