require 'rails_helper'

RSpec.describe User, type: :model do
  subject { build(:user) }

  describe 'validations' do
    it { is_expected.to validate_presence_of(:email) }
    it { is_expected.to validate_uniqueness_of(:email) }
    it { is_expected.to validate_presence_of(:firstname) }
    it { is_expected.to validate_presence_of(:lastname) }
    it { is_expected.to validate_presence_of(:role) }
    it { is_expected.to validate_inclusion_of(:role).in_array(%w[customer admin]) }
  end

  describe 'associations' do
    it { is_expected.to have_one(:cart) }
    it { is_expected.to have_many(:orders) }
  end

  describe 'secure password' do
    it 'responds to password methods' do
      expect(subject).to respond_to(:password=)
      expect(subject).to respond_to(:password_digest)
    end

    it 'authenticates with correct password' do
      user = create(:user, password: 'password123')
      expect(user.authenticate('password123')).to eq(user)
    end

    it 'does not authenticate with wrong password' do
      user = create(:user, password: 'password123')
      expect(user.authenticate('wrongpassword')).to be_falsey
    end
  end

  describe 'default role' do
    it 'defaults to customer' do
      expect(User.new.role).to eq('customer')
    end

    it 'allows admin role' do
      expect(User.new(role: 'admin').role).to eq('admin')
    end
  end
end