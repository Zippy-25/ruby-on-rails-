class Product < ApplicationRecord
  has_many :product_images
  has_many :reviews
  has_many :cart_items
  has_many :order_items
end
