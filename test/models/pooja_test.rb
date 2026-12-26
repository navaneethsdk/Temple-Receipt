require "test_helper"

class PoojaTest < ActiveSupport::TestCase
  test "should be valid with valid attributes" do
    pooja = Pooja.new(
      name_ml: "ഗണപത്യോമം",
      name_en: "Ganapathy Homam",
      pooja_setting: PoojaSetting.new(
        name_required: true,
        nakshathra_required: true,
        allow_multiple_names: true,
        allow_quantity: true,
        allow_future_booking: true,
        active: true,
        max_names: 10
      )
    )
    assert pooja.valid?
  end

  test "should not be valid without a name_ml" do
    pooja = Pooja.new(name_en: "Ganapathy Homam")
    assert_not pooja.valid?
  end

  test "should not be valid without a name_en" do
    pooja = Pooja.new(name_ml: "ഗണപത്യോമം")
    assert_not pooja.valid?
  end
end
