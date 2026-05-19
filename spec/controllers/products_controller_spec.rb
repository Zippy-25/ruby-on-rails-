require 'rails_helper'

RSpec.describe ProductsController, type: :controller do
  before do
    allow(controller).to receive(:authenticate_user)
  end

  describe 'GET #index' do
    let!(:products) { create_list(:product, 2) }

    it 'assigns all products' do
      get :index

      expect(assigns(:products)).to include(*products)
      expect(response).to render_template(:index)
    end
  end

  describe 'GET #show' do
    let(:product) { create(:product) }

    it 'assigns the requested product' do
      get :show, params: { id: product.id }

      expect(assigns(:product)).to eq(product)
      expect(response).to render_template(:show)
    end
  end

  describe 'GET #search' do
    let!(:matching) { create(:product, name: 'Special Product') }
    let!(:other) { create(:product, name: 'Different Item') }

    it 'returns products matching the query' do
      get :search, params: { q: 'special' }

      expect(assigns(:products)).to include(matching)
      expect(assigns(:products)).not_to include(other)
      expect(response).to render_template(:index)
    end

    it 'returns all products when query is blank' do
      get :search, params: { q: '' }

      expect(assigns(:products)).to include(matching, other)
      expect(response).to render_template(:index)
    end
  end
end