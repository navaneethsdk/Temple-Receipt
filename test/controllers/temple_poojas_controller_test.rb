require "test_helper"

class TemplePoojasControllerTest < ActionDispatch::IntegrationTest
  setup { 
    @temple_admin = users(:one)
    @counter_staff = users(:counter)
    @temple_pooja = temple_poojas(:one)
  }

  test "index" do
    sign_in_as(@temple_admin)
    get temple_poojas_path
    assert_response :success
  end

  test "edit" do
    sign_in_as(@temple_admin)
    get edit_temple_pooja_path(@temple_pooja)
    assert_response :success
  end 

  test "update" do
    sign_in_as(@temple_admin)
    patch temple_pooja_path(@temple_pooja), params: { temple_pooja: { price: 100 } }
    assert_redirected_to temple_poojas_path
  end

  test "update with invalid credentials" do
    sign_in_as(@counter_staff)
    patch temple_pooja_path(@temple_pooja), params: { temple_pooja: { price: 100 } }
    assert_redirected_to root_path
    assert_equal "You are not authorized to edit temple details", flash[:alert]
  end
end