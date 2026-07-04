## Diccionario de Datos: Hospital

### 1. Información General

| Elemento | Valor |
| --- | --- |
| Proyecto | Gestión Hospitalaria |
| Versión | 1.0 |
| Fecha | Julio 2026 |
| Elaboró | Darinka Hernández Méndez |
| SGBD | SQLServer |

### 2. Descripción del sistema de Base de Datos

El sistema administra la relación biunívoca entre pacientes y sus respectivos expedientes médicos, asegurando la integridad de los datos clínicos básicos y la identificación institucional.

### 3. Catálogo de restricciones utilizadas

| Código | Significado |
| --- | --- |
| PK | Primary Key |
| FK | Foreign Key |
| NN | NOT NULL |
| UQ | UNIQUE |
| AI | AUTO INCREMENT |

### 4. Diccionario de Datos

#### Tabla: Paciente

**Descripción:** Almacena la información de identificación personal del paciente.

| Campo | Tipo | Longitud | Restricciones | Descripción |
| --- | --- | --- | --- | --- |
| id_paciente | INT | - | PK, AI, NN | Identificador único del paciente |
| nombre | VARCHAR | 100 | NN | Nombre completo del paciente |
| fecha_naci | DATE | - | NN | Fecha de nacimiento |

#### Tabla: Expediente_Medico

**Descripción:** Almacena los datos clínicos vinculados a un paciente específico.

| Campo | Tipo | Longitud | Restricciones | Descripción |
| --- | --- | --- | --- | --- |
| num_expediente | INT | - | PK, NN | Número único de expediente |
| fecha_apertura | DATE | - | NN | Fecha de creación del expediente |
| tipo_sangre | VARCHAR | 5 | NN | Clasificación sanguínea |
| id_paciente | INT | - | FK, NN, UQ | Relación con el paciente |

### 5. Relaciones en la BD

| Relación | Cardinalidad | Descripción |
| --- | --- | --- |
| Paciente -> Expediente_Medico | 1:1 | Un paciente posee exactamente un expediente |
| Expediente_Medico -> Paciente | 1:1 | Un expediente pertenece a exactamente un paciente |

### 6. Matriz de claves foráneas

| Tabla Hija | Campo FK | Tabla Padre | Campo PK |
| --- | --- | --- | --- |
| Expediente_Medico | id_paciente | Paciente | id_paciente |

### 7. Integridad referencial

| Código | Regla |
| --- | --- |
| IR-01 | No se puede crear un expediente sin un paciente válido asociado. |
| IR-02 | No se puede eliminar un paciente si tiene un expediente médico activo. |

### 8. Reglas de negocio

| Código | Regla |
| --- | --- |
| RN-01 | Existencia obligatoria: Todo paciente debe contar con su expediente vinculado. |
| RN-02 | Correspondencia estricta: No se permiten expedientes huérfanos sin paciente asignado. |

---