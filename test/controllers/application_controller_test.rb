require "test_helper"

class ApplicationControllerTest < ActionDispatch::IntegrationTest
  test "should block access to suspended temples" do
    temple = temples(:suspended_one)
    host! "#{temple.subdomain}.example.com"

    user = users(:counter_staff_suspended_one)
    sign_in_as(user)

    get temple_poojas_path
    assert_response :redirect
    assert_redirected_to temple_suspended_path
  end

  test "should block access to expired temples" do
    temple = temples(:expired_one)
    host! "#{temple.subdomain}.example.com"

    user = users(:counter_staff_expired_one)
    sign_in_as(user)

    get temple_poojas_path
    assert_response :redirect
    assert_redirected_to temple_suspended_path
  end

  test "should require authorization" do
    user = users(:counter_staff_two)
    sign_in_as(user)

    get temple_poojas_path
    assert_response :redirect
    assert_redirected_to new_session_path
  end
end
