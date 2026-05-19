class User < ApplicationRecord
  validates :email, presence: true, uniqueness: true
  has_secure_password # This ensures that the password is bcrypted and adds authentication methods
  validates :firstname, presence: true
  validates :lastname, presence: true
  validates :role, presence: true, inclusion: { in: %w[customer admin] }
  has_one :cart
  has_many :orders
  after_initialize do
    self.role ||= "customer"
  end
end
