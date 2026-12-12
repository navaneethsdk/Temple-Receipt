require "test_helper"

class TempleTest < ActiveSupport::TestCase
  setup { @temple = temples(:one) }

  test "should be valid with valid attributes" do
    assert @temple.valid?
  end

  test "should not be valid without a name" do
    @temple.name = nil
    assert_not @temple.valid?
  end

  test "should not be valid without a subdomain" do
    @temple.subdomain = nil
    assert_not @temple.valid?
  end

  test "should not be valid with a duplicate subdomain" do
    @temple.subdomain = temples(:two).subdomain
    assert_not @temple.valid?
  end

  test "should not be valid with a status" do
    @temple.status = nil
    assert_not @temple.valid?
  end
end
