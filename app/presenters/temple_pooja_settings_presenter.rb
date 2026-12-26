class TemplePoojaSettingsPresenter
  def initialize(temple_pooja)
    @temple_pooja = temple_pooja
  end

  %i[name_required nakshathra_required allow_multiple_names allow_quantity allow_future_booking max_names active].each do |method_name|
    define_method(method_name) do
      override = @temple_pooja.pooja_setting&.public_send(method_name)
      override.nil? ? @temple_pooja.pooja.pooja_setting&.public_send(method_name) : override
    end
  end

  def pooja_setting
    {
      name_required: name_required,
      nakshathra_required: nakshathra_required,
      allow_multiple_names: allow_multiple_names,
      allow_quantity: allow_quantity,
      allow_future_booking: allow_future_booking,
      max_names: max_names,
      active: active
    }
  end
end
