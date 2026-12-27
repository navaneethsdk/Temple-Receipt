class PoojaSetting < ApplicationRecord
  BOOLEAN_SETTINGS = %i[
    name_required nakshathra_required allow_multiple_names
    allow_quantity allow_future_booking active
  ].freeze

  DEFAULTS = {
    name_required: true,
    nakshathra_required: true,
    allow_multiple_names: true,
    allow_quantity: true,
    allow_future_booking: true,
    active: true,
    max_names: 10
  }.freeze

  belongs_to :pooja
  belongs_to :temple_pooja, optional: true

  validate :temple_pooja_points_to_correct_pooja
  validates(*BOOLEAN_SETTINGS, inclusion: { in: [ true, false ] }, if: :default?)
  validates(*BOOLEAN_SETTINGS, inclusion: { in: [ true, false, nil ] }, if: :override?)
  validates :max_names, presence: true, if: :default?
  validates :max_names, numericality: { only_integer: true, allow_nil: true }, if: :override?

  def default?
    !override?
  end

  def override?
    temple_pooja_id.present? || temple_pooja.present?
  end

  private

  def temple_pooja_points_to_correct_pooja
    if temple_pooja.present? && temple_pooja.pooja_id != pooja_id
      errors.add(:temple_pooja, "must point to the correct pooja")
    end
  end
end
