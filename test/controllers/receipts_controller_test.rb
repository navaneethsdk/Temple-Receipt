require "test_helper"

class ReceiptsControllerTest < ActionDispatch::IntegrationTest
  setup { @user = users(:one) }

  test "should get index" do
    sign_in_as(@user)
    get receipts_url
    assert_response :success
  end
end
