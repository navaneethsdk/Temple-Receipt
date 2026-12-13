class Temple < ApplicationRecord
  enum :status, { trial: "trial", active: "active", unlimited: "unlimited", suspended: "suspended", expired: "expired" }

  validates :name, presence: true
  validates :subdomain, presence: true, uniqueness: true
  validates :status, presence: true

  has_many :users, dependent: :destroy
  has_many :temple_poojas, dependent: :destroy
  has_many :poojas, through: :temple_poojas

  def access_blocked?
    suspended? || expired?
  end
end
