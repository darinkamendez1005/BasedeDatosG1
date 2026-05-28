# contenedores de sistemas gestores de bases de datos 

![ImagenDocker](./Img/Logo%20Docker.png)

# imagenes 

> comandos para cada imagen 

- comando para descargar imagen de postgres 

´´´
docker pull postgres:14.22-trixie
´´´

-Descargar imagen de tutorial de Docker

´´´
docker pull docker/getting-started
´´´

## Creacion de contenedores 

´´´docker
docker run -d -p 80:80 **Nombre o Codigo de la imagen**
´´´

Donde:

- -d detach (background)
- -p puerto (el primer numero de puerto esta predeterminado, el segundo se puede cambiar) 

## contenedor de Maria DB con volumen 
```
docker volume create v-mariadbG1
docker run -d --name Server-MariadbG1 -p 3343:3306 -e MARIADB_ROOT_PASSWORD=123456 e0236
```

## Contenedor de postgres con volumen 
```
docker volume create v-postgresG1
docker run -d --name Server-PostgresG1 -p 5455:5432 \
-e POSTGRES_PASSWORD=123456 -v v-postgresG1:/var/lib/postgresql/data bbb885

```

## contenedor de sqlserver con volumen
```
docker volume create v-sqlserverG1
docker run -d --name Server-SqlG1 \
-p 1433:1433 \
-e "ACCEPT_EULA=Y" \
-e "MSSQL_SA_PASSWORD=SqlSrv_2026_Strong!" \
mcr.microsoft.com/mssql/server:2022-latest


docker run -e "ACCEPT_EULA=Y" -e "MSSQL_SA_PASSWORD=P@ssw0rd" \
   -u 0 \
   -p 1450:1433 --name SQLServerG1 \
   -d -v v-sqlserverg1:/var/opt/mssql/data \
   d01cc
```

## Contenedor de MariaDB sin volumen 
```
docker run -d --name Server-MariadbG1 -p 3343:3306 -e MARIADB_ROOT_PASSWORD=123456 -v v-mariadbG1:/var/lib/mysql e0236
```

### Contenedor de Tutorial de Docker

docker run -d -p 80:80 d7933

## comandos Docker 

| Comando | Descripción |
| :--- | :--- |
| **docker --versión** | _Muestra la versión del Docker_ |
| **docker pull nombre_imagen** | _Descargar una imagen de Docker hub_ [Docker Hub] (https://hub.docker.com/)|
| **docker images** | _Muestra las imagenes_ |
| **docker run** | _Crear un contenedor_ |
| **docker ps** | _Visualiza los contenedores que estan ejecutandose_ |
| **docker container ls** | _Visualiza los contenedores que estan ejecutandose_ |
| **docker ps -a** | _Visualiza todos los contenedores_ |
| **docker container ls -a** | _Visualiza todos los contenedores_ |
| **docker rm nombre_contenedor ó ID** | _Borra un contenedor no ejecutado_ |
| **docker stop Nombre ó ID** | _Para el contenedor_ |
| **docker start Nombre ó ID** | _Inicia el contenedor_ |
| **docker rm -f Nombre ó ID** | _Elimina un contenedor que esta en ejecucion_ |
| **docker volume ls** | _Muestra los volumenes que existen en el docker_
 |

