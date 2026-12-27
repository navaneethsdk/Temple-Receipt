module TemplePoojasHelper
  SETTING_LABELS = {
    name_required: "Name required",
    nakshathra_required: "Nakshathra required",
    allow_multiple_names: "Allow multiple names",
    allow_quantity: "Allow quantity",
    allow_future_booking: "Allow future booking",
    active: "Active"
  }.freeze

  def pooja_setting_label(attribute)
    SETTING_LABELS.fetch(attribute)
  end
end
