require 'grpc'
require_relative 'user_services_pb'

stub = UserService::Stub.new('localhost:50051', :this_channel_is_insecure)

# crear usuario
response = stub.create_user(
  UserRequest.new(
    name: "Juan",
    email: "juan@test.com",
    password: "123456",
    role: "user"
  )
)

puts "Usuario creado:"
puts response

# listar usuarios
users = stub.get_users(Empty.new)

puts "Lista de usuarios:"
puts users