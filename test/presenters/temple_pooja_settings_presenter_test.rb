require "test_helper"

class TemplePoojaSettingsPresenterTest < ActiveSupport::TestCase
  test "should return overridden values for temple pooja settings when present" do
    temple_pooja = temple_poojas(:two)
    presenter = TemplePoojaSettingsPresenter.new(temple_pooja)
    default_setting = temple_pooja.pooja.pooja_setting

    assert_equal default_setting.name_required, presenter.name_required
    assert_equal temple_pooja.pooja_setting.nakshathra_required, presenter.nakshathra_required
    assert_equal default_setting.allow_multiple_names, presenter.allow_multiple_names
    assert_equal default_setting.allow_quantity, presenter.allow_quantity
    assert_equal default_setting.allow_future_booking, presenter.allow_future_booking
    assert_equal default_setting.max_names, presenter.max_names
    assert_equal default_setting.active, presenter.active
  end

  test "should return default values for pooja settings when temple pooja settings are not present" do
    temple_pooja = temple_poojas(:one)
    presenter = TemplePoojaSettingsPresenter.new(temple_pooja)
    default_setting = temple_pooja.pooja.pooja_setting

    assert_equal default_setting.name_required, presenter.name_required
    assert_equal default_setting.nakshathra_required, presenter.nakshathra_required
    assert_equal default_setting.allow_multiple_names, presenter.allow_multiple_names
    assert_equal default_setting.allow_quantity, presenter.allow_quantity
    assert_equal default_setting.allow_future_booking, presenter.allow_future_booking
    assert_equal default_setting.max_names, presenter.max_names
    assert_equal default_setting.active, presenter.active
  end
end
