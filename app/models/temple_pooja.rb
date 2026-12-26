class TemplePooja < ApplicationRecord
  acts_as_tenant(:temple)

  validates :temple, presence: true
  validates :pooja, presence: true
  validates :pooja_id, uniqueness: { scope: :temple_id }
  validates :price, presence: true, numericality: { greater_than: 0 }
  validates_associated :pooja_setting

  belongs_to :temple
  belongs_to :pooja

  has_one :pooja_setting, dependent: :destroy

  accepts_nested_attributes_for :pooja_setting, allow_destroy: true
end
