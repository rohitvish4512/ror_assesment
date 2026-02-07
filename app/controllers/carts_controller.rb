class CartsController < ApplicationController
  before_action :require_customer

  def show
    @cart_items = current_user.cart.cart_items
  end

 def add
  cart = current_user.cart
  cart_item = cart.cart_items.find_or_initialize_by(
    dish_id: params[:dish_id]
  )

  if cart_item.new_record?
    cart_item.save
  end
  redirect_to customers_path(params[:restaurant_id])
end
end
