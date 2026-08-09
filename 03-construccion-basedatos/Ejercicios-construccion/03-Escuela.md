## Escuela

```sql
CREATE DATABASE escuela;

USE escuela;

CREATE TABLE alumno (
    id_alumno INT PRIMARY KEY IDENTITY(1,1),
    matricula VARCHAR(15) UNIQUE NOT NULL,
    nombre VARCHAR(30) NOT NULL,
    apellido1 VARCHAR(50) NOT NULL,
    apellido2 VARCHAR(50),
    semestre INT CHECK (semestre > 0) NOT NULL
);

CREATE TABLE materia (
    id_materia INT PRIMARY KEY IDENTITY(1,1),
    clave_materia VARCHAR(15) UNIQUE NOT NULL,
    nombre_materia VARCHAR(100) NOT NULL,
    creditos INT CHECK (creditos > 0) NOT NULL
);

CREATE TABLE inscripcion (
    id_inscripcion INT PRIMARY KEY IDENTITY(1,1),
    fecha_inscripcion DATETIME2 NOT NULL,
    calificacion_final DECIMAL(10,2) CHECK (calificacion_final >= 0.0 AND calificacion_final <= 10.0) NOT NULL,
    id_alumno INT NOT NULL,
    id_materia INT NOT NULL,
    FOREIGN KEY (id_alumno) REFERENCES alumno(id_alumno),
    FOREIGN KEY (id_materia) REFERENCES materia(id_materia)
);
```

## Diagrama
![Escuela](../../Img/SQL/Escuela.jpg)