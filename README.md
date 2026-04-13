# User Service

## Descripción

Servicio encargado de la gestión de usuarios, incluyendo registro y
consulta.

## Tecnologías utilizadas

-   Ruby on Rails
-   SQL Server
-   gRPC

## Arquitectura

Este servicio forma parte de una arquitectura de microservicios. Se
comunica con otros servicios mediante HTTP (REST) y gRPC según el caso,
y se encuentra desacoplado del resto de componentes.

## Despliegue

### Requisitos

-   Docker instalado
-   Red Docker creada:

``` bash
docker network create micro_net
```

### Construcción de la imagen

``` bash
docker build -t user_service .
```

### Ejecución del contenedor

``` bash
docker run -d --name user_service --network micro_net -p 3000:3000 -p 50051:50051 user_service
```

## Endpoints

-   POST /users
-   GET /users

## Ejemplos de uso

``` bash
curl -X POST http://localhost:4001/users -H "Content-Type: application/json" -d '{"name":"Juan","email":"juan@test.com","password":"123456","role":"user"}'
```

## Flujo dentro del sistema

Recibe solicitudes desde el API Gateway y gestiona la persistencia de
usuarios.
