# Ejercicios modelo E-R
---

## Ejercicio 1: 

> En un hospital se registra informacion de sus pacientes, de cada paciente se desea almacenar:

- Algo que lo identifique
- Nombre
- Fecha de nacimiento

> De un expediente medico se almacena:

- Numero de expediente
- Fecha de apertura
- Tipo de sangre 

> Reglas de negocio:

1. Cada paciente debe tener exactamente un expediente medico
2. Cada expediente medico debe tener exactamente un paciente
3. No puede existir ningun paciente sin expediente medico
4. No puede existir nungun expediente medico sin paciente 


> Resultado Modelo E-R

![Hospital](../Img/E-R/Ejercicio1.png)
---

## Ejercicio 2:

> Una universidad administra profesores y cursos, de cada profesor se almacena:

- Clave Profesor
- Nombre
- Especialidad

> De cada curso se almacena:

- Identificacion del curso
- Nombre del curso
- Creditos

> Reglas del negocio:

1. Un profesor puede impartir varios cursos 
2. Un curso solamente puede ser impartido por un profesor 
3. Puede existir un profesor que actualmente no imparte cursos 
4. Todo curso debe de ser asignado a un profesor 

Se debe realizar lo siguiente:

    - Entidades
    - Identificar la relacion **IMPARTE**
    - Determinar la cardinalidad
    - Determinar la participacion

> Resultado Modelo E-R

![Universidad](../Img/E-R/Ejercicio2.png)
---

## Ejercicio 3:

> Una escuela administra alumnos y materias, de cada alkumno se almacena:

- Matricula
- Nombre
- Semestre

> De cada materia se almacena:

- CLave 
- Nombre 
- Creditos

> Reglas del negocio:

1. Un alumno puede inscribirse en varias materias
2. Una materia puede tener muchos alumnos inscritos 
3. Puede existir una materia sin alumnos inscritos
4. Todo alumno debe estar inscrito en almenos una materia 

> De cada inscripcion se debe almacenar:

- Fecha de Incripcion
- Calificacion Final 

> Resultado Modelo E-R

![Escuela](../Img/E-R/Ejercicio3.png)
---

## Ejercicio 4:

> Una empresa se encarga de realizar venta de productos, de cada cliente se almacena:

- Numero de cliente que lo identifique  
- Nombre de cliente el cual es una persona moral
- RFC

> La empresa almacena productos de los cuales registra:

- Numero de producto
- Nombre
- Precio

> La empresa realiza pedidos en los cuales se almacena:

- Numero de pedido
- Fecha


> Al realizar los pedidos deben registrar la cantidad de productos pedidos y su precio 

> Reglas del negocio:

1. Un cliente puede realizar muchos pedidos 
2. Cada pedido pertenece a un solo cliente
3. Un pedido puede contener varios productos
4. Un producto puede aparecer en muchos pedidos
5. Un pedido debe contener al menos un producto
6. Un producto puede no haber sido vendido 
7. El detalle del pedido no existe sin pedido
8. El detalle del pedido no existe sin producto
9. El detalle almacena cantidad y precio de venta

> Resultado Modelo E-R

![Empresa](../Img/E-R/Ejercicio4.png)
---


## Ejercicio 5:

> La empresa está organizada en departamentos. Cada departamento tiene:
- un nombre único
- un número único 
- un empleado en particular que gestiona el departamento. 

> Llevamos un registro de la fecha en la que ese empleado comenzó a dirigir el departamento. 

> Un departamento controla una serie de proyectos, cada uno de los cuales tiene:
- un nombre único
- un número único
- una única ubicación.

> Almacenamos de cada empleado:
- el nombre 
- número de Seguro Social
- dirección
- salario
- sexo (género)
- fecha de nacimiento

> Llevamos un registro de la cantidad actual de horas por semana que un empleado trabaja en cada proyecto. También realizamos el seguimiento del supervisor directo de cada empleado (quien es otro empleado).

> Deseamos llevar un registro de los dependientes de cada empleado para fines de seguros. Mantenemos:
- el nombre de pila
- sexo
- fecha de nacimiento 
- parentesco con el empleado de cada dependiente

> Reglas del negocio:

1. Un departamento puede tener varias ubicaciones.
2. Un empleado está asignado a un departamento, pero puede trabajar en varios proyectos, los cuales no necesariamente están controlados por el mismo departamento. 

![Empresa](../Img/E-R/Ejercicio5.png)
---