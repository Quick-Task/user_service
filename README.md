# User Service - QuickTask

## Descripción
Microservicio encargado de la gestión de usuarios dentro del sistema QuickTask.  
Permite crear usuarios y consultarlos mediante una arquitectura basada en CQRS y comunicación interna usando gRPC.

---

## Tecnologías utilizadas
- Ruby on Rails 8
- PostgreSQL
- gRPC
- Bundler
- bcrypt

---

## Arquitectura
Este servicio sigue:
- Microservicios: servicio independiente
- CQRS:
  - Commands: creación de usuarios
  - Queries: consulta de usuarios
- gRPC: comunicación eficiente entre servicios

---

## Estructura del proyecto
user_service/
├── app/
├── config/
├── db/
├── grpc/
│   ├── protos/
│   │   └── user.proto
│   ├── user_pb.rb
│   ├── user_services_pb.rb
│   ├── user_server.rb
│   └── test_client.rb
├── Gemfile
└── README.md

---

## Requisitos
- Ruby 3.x
- Rails 8
- PostgreSQL instalado y corriendo
- Bundler

---

## Configuración inicial

### 1. Instalar dependencias
bundle install

### 2. Configurar base de datos
Entrar a PostgreSQL:
psql -U postgres

Ejecutar:
CREATE ROLE juan-martin WITH LOGIN PASSWORD '1234';
ALTER ROLE juan-martin CREATEDB;
CREATE DATABASE user_service_development OWNER juan-martin;

Configurar config/database.yml con esas credenciales.

### 3. Migraciones
rails db:create
rails db:migrate

---

## gRPC

### Generar archivos desde proto
bundle exec grpc_tools_ruby_protoc \
--ruby_out=grpc \
--grpc_out=grpc \
-I grpc/protos \
grpc/protos/user.proto

---

## Ejecución del servicio

### 1. Levantar servidor Rails
rails server

### 2. Levantar servidor gRPC
bundle exec ruby grpc/user_server.rb

---

## Pruebas

Ejecutar cliente de prueba:
bundle exec ruby grpc/test_client.rb

Salida esperada:
Usuario creado:
<UserResponse ...>

Lista de usuarios:
<UserList ...>

---

## Endpoints gRPC

### CreateUser
Crea un nuevo usuario.

### ListUsers
Lista todos los usuarios.

---

## Problemas comunes

### Error: role does not exist
Crear el usuario en PostgreSQL correctamente.

### Error: permisos con Bundler
bundle config set --local path 'vendor/bundle'

### Error: grpc no encontrado
bundle exec ruby grpc/user_server.rb

---

## Estado actual
- User Service funcional
- gRPC operativo
- CQRS implementado (básico)
- Conexión a PostgreSQL estable

---

## Autor
Proyecto académico - Arquitectura de Software
- Juan Martin Sanchez
- Santiago Garzon
- Johan Berrio
