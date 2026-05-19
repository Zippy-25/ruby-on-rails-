require 'rails_helper'

RSpec.describe AuthController, type: :controller do
  describe 'POST #signup' do
    context 'when email already exists' do
      let!(:existing_user) { create(:user, email: 'test@example.com') }

      it 'renders signup with alert' do
        post :signup, params: {
          email: 'test@example.com',
          firstname: 'Jane',
          lastname: 'Doe',
          password: 'password123'
        }

        expect(response).to render_template(:signup)
        expect(flash[:alert]).to eq('Email already exists')
      end
    end

    context 'with valid params' do
      it 'creates a user and redirects' do
        post :signup, params: {
          email: 'new@example.com',
          firstname: 'Jane',
          lastname: 'Doe',
          password: 'password123'
        }

        expect(session[:user_id]).to be_present
        expect(response).to redirect_to(products_index_path)
      end
    end

    context 'with invalid params' do
      it 'renders signup with alert' do
        post :signup, params: {
          email: '',
          firstname: '',
          lastname: '',
          password: ''
        }

        expect(response).to render_template(:signup)
        expect(flash[:alert]).to eq('Try again')
      end
    end
  end

  describe 'POST #login' do
    let!(:user) do
      create(
        :user,
        email: 'login@example.com',
        password: 'password123',
        password_confirmation: 'password123'
      )
    end

    context 'with valid credentials' do
      it 'logs in and redirects' do
        post :login, params: {
          email: 'login@example.com',
          password: 'password123'
        }

        expect(session[:user_id]).to eq(user.id)
        expect(response).to redirect_to(products_index_path)
        expect(flash[:notice]).to eq('Login successful!')
      end
    end

    context 'with invalid credentials' do
      it 'renders login with alert' do
        post :login, params: {
          email: 'login@example.com',
          password: 'wrongpass'
        }

        expect(response).to render_template(:login)
        expect(flash[:alert]).to eq('Invalid Email/Password')
      end
    end
  end

  describe 'GET #logout' do
    let!(:user) { create(:user) }

    it 'clears the session and redirects' do
      session[:user_id] = user.id

      get :logout

      expect(session[:user_id]).to be_nil
      expect(response).to redirect_to(login_path)
      expect(flash[:notice]).to eq('Logged out successfully!')
    end
  end
end