## Diccionario de Datos de la base de control escolar 

1. Informacion General 

| Elemento | Valor |
| :--- | :--- |
| Proyecto | Control escolar |
| Version | 1.0 |
| Fecha | Junio 2026 |
| Elaboro | Ing. Darinka Hernandez Mendez |
| SGBD | SQLServer |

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

| Codigo | Significado |
| :--- | :--- |
| PK | Primary Key |
| FK | Foreing Key |
| NN | NOT NULL |
| UQ | UNIQUE |
| AI | AUTO INCREMENT |
| CK | CHECK |
| DF | DEFAULT |

4. Diccionario de Datos 

## Tabla: Carrera

**Descripcion**
Almacena las carreras ofertadas por la universidad 

| Campo | Tipo | Longitud | Restricciones | Descripcion |
| ------- | :--- | :--- | :--- | :--- |
| id_carrera | INT | - | Pk, AI, NN | Identificador unico de la carrera |
| nombre | VARCHAR | 100 | UN, NN | Nombre de la carrera |
