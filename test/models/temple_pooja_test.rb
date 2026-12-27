require "test_helper"

class TemplePoojaTest < ActiveSupport::TestCase
  test "should be valid with valid attributes" do
    temple_pooja = TemplePooja.new(temple: temples(:one), pooja: poojas(:two), price: 10)
    assert temple_pooja.valid?
  end

  test "should not be valid without a pooja" do
    temple_pooja = TemplePooja.new(temple: temples(:one), price: 10)
    assert_not temple_pooja.valid?
  end

  test "should not be valid with a negative price" do
    temple_pooja = TemplePooja.new(temple: temples(:one), pooja: poojas(:two), price: -10)
    assert_not temple_pooja.valid?
  end

  test "matching default settings are stored as inherited overrides" do
    temple_pooja = temple_poojas(:one)
    default_setting = temple_pooja.pooja.pooja_setting

    temple_pooja.update!(
      pooja_setting_attributes: {
        name_required: default_setting.name_required,
        nakshathra_required: false,
        allow_multiple_names: default_setting.allow_multiple_names,
        allow_quantity: default_setting.allow_quantity,
        allow_future_booking: default_setting.allow_future_booking,
        active: default_setting.active,
        max_names: default_setting.max_names
      }
    )

    setting = temple_pooja.pooja_setting.reload
    assert_nil setting.name_required
    assert_equal false, setting.nakshathra_required
    assert_nil setting.max_names
  end

  test "deactivate stores an inactive override" do
    temple_pooja = temple_poojas(:one)

    assert temple_pooja.deactivate
    assert_not temple_pooja.reload.active?
    assert_equal false, temple_pooja.pooja_setting.active
  end
end
