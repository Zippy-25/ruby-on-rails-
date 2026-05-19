require 'rails_helper'

RSpec.describe OrdersController, type: :controller do
  let(:user) { create(:user) }

  before do
    allow(controller).to receive(:authenticate_user)
    allow(controller).to receive(:current_user).and_return(user)
  end

  describe 'GET #index' do
    let!(:order) { create(:order, user: user) }

    it 'assigns the current user orders' do
      get :index

      expect(assigns(:orders)).to include(order)
      expect(response).to render_template(:index)
    end
  end

  describe 'GET #show' do
    context 'when order belongs to current user' do
      let(:order) { create(:order, user: user) }

      it 'assigns the order and renders show' do
        get :show, params: { id: order.id }

        expect(assigns(:order)).to eq(order)
        expect(response).to render_template(:show)
      end
    end

    context 'when order is not found' do
      it 'redirects to orders_path with alert' do
        get :show, params: { id: 0 }

        expect(response).to redirect_to(orders_path)
        expect(flash[:alert]).to eq('Order not found')
      end
    end
  end

  describe 'POST #create' do
    context 'when cart is empty' do
      it 'redirects to cart_path with alert' do
        post :create, params: { address: '123 Main St' }

        expect(response).to redirect_to(cart_path)
        expect(flash[:alert]).to eq('Your cart is empty!')
      end
    end

    context 'when cart has items' do
      let!(:cart) { create(:cart, user: user) }
      let!(:product) { create(:product, price: 100) }
      let!(:cart_item) { create(:cart_item, cart: cart, product: product, quantity: 2) }

      before do
        allow(controller).to receive(:current_user).and_return(user)
      end

      it 'creates an order, order items, clears the cart, and redirects' do
        post :create, params: { address: '123 Main St' }

        order = Order.last
        expect(order.user).to eq(user)
        expect(order.order_items.count).to eq(1)
        expect(cart.cart_items.reload).to be_empty
        expect(response).to redirect_to(order_path(id: order.id))
        expect(flash[:notice]).to eq('Order placed successfully!')
      end
    end
  end
end
