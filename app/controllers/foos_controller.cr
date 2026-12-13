class FoosController < ApplicationController
  @[Route]
  def index
    render plain: "Foos index"
  end
end