# Construcción de Base de Datos con SQL-LDD

SQL (Structured Query Languaje) se divide en cinco grandes categorias:

1. **DDL (Data Definition Languaje)**
2. **DML (Data Manipulation Languaje)**
3. **DQL (Data Query Languaje)**
4. DCL (Data Control Languaje)
5. TCL (Transaction Control Languaje)

## SQL-DDL

**Lenguaje de Definición de Datos**

Se utiliza para **crear y modificar la estructura** de una base de datos

Con DDL trabajamos sobre los objetos de la base de datos:

- Base de datos
- Tablas
- Vistas
- Indices
- Restricciones
- Esquemas
- Store procedures
- trigger 
- functions

**Comandos principales**

| Comando | Función |
| :--- | :--- |
| CREATE | Crear Objetos |
| ALTER | Modificar objetos |
| DROP | Eliminar objetos |
| TRUNCATE | Vaciar una tabla |

## SQL-DML

**Lenguaje de Manipulación de Datos**

Sirve para **trabajar con la información almacenada**

Aquí no cambia la estructura, sino los regitros

**Comandos Principales**

| Comando | Función |
| :--- | :--- |
| INSERT | Inserta Registros |
| UPDATE | Actualizar Registros |
| DELETE | Eliminar Registros |

## SQL-DQL

**Lenguaje de consulta de datos**

Su función es **consultar información**

**Comando Principal**

| Comando | Función |
| :--- | :--- |
| SELECT | Consultar Información |

General se combina con:

- WHERE
- ORDER BY
- GROUP BY
- HAVING
- JOIN (LEFT, RIGHT, INNER, CROSS Y FULL)
- DISTINCT 
- TOP / LIMIT 
- Funciones de Agregado (SUM, AVG, MAX, MIN, COUNT)
- Funciones de Ventana (window function)

## Nomenclatura snake_case

**snake_case** es la convención más recomendada de ahora si se busca una nomenclatura moderna, portable y alineada con buenas practicas en distintos motores de base de datos.

La razón es que funciona de forma consistente en **SQLServer, Mysql** y especialmente en **postgreSQL**. Con snake_case se evitan problemas de mayúsculas y se hacen las consultas sean más legibles.

**Estandar de construcción:**

| Objeto  | Convención | Ejemplo |
| :--- | :--- | :--- |
| Base de Datos | snake_case | control_escolar |
| Esquema | snake_case | ventas, rh, seguridad |
| Tabla | Singular en snake_case | cliente, pedido, detalle_pedido |
| Columna | snake_case | cliente_id, fecha_registro, nombre, correo_electronico |
| PK | <tabla>_id | cliente_id, categoria_id |
| FK | Igual que la PK referenciada | cliente_id, producto_id |
| Tabla Puente | <tabla1>_<tabla2> | alumno_curso, proveedor_producto |


**Nombrar las restricciones**

- pk_cliente
- fk_pedido_cliente -> pk_tablaorigen_tablareferenciada
- uq_cliente_correo_electronico
- ck_producto_precio
- df_cliente_activo

## Alter Table 

Permite modificar una tabla existente

- Agregar columnas
- eliminar columnas
- modificar columnas
- agregar restricciones
- eliminar restricciones



