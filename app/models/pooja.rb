class Pooja < ApplicationRecord
  validates :name_ml, presence: true
  validates :name_en, presence: true

  has_many :temple_poojas, dependent: :destroy
  has_many :temples, through: :temple_poojas
end
