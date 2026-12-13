class AdminsController < ApplicationController
  @[Route]
  def index
    render plain: "Admins index"
  end

  @[Route]
  def show
    render plain: "Admins show"
  end

  @[Route]
  def baz
    render plain: "Admins baz"
  end
end
