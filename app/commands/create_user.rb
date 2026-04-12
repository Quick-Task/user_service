class CreateUser
  def initialize(params)
    @params = params
  end

  def call
    User.create!(
      name: @params[:name],
      email: @params[:email],
      password: @params[:password],
      role: @params[:role],
      rating: 0
    )
  end
end