require "test_helper"

class NakshathraTest < ActiveSupport::TestCase
  test "should be valid with valid attributes" do
    nakshathra = Nakshathra.new(name_en: "Rohini", name_ml: "രോഹിണി")
    assert nakshathra.valid?
  end

  test "should not be valid with duplicate name_en" do
    nakshathra = Nakshathra.new(name_en: "Aswathi", name_ml: "അശ്വതി+")
    assert_not nakshathra.valid?
  end

  test "should not be valid with duplicate name_ml" do
    nakshathra = Nakshathra.new(name_en: "Aswathi+", name_ml: "അശ്വതി")
    assert_not nakshathra.valid?
  end
end
