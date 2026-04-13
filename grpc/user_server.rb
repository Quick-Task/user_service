require 'grpc'
require_relative 'user_services_pb'
require_relative 'user_pb'

# cargar entorno Rails
require_relative '../config/environment'

class UserServiceServer < UserService::Service

  def create_user(req, _call)
    user = CreateUser.new({
      name: req.name,
      email: req.email,
      password: req.password,
      role: req.role
    }).call

    UserResponse.new(
      id: user.id,
      name: user.name,
      email: user.email,
      role: user.role
    )
  end

  def get_users(_req, _call)
    users = GetUsers.new.call

    UserList.new(
      users: users.map do |u|
        UserResponse.new(
          id: u.id,
          name: u.name,
          email: u.email,
          role: u.role
        )
      end
    )
  end

end

def main
  server = GRPC::RpcServer.new
  server.add_http2_port('0.0.0.0:50051', :this_port_is_insecure)
  server.handle(UserServiceServer)

  puts "gRPC server running on port 50051..."
  server.run_till_terminated
end

main if __FILE__ == $0