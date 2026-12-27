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

  before_validation :prepare_pooja_setting

  def settings
    @settings ||= TemplePoojaSettingsPresenter.new(self)
  end

  def active?
    settings.active
  end

  def apply_effective_settings
    setting = pooja_setting || build_pooja_setting(pooja: pooja)
    PoojaSetting::BOOLEAN_SETTINGS.each do |attribute|
      setting[attribute] = settings.public_send(attribute) if setting[attribute].nil?
    end
    setting.max_names = settings.max_names if setting.max_names.nil?
    setting
  end

  def deactivate
    set_active(false)
  end

  def activate
    set_active(true)
  end

  private

  def prepare_pooja_setting
    return if pooja_setting.blank?

    pooja_setting.pooja ||= pooja
    inherit_matching_default_settings
  end

  def inherit_matching_default_settings
    default_setting = pooja&.pooja_setting
    return if default_setting.blank?

    PoojaSetting::BOOLEAN_SETTINGS.each do |attribute|
      pooja_setting[attribute] = nil if pooja_setting[attribute] == default_setting[attribute]
    end
    pooja_setting.max_names = nil if pooja_setting.max_names == default_setting.max_names
  end

  def set_active(value)
    apply_effective_settings
    pooja_setting.active = value
    save
  end
end
