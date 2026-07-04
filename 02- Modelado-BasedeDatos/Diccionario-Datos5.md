## Diccionario de Datos: Sistema de Ventas Empresariales

### 1. Información General

| Elemento | Valor |
| --- | --- |
| Proyecto | Sistema de Ventas |
| Versión | 1.0 |
| Fecha | Julio 2026 |
| Elaboró | Darinka Hernández Méndez |
| SGBD | SQLServer |

### 2. Descripción del sistema de Base de Datos

El sistema gestiona la relación comercial entre clientes y la empresa, registrando los pedidos realizados y el detalle pormenorizado de los productos solicitados en cada uno, garantizando la persistencia del precio de venta histórico.

### 3. Catálogo de restricciones utilizadas

| Código | Significado |
| --- | --- |
| PK | Primary Key |
| FK | Foreign Key |
| NN | NOT NULL |
| UQ | UNIQUE |
| AI | AUTO INCREMENT |

### 4. Diccionario de Datos

#### Tabla: Cliente

**Descripción:** Almacena la información fiscal de las personas morales.

| Campo | Tipo | Longitud | Restricciones | Descripción |
| --- | --- | --- | --- | --- |
| num_cliente | INT | - | PK, NN | Identificador único |
| nombre_moral | VARCHAR | 100 | NN | Razón social del cliente |
| rfc | VARCHAR | 13 | UQ, NN | Registro Federal de Contribuyentes |

#### Tabla: Producto

**Descripción:** Catálogo de productos disponibles para la venta.

| Campo | Tipo | Longitud | Restricciones | Descripción |
| --- | --- | --- | --- | --- |
| num_producto | INT | - | PK, NN | Identificador de producto |
| nombre | VARCHAR | 50 | NN | Nombre comercial |
| precio_actual | DECIMAL | 10,2 | NN | Precio vigente |

#### Tabla: Pedido

**Descripción:** Encabezado de los pedidos realizados por los clientes.

| Campo | Tipo | Longitud | Restricciones | Descripción |
| --- | --- | --- | --- | --- |
| num_pedido | INT | - | PK, NN | Identificador de pedido |
| fecha | DATE | - | NN | Fecha de generación |
| num_cliente | INT | - | FK, NN | Cliente que realiza el pedido |

#### Tabla: Detalle_Pedido

**Descripción:** Registro de los artículos incluidos en cada pedido.

| Campo | Tipo | Longitud | Restricciones | Descripción |
| --- | --- | --- | --- | --- |
| id_detalle | INT | - | PK, AI, NN | Identificador del detalle |
| num_pedido | INT | - | FK, NN | Relación con el pedido |
| num_producto | INT | - | FK, NN | Relación con el producto |
| cantidad | INT | - | NN | Unidades solicitadas |
| precio_venta | DECIMAL | 10,2 | NN | Precio al momento de la venta |

### 5. Relaciones en la BD

| Relación | Cardinalidad | Descripción |
| --- | --- | --- |
| Cliente -> Pedido | 1:N | Un cliente realiza múltiples pedidos |
| Pedido -> Detalle_Pedido | 1:N | Un pedido contiene múltiples ítems |
| Producto -> Detalle_Pedido | 1:N | Un producto puede estar en varios pedidos |

### 6. Matriz de claves foráneas

| Tabla Hija | Campo FK | Tabla Padre | Campo PK |
| --- | --- | --- | --- |
| Pedido | num_cliente | Cliente | num_cliente |
| Detalle_Pedido | num_pedido | Pedido | num_pedido |
| Detalle_Pedido | num_producto | Producto | num_producto |

### 7. Integridad referencial

| Código | Regla |
| --- | --- |
| IR-01 | No se puede realizar un pedido sin un cliente válido. |
| IR-02 | El detalle de pedido no debe existir sin un pedido y producto asociados. |
| IR-03 | No eliminar productos con historial en detalle de pedido (o manejar baja lógica). |

### 8. Reglas de negocio

| Código | Regla |
| --- | --- |
| RN-01 | Un pedido debe contener al menos un producto (Participación obligatoria en Detalle). |
| RN-02 | El detalle de pedido registra el precio de venta histórico para auditoría. |
| RN-03 | Un producto puede permanecer en catálogo sin haber sido vendido (Opcionalidad). |

---
