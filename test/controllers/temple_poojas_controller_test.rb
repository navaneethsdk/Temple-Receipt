require "test_helper"

class TemplePoojasControllerTest < ActionDispatch::IntegrationTest
  setup {
    @temple_admin = users(:temple_admin_one)
    @counter_staff = users(:counter_staff_one)
    @temple_pooja = temple_poojas(:one)
  }

  test "index shows Malayalam and English names" do
    sign_in_as(@temple_admin)
    get temple_poojas_path

    assert_response :success
    assert_select ".name-ml", text: @temple_pooja.pooja.name_ml
    assert_select ".name-en", text: /#{Regexp.escape(@temple_pooja.pooja.name_en)}/
  end

  test "new" do
    sign_in_as(@temple_admin)
    get new_temple_pooja_path

    assert_response :success
    assert_select "label", text: "Malayalam name"
    assert_select "label", text: "English name"
    assert_select ".settings-fields"
  end

  test "new is admin only" do
    sign_in_as(@counter_staff)
    get new_temple_pooja_path

    assert_response :unauthorized
  end

  test "create a new pooja with settings" do
    sign_in_as(@temple_admin)

    assert_difference [ "Pooja.count", "TemplePooja.count" ], 1 do
      post temple_poojas_path, params: {
        pooja: { name_ml: "നെയ്വിളക്ക്", name_en: "Neyvilakku" },
        pooja_setting: {
          name_required: true,
          nakshathra_required: false,
          allow_multiple_names: true,
          allow_quantity: false,
          allow_future_booking: true,
          active: true,
          max_names: 4
        },
        temple_pooja: { price: 25 }
      }
    end

    temple_pooja = TemplePooja.order(:id).last
    assert_redirected_to temple_poojas_path
    assert_equal "Neyvilakku", temple_pooja.pooja.name_en
    assert_equal 25, temple_pooja.price
    assert_equal false, temple_pooja.pooja.pooja_setting.nakshathra_required
    assert_equal 4, temple_pooja.pooja.pooja_setting.max_names
  end

  test "create attaches an existing catalog pooja with temple settings" do
    sign_in_as(@temple_admin)
    pooja = poojas(:two)

    assert_difference "TemplePooja.count", 1 do
      post temple_poojas_path, params: {
        temple_pooja: {
          pooja_id: pooja.id,
          price: 15,
          pooja_setting_attributes: {
            name_required: true,
            nakshathra_required: true,
            allow_multiple_names: true,
            allow_quantity: false,
            allow_future_booking: true,
            active: true,
            max_names: 10
          }
        }
      }
    end

    temple_pooja = TemplePooja.find_by!(pooja: pooja)
    assert_redirected_to temple_poojas_path
    assert_equal 15, temple_pooja.price
    assert_equal false, temple_pooja.settings.allow_quantity
    assert_nil temple_pooja.pooja_setting.nakshathra_required
  end

  test "create is admin only" do
    sign_in_as(@counter_staff)
    post temple_poojas_path, params: { temple_pooja: { price: 10 }, pooja: { name_ml: "എ", name_en: "A" } }

    assert_response :unauthorized
  end

  test "edit" do
    sign_in_as(@temple_admin)
    get edit_temple_pooja_path(@temple_pooja)

    assert_response :success
    assert_select ".name-ml", text: @temple_pooja.pooja.name_ml
    assert_select ".name-en", text: @temple_pooja.pooja.name_en
    assert_select ".settings-fields"
  end

  test "edit is admin only" do
    sign_in_as(@counter_staff)
    get edit_temple_pooja_path(@temple_pooja)

    assert_response :unauthorized
  end

  test "update price and settings" do
    sign_in_as(@temple_admin)
    patch temple_pooja_path(@temple_pooja), params: {
      temple_pooja: {
        price: 100,
        pooja_setting_attributes: {
          name_required: true,
          nakshathra_required: false,
          allow_multiple_names: true,
          allow_quantity: true,
          allow_future_booking: true,
          active: true,
          max_names: 10
        }
      }
    }

    assert_redirected_to temple_poojas_path
    @temple_pooja.reload
    assert_equal 100, @temple_pooja.price
    assert_equal false, @temple_pooja.settings.nakshathra_required
    assert_equal false, @temple_pooja.pooja_setting.nakshathra_required
  end

  test "update with invalid credentials" do
    sign_in_as(@counter_staff)
    patch temple_pooja_path(@temple_pooja), params: { temple_pooja: { price: 100 } }
    assert_response :unauthorized
  end

  test "deactivate" do
    sign_in_as(@temple_admin)
    patch deactivate_temple_pooja_path(@temple_pooja)

    assert_redirected_to temple_poojas_path
    assert_not @temple_pooja.reload.active?
  end

  test "activate" do
    sign_in_as(@temple_admin)
    @temple_pooja.deactivate

    patch activate_temple_pooja_path(@temple_pooja)

    assert_redirected_to temple_poojas_path
    assert @temple_pooja.reload.active?
  end

  test "deactivate is admin only" do
    sign_in_as(@counter_staff)
    patch deactivate_temple_pooja_path(@temple_pooja)

    assert_response :unauthorized
    assert @temple_pooja.reload.active?
  end
end
