# Construccion de Base de Datos con SQL - LDD

SQL (Structured Query Languaje)  se divide en cinco grandes categorias:

1. **DDL (Data Definition Languaje)**
2. **DML (Data Manipulation Languaje)**
3. **DQL (Data Query Languaje)**
4. DCL 
5.

## SQL-DDL

**Lenguaje de Definicion de Datos**

se utiliza para crear y modificar la estructura de una base de datos 

con DDL trabajamos sobre los objetos de la Base de Datos:

- Base de Datos 
- Tablas
- Vistas
- Indices
- Restricciones 
- Esquemas
- Store procedures
- trigger
- funtions 

**Comonados principales:**

| Comando | Funcion |
|.........|.........|
| CREATE | Crear Objetos |
|ALTER| Modificar Objetos |
|DROP| Eliminar Objetos |
|TRUNCATE| Vaciar una Tabla |

## SQL-DML

**Lenguaje de Manipulacion de Datos** 

Sirve para **trabajar con la informacion almacenada**. Aquí no cambia la estructura, solo los registros 

**Comandos principales**

| Comando | Funcion |
| ---- | ---------- |
|INSERT|Insertar |
|UPDATE|Actualizar|
|DELETE|Eliminar|

## SQL-DQL

**Lenguaje de consulta de datos**

Su funcion es **consultar informacion**

**Comando principal**

| Comando| Funcion |
| ------ | ------- |
| SELECT | Consultar Informacion |

Generalmete se combina con:

- WHERE 
- ORDER BY
- GROUP BY
- HAVING
- JOIN (LEFT, RIGHT, INNER, CROSS Y FULL)
- DISTINCT
- TOP/ LIMIT
- Funciones de Agregado (SUM, AVG, MAX, MIN, COUNT)
- Funciones de Ventana (window fuction)

## Nomenclatura snake_case

**snake_case** es la convencion mas recomendada de hoy si se busca una nomencltura moderna, portable y alineada con buenas practicas en distintos motores de bases de datos

La razon es que funciona de forma consistente en **SQLServer, MYSql** y especialmente **PostgreSQL**, con snake_case se evitan problemas de Mayusculas y se hacen las consultas mas legibles 

**Estandar de construccion:**

| Objeto | Convencion | Ejemplo |
| ------- | ------- | ------- |
| Base de Datos | snake_case | control_escolar |
| Esquema | snake_case | ventas, rh, seguridad |
| Tabla | Singular en snake_case | cliente, pedido, detalle_pedido |
| Columna | snake_case | cliente_id, fecha_registro, correo, nombre |
| PK | <tabla>_id | cliente_id, categoria_id |
| FK | Igual que la pk referenciada | cliente_id, procucto_id |
| Tabla Puente | <tabla1>_ <tabla2> | alumno_curso, proveedor_producto |

**Nombrar las Restricciones**

- pk_cliente
- fk_pedido -> pk_tablaorigen_tablareferencia
- uq_cliente_correo
- ck_producto_precio
- df_cliente_activo

