require "test_helper"

class PoojaSettingTest < ActiveSupport::TestCase
  setup do
    @pooja = poojas(:one)
    @temple_pooja = temple_poojas(:one)
  end

  test "should not be valid if temple_pooja points to a different pooja" do
    pooja_setting = pooja_settings(:pooja_setting_one)
    pooja_setting.temple_pooja = temple_poojas(:two)
    assert_not pooja_setting.valid?
  end

  test "default setting accepts false and requires every field" do
    pooja_setting = pooja_settings(:pooja_setting_one)
    pooja_setting.name_required = false
    assert pooja_setting.valid?

    pooja_setting.name_required = nil
    assert_not pooja_setting.valid?
  end

  test "override setting accepts nil and false" do
    pooja_setting = pooja_settings(:temple_pooja_setting_two)
    assert pooja_setting.valid?

    pooja_setting.allow_quantity = false
    assert pooja_setting.valid?
  end
end
