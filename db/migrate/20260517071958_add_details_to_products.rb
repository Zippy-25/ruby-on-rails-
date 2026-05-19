class AddDetailsToProducts < ActiveRecord::Migration[8.1]
  def change
    add_column :products, :category, :string
    add_column :products, :discount_percentage, :decimal
    add_column :products, :rating, :decimal
    add_column :products, :warranty_information, :string
    add_column :products, :shipping_information, :string
  end
end
