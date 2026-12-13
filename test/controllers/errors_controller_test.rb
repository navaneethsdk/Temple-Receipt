require "test_helper"

class ErrorsControllerTest < ActionDispatch::IntegrationTest
  test "should get not_found" do
    get not_found_url
    assert_response :not_found
  end

  test "should get unauthorized" do
    get unauthorized_url
    assert_response :unauthorized
  end

  test "should get temple_suspended" do
    get temple_suspended_url
    assert_response :unauthorized
  end
end
