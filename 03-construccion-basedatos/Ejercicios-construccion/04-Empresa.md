## Empresa

```sql
CREATE DATABASE empresa;

USE empresa;

CREATE TABLE cliente (
id_cliente INT PRIMARY KEY IDENTITY(1,1),
numero_cliente VARCHAR(15) UNIQUE NOT NULL,
nombre VARCHAR(30) NOT NULL,
apellido1 VARCHAR(50) NOT NULL,
apellido2 VARCHAR(50),
rfc VARCHAR(13) UNIQUE NOT NULL
);

CREATE TABLE producto (
id_producto INT PRIMARY KEY IDENTITY(1,1),
numero_producto VARCHAR(15) UNIQUE NOT NULL,
nombre VARCHAR(100) NOT NULL,
precio DECIMAL(10,2) CHECK (precio > 0.0) NOT NULL
);

CREATE TABLE pedido (
id_pedido INT PRIMARY KEY IDENTITY(1,1),
numero_pedido VARCHAR(15) UNIQUE NOT NULL,
fecha DATETIME2 NOT NULL,
id_cliente INT NOT NULL,
FOREIGN KEY (id_cliente) REFERENCES cliente(id_cliente)
);

CREATE TABLE detalle_pedido (
id_detalle INT PRIMARY KEY IDENTITY(1,1),
cantidad INT CHECK (cantidad > 0) NOT NULL,
precio DECIMAL(10,2) CHECK (precio > 0.0) NOT NULL,
id_pedido INT NOT NULL,
id_producto INT NOT NULL,
FOREIGN KEY (id_pedido) REFERENCES pedido(id_pedido),
FOREIGN KEY (id_producto) REFERENCES producto(id_producto)
);
```

![Empresa](../../Img/SQL/empresa%20-%20dbo.png)