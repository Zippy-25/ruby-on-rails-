require 'rails_helper'

RSpec.describe CartItemsController, type: :controller do
  let(:user) { create(:user) }
  let(:product) { create(:product) }

  before do
    allow(controller).to receive(:authenticate_user)
    allow(controller).to receive(:current_user).and_return(user)
  end

  describe 'POST #create' do
    context 'when cart item already exists' do
      let!(:cart) { create(:cart, user: user) }
      let!(:cart_item) { create(:cart_item, cart: cart, product: product, quantity: 1) }

      it 'increments the cart item quantity' do
        post :create, params: { product_id: product.id }

        expect(cart_item.reload.quantity).to eq(2)
        expect(response).to redirect_to(cart_path)
      end
    end

    context 'when cart item does not exist' do
      it 'creates a new cart item' do
        expect {
          post :create, params: { product_id: product.id }
        }.to change(CartItem, :count).by(1)

        expect(response).to redirect_to(cart_path)
      end
    end
  end

  describe 'PATCH #update' do
    let!(:cart) { create(:cart, user: user) }
    let!(:cart_item) { create(:cart_item, cart: cart, product: product, quantity: 2) }

    it 'increments quantity when type is increment' do
      patch :update, params: { id: cart_item.id, type: 'increment' }

      expect(cart_item.reload.quantity).to eq(3)
      expect(response).to redirect_to(cart_path)
    end

    it 'decrements quantity when type is decrement' do
      patch :update, params: { id: cart_item.id, type: 'decrement' }

      expect(cart_item.reload.quantity).to eq(1)
      expect(response).to redirect_to(cart_path)
    end

    it 'destroys the cart item when quantity is 1 and type is decrement' do
      cart_item.update(quantity: 1)

      expect {
        patch :update, params: { id: cart_item.id, type: 'decrement' }
      }.to change(CartItem, :count).by(-1)

      expect(response).to redirect_to(cart_path)
    end
  end

  describe 'DELETE #destroy' do
    let!(:cart_item) { create(:cart_item, cart: create(:cart, user: user), product: product) }

    it 'destroys the cart item' do
      expect {
        delete :destroy, params: { id: cart_item.id }
      }.to change(CartItem, :count).by(-1)

      expect(response).to redirect_to(cart_path)
    end
  end
end