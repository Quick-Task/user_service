# User Service

## Descripción

Microservicio encargado de la gestión de usuarios. Permite crear y
consultar usuarios mediante REST y gRPC.

## Tecnologías

-   Ruby on Rails
-   gRPC
-   SQL Server
-   Docker

## Endpoints

### Crear usuario

POST /users

Ejemplo: curl -X POST http://localhost:3000/users\
-H "Content-Type: application/json"\
-d
'{"name":"Juan","email":"juan@test.com","password":"123456","role":"user"}'

### Listar usuarios

GET /users

Ejemplo: curl http://localhost:3000/users

## Despliegue

docker-compose up --build
