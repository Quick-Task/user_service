class GetUsers
  def call
    User.all
  end
end