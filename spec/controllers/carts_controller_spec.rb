require 'rails_helper'

RSpec.describe CartsController, type: :controller do
  let(:user) { create(:user) }
  let(:cart) { create(:cart, user: user) }

  before do
    allow(controller).to receive(:authenticate_user)
    allow(controller).to receive(:current_user).and_return(user)
  end

  describe 'GET #show' do
    it 'assigns the requested cart and renders show' do
      get :show, params: { id: cart.id }

      expect(assigns(:cart)).to eq(cart)
      expect(response).to render_template(:show)
    end
  end
end
