class User < ApplicationRecord
  belongs_to :temple

  validates :email_address, presence: true, uniqueness: true
  validates :password, presence: true, length: { minimum: 8 }

  has_secure_password
  has_many :sessions, dependent: :destroy

  normalizes :email_address, with: ->(e) { e.strip.downcase }
end
