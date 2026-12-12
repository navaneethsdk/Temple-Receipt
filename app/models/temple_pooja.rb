class TemplePooja < ApplicationRecord
  acts_as_tenant(:temple)

  validates :temple, presence: true
  validates :pooja, presence: true
  validates :pooja_id, uniqueness: { scope: :temple_id }
  validates :price, presence: true, numericality: { greater_than: 0 }

  belongs_to :temple
  belongs_to :pooja
end
