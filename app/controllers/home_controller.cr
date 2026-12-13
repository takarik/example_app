class HomeController < ApplicationController
  before_actions [
    {method: authenticate_user, except: [:index, :about, :foo, :bar]},
    {method: authenticate_admin, only: [:show]},
  ]
  after_action greet_user, only: [:foo]
  after_action greet_admin, only: [:bar]

  @[Route(view: true)]
  def index
    response.content_type = "text/plain"
    response.print "Welcome to Takarik! Controller works!"
  end

  @[Route(view: true)]
  def show
    render plain: "Hello, World!"
  end

  @[Route(view: true)]
  def foo
    render plain: "foo"
  end

  @[Route(view: true)]
  def bar
    head :created
  end

  @[Route(view: true)]
  def about
    response.content_type = "text/plain"
    response.print "About Takarik"
  end

  def authenticate_user
    response.status = :unauthorized
    response.content_type = "text/plain"
    response.print "\nUnauthorized"
    return false
  end

  def authenticate_admin
    response.status = :unauthorized
    response.content_type = "text/plain"
    response.print "\nAdmin required"
    return false
  end

  def greet_user
    response.content_type = "text/plain"
    response.print "\nHello, User!"
  end

  def greet_admin
    response.content_type = "text/plain"
    response.print "\nHello, Admin!"
  end
end
