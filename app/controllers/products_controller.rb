class ProductsController < ApplicationController
  before_action :authenticate_user
  def index
    @products = Product.includes(:product_images, :reviews).all
  end
  def show
    @product = Product.includes(:product_images, :reviews).find_by(id: params[:id])
  end
  def search
    query = params[:q].to_s.strip
    if query.present?
      @products = Product.includes(:product_images, :reviews).where("LOWER(name) LIKE ?", "%#{query.downcase}%")
    else
      @products = Product.includes(:product_images, :reviews).all
    end
    render :index
  end
end
