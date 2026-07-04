## Diccionario de Datos de la base de control escolar 

1. Informacion General 

|   Elemento   |     Valor    |
| ------------ | ------------ |
|   Proyecto   | Control escolar |
|    Version   |     1.0      |
|     Fecha    |  Junio 2026  |
|    Elaboro   | Darinka Hernandez Mendez |
|     SGBD     |   SQLServer  |

2. Descripcion del sistema de Base de Datos 

El sistema administra:

- Carreras
- Alumnos
- Profesores
- Materias 
- Grupos 
- Inscripciones 

Permite controlar la oferta academica y la inscripcion de estudiantes 

3. Catalogo de restricciones utilizadas 

| Codigo |  Significado  |
| ------ | ------------- |
|   PK   |  Primary Key  |
|   FK   |  Foreing Key  |
|   NN   |   NOT  NULL   |
|   UQ   |    UNIQUE     |
|   AI   |AUTO  INCREMENT|
|   CK   |     CHECK     |
|   DF   |    DEFAULT    |

4. Diccionario de Datos 

## Tabla: Carrera

**Descripcion**
Almacena las carreras ofertadas por la universidad 

|    Campo    |   Tipo   |  Longitud  |  Restricciones  |      Descripcion      |
| ----------- | -------- | ---------- | --------------- | --------------------- |
| id_carrera  |    INT   | ---------- |   Pk, AI, NN    |  Identificador unico  |
|  matricula  |  VARCHAR |     10     |     UN, NN      |Matricula institucional|
|   nombre    |  VARCHAR |     30     |       NN        |    Nombre alumno      |
|  apellido1  |  VARCHAR |     50     |       NN        |    Apedillo Paterno   |
|  apedillo2  |  VARCHAR |     50     |      NULL       |    Apedillo Materno   |
|   correo    |  VARCHAR |     100    |      NULL       |        Correo         |
| fecha_naci  |   DATE   | ---------- |       NN        |    Fecha Nacimiento   |
| id_carrera  |    INT   | ---------- |     FK, NN      | Carrera que pertenece |


--

5. Relaciones en la BD

|    Relación    |    Cardinalidad    |    Descripcion    |
| -------------- | ------------------ | ----------------- |
|  Carrera -> alumno | 1:N | Una carrera tiene muchos alumnos |
| Carrera -> materia | 1:N |Una carrera tiene muchos materias |
| profesor -> grupo | 1:N | Un profesor puede impartir varios grupos |
| materia -> grupo  | 1:N |Una materia puede abrirse en varios grupos |



6. Matriz de claves foraneas (aqui ya no anote, pero pon lo correspondiente con el mismo formato)



7. Integridad referencial 

|      Codigo     |                               Regla                                |
| --------------- | ------------------------------------------------------------------ |
|      IR-01      |  No se puede agregar un alumno con una carrera inexistente         |
|      IR-02      |  No se puede crear un grupo para una materia inexistente           |
|      IR-03      |  No se puede crear un grupo para un profesor inexistente           |
|      IR-04      |  No se puede inscribir un alumno a un grupo inexistente            |
|      IR-05      |  No se puede inscribir un alumno a un grupo inexistente            |
|      IR-04      | No eliminar una carrera con alumnos sin reasignarlos o eliminarlos |


8. Reglas de negocio 

|      Codigo     |                               Regla                                |
| --------------- | ------------------------------------------------------------------ |
|      IR-01      |  No se puede agregar un alumno con una carrera inexistente         |
|      IR-02      |  No se puede crear un grupo para una materia inexistente           |
|      IR-03      |  No se puede crear un grupo para un profesor inexistente           |
|      IR-04      |  No se puede inscribir un alumno a un grupo inexistente            |
|      IR-05      |  No se puede inscribir un alumno a un grupo inexistente            |
|      IR-04      | No eliminar una carrera con alumnos sin reasignarlos o eliminarlos |