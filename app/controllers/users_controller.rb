class UsersController < ApplicationController

  # GET /users
  def index
    users = GetUsers.new.call
    render json: users
  end

  # POST /users
  def create
    user = CreateUser.new(user_params).call
    render json: user, status: :created
  end

  private

  def user_params
    params.permit(:name, :email, :password, :role)
  end
end