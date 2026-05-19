# app/controllers/orders_controller.rb
class OrdersController < ApplicationController
  before_action :authenticate_user

  def index
    @orders = current_user.orders.includes(order_items: :product).order(created_at: :desc)
  end

  def show
    @order = current_user.orders.includes(order_items: { product: :product_images }).find_by(id: params[:id])
    if @order.nil?
      redirect_to orders_path, alert: "Order not found"
    end
  end

  def create
    cart = current_user.cart
    cart_items = cart&.cart_items&.includes(:product)

    if cart_items.blank?
      redirect_to cart_path, alert: "Your cart is empty!"
      return
    end

    @order = Order.new(user: current_user, address: params[:address], status: "pending")

    if @order.save
      cart_items.each do |item|
        @order.order_items.create(
          product: item.product,
          quantity: item.quantity,
          price: item.product.price
        )
      end

      cart.cart_items.destroy_all

      redirect_to order_path(id: @order.id), notice: "Order placed successfully!"
    else
      redirect_to cart_path, alert: "Something went wrong!"
    end
  end
end