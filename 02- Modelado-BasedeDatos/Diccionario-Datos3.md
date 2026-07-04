## Diccionario de Datos: Escuela

### 1. Información General

| Elemento | Valor |
| --- | --- |
| Proyecto | Control de Inscripciones |
| Versión | 1.0 |
| Fecha | Julio 2026 |
| Elaboró | Darinka Hernández Méndez |
| SGBD | SQLServer |

### 2. Descripción del sistema de Base de Datos

El sistema gestiona la relación académica entre alumnos y materias, permitiendo el registro histórico de las inscripciones, la fecha en la que se realizan y la calificación obtenida al finalizar el periodo.

### 3. Catálogo de restricciones utilizadas

| Código | Significado |
| --- | --- |
| PK | Primary Key |
| FK | Foreign Key |
| NN | NOT NULL |
| UQ | UNIQUE |
| AI | AUTO INCREMENT |

### 4. Diccionario de Datos

#### Tabla: Alumno

**Descripción:** Almacena los datos personales y académicos del alumno.

| Campo | Tipo | Longitud | Restricciones | Descripción |
| --- | --- | --- | --- | --- |
| matricula | INT | - | PK, NN | Identificador único institucional |
| nombre | VARCHAR | 100 | NN | Nombre completo |
| semestre | INT | - | NN | Semestre actual que cursa |

#### Tabla: Materia

**Descripción:** Contiene la información de las asignaturas ofertadas.

| Campo | Tipo | Longitud | Restricciones | Descripción |
| --- | --- | --- | --- | --- |
| clave | INT | - | PK, NN | Identificador de la materia |
| nombre | VARCHAR | 60 | NN | Nombre de la asignatura |
| creditos | INT | - | NN | Valor curricular |

#### Tabla: Inscripcion

**Descripción:** Tabla intermedia que relaciona alumnos con materias.

| Campo | Tipo | Longitud | Restricciones | Descripción |
| --- | --- | --- | --- | --- |
| id_inscripcion | INT | - | PK, AI, NN | Identificador único de registro |
| matricula | INT | - | FK, NN | Referencia al alumno |
| clave | INT | - | FK, NN | Referencia a la materia |
| fecha_inscripcion | DATE | - | NN | Fecha de alta |
| calif_final | DECIMAL | 4,2 | - | Resultado académico |

### 5. Relaciones en la BD

| Relación | Cardinalidad | Descripción |
| --- | --- | --- |
| Alumno -> Inscripcion | 1:N | Un alumno puede tener múltiples registros de inscripción |
| Materia -> Inscripcion | 1:N | Una materia puede estar presente en muchos registros |

### 6. Matriz de claves foráneas

| Tabla Hija | Campo FK | Tabla Padre | Campo PK |
| --- | --- | --- | --- |
| Inscripcion | matricula | Alumno | matricula |
| Inscripcion | clave | Materia | clave |

### 7. Integridad referencial

| Código | Regla |
| --- | --- |
| IR-01 | No se puede registrar una inscripción de un alumno no registrado. |
| IR-02 | No se puede inscribir a una materia inexistente. |

### 8. Reglas de negocio

| Código | Regla |
| --- | --- |
| RN-01 | Todo alumno debe tener al menos una inscripción activa en el sistema (Obligatoriedad). |
| RN-02 | Las materias pueden existir en la oferta académica aunque no tengan alumnos inscritos (Opcionalidad). |

---