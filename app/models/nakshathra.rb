class Nakshathra < ApplicationRecord
  validates :name_en, presence: true, uniqueness: true
  validates :name_ml, presence: true, uniqueness: true
end
