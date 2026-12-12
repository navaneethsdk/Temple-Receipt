require "test_helper"

class PoojasControllerTest < ActionDispatch::IntegrationTest
  setup { 
    @user = User.take
    @temple_pooja = TemplePooja.take 
  }
  
  test "should get index" do
    sign_in_as(@user)
    get temple_poojas_url
    assert_response :success
  end

  test "should get edit" do
    sign_in_as(@user)
    get edit_temple_pooja_url(@temple_pooja)
    assert_response :success
  end

  test "should update temple_pooja" do
    sign_in_as(@user)
    patch temple_pooja_url(@temple_pooja), params: { temple_pooja: { price: 20 } }
    assert_redirected_to temple_poojas_url
  end
end
