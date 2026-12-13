class User < ApplicationRecord
  acts_as_tenant(:temple)

  enum :role, {
    counter_staff: "counter_staff",
    temple_admin: "temple_admin"
  }

  validates_uniqueness_to_tenant :email_address
  validates :email_address, presence: true
  validates :password, presence: true, length: { minimum: 8 }

  has_secure_password
  has_many :sessions, dependent: :destroy

  belongs_to :temple

  normalizes :email_address, with: ->(e) { e.strip.downcase }

  def can_edit_temple_details?
    role == "temple_admin"
  end
end
