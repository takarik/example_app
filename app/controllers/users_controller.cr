class UsersController < ApplicationController

  @users : Array(User)?

  @[Route(view: true)]
  def index
    @users = User.includes(:posts).to_a
    render layout: :application
  end

  @[Route]
  def list
    @users = User.all.to_a
    render json: @users
  end

  @[Route(view: true)]
  def show
    id = params["id"]?.try(&.as_s) || "1"
    user_name = params["username"]?.try(&.as_s) || "Guest"
    email = params["email"]?.try(&.as_s) || "guest@example.com"
    admin = params["admin"]?.try(&.as_bool) || false

    render locals: locals(id: id, user_name: user_name, email: email, admin: admin),
      layout: :application
  end

  @[Route(view: true)]
  def new
    @user = "New user"
    render layout: :application
  end

  @[Route]
  def create
    # Simulate creating a user
    user_data = {
      id:    1,
      name:  params["name"]?.try(&.as_s) || "Anonymous",
      email: params["email"]?.try(&.as_s) || "example@example.com",
    }

    render json: user_data
  end
end
