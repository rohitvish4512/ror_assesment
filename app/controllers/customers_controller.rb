class CustomersController < ApplicationController
  before_action :authenticate_user
  before_action :require_customer
  def index
    @restaurants = Restaurant.all
  end

  def dishes
    @restaurant = Restaurant.find(params[:id])
    @dishes = @restaurant.dishes
  end

  def add
    puts "update is called"
  end
end
