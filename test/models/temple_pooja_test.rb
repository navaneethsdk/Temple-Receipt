require "test_helper"

class TemplePoojaTest < ActiveSupport::TestCase
  test "should be valid with valid attributes" do
    temple_pooja = TemplePooja.new(temple: Temple.take, pooja: Pooja.take, price: 10)
    assert temple_pooja.valid?
  end

  test "should not be valid without a pooja" do
    temple_pooja = TemplePooja.new(temple: Temple.take, price: 10)
    assert_not temple_pooja.valid?
  end

  test "should not be valid with a negative price" do
    temple_pooja = TemplePooja.new(temple: Temple.take, pooja: Pooja.take, price: -10)
    assert_not temple_pooja.valid?
  end
end
