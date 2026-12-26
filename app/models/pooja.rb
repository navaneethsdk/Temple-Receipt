class Pooja < ApplicationRecord
  validates :name_ml, presence: true
  validates :name_en, presence: true
  validates_associated :pooja_setting

  has_many :temple_poojas, dependent: :destroy
  has_many :temples, through: :temple_poojas
  has_one :pooja_setting, -> { where(temple_pooja_id: nil) }, dependent: :destroy

  accepts_nested_attributes_for :pooja_setting, allow_destroy: true
end
