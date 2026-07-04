## Diccionario de Datos: Universidad

### 1. Información General

| Elemento | Valor |
| --- | --- |
| Proyecto | Gestión Académica |
| Versión | 1.0 |
| Fecha | Julio 2026 |
| Elaboró | Darinka Hernández Méndez |
| SGBD | SQLServer |

### 2. Descripción del sistema de Base de Datos

El sistema administra la vinculación académica entre el cuerpo docente y los cursos ofrecidos, permitiendo gestionar la especialidad docente y los créditos asignados a cada curso.

### 3. Catálogo de restricciones utilizadas

| Código | Significado |
| --- | --- |
| PK | Primary Key |
| FK | Foreign Key |
| NN | NOT NULL |
| UQ | UNIQUE |
| AI | AUTO INCREMENT |

### 4. Diccionario de Datos

#### Tabla: Profesor

**Descripción:** Almacena los datos personales y académicos de los docentes.

| Campo | Tipo | Longitud | Restricciones | Descripción |
| --- | --- | --- | --- | --- |
| id_profesor | INT | - | PK, AI, NN | Clave única del profesor |
| nombre | VARCHAR | 100 | NN | Nombre completo |
| especialidad | VARCHAR | 50 | NN | Área de especialización |

#### Tabla: Curso

**Descripción:** Contiene la información de los cursos ofertados.

| Campo | Tipo | Longitud | Restricciones | Descripción |
| --- | --- | --- | --- | --- |
| id_curso | INT | - | PK, AI, NN | Identificación del curso |
| nombre_curso | VARCHAR | 60 | NN | Nombre de la asignatura |
| creditos | INT | - | NN | Valor en créditos del curso |
| id_profesor | INT | - | FK, NN | Docente que imparte el curso |

### 5. Relaciones y Modelado (IMPARTE)

| Relación | Cardinalidad | Participación | Descripción |
| --- | --- | --- | --- |
| Profesor -> Curso | 1:N | Opcional (Profesor) | Un profesor puede impartir varios cursos o ninguno |
| Curso -> Profesor | N:1 | Obligatoria (Curso) | Un curso debe ser impartido por un solo profesor |

### 6. Matriz de claves foráneas

| Tabla Hija | Campo FK | Tabla Padre | Campo PK |
| --- | --- | --- | --- |
| Curso | id_profesor | Profesor | id_profesor |

### 7. Integridad referencial

| Código | Regla |
| --- | --- |
| IR-01 | No se puede asignar un curso a un profesor inexistente. |
| IR-02 | No se puede eliminar un profesor si tiene cursos asignados sin reasignar. |

### 8. Reglas de negocio

| Código | Regla |
| --- | --- |
| RN-01 | Los profesores pueden existir en el sistema sin tener cursos activos (Participación Opcional). |
| RN-02 | Todo curso registrado en el sistema debe tener forzosamente un profesor responsable (Participación Obligatoria). |

---
