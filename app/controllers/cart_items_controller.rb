class CartItemsController < ApplicationController
  def create
    product = Product.find(params[:product_id])

    cart = current_user.cart
    unless cart
      cart = Cart.create(user: current_user)
    end

    cart_item = cart.cart_items.find_by(product_id: product.id)

    if cart_item
      cart_item.quantity += 1
      cart_item.save
    else
      cart.cart_items.create(cart_id: cart.id, product_id: product.id, quantity: 1)
    end
    redirect_to cart_path
  end

  def update
    cart_item = CartItem.find(params[:id])

    if params[:type] == "increment"
      cart_item.quantity +=1
      cart_item.save
    elsif params[:type] == "decrement"
      if cart_item.quantity == 1
        cart_item.destroy
      else
        cart_item.quantity -=1
        cart_item.save
      end
    end
    redirect_to cart_path
  end

  def destroy
    cart_item = CartItem.find(params[:id])
    cart_item.destroy
    redirect_to cart_path
  end
end
