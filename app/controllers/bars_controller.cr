class BarsController < ApplicationController
  @[Route]
  def index
    render plain: "Bars index"
  end
end