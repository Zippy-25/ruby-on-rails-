class CartsController < ApplicationController
  before_action :authenticate_user
  def show
    @cart = current_user.cart
    @cart_items = @cart&.cart_items&.includes(product: [:product_images, :reviews]) || []
  end

  def destroy
    @cart = current_user.cart
    @cart.destroy if @cart
    redirect_to products_index_path
  end
end
