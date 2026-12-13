require "test_helper"

class ApplicationControllerTest < ActionDispatch::IntegrationTest
  test "should block access to suspended temples" do
    temple = temples(:three)
    host! "#{temple.subdomain}.example.com"

    user = users(:three)
    sign_in_as(user)

    get temple_poojas_path
    assert_response :redirect
    assert_redirected_to temple_suspended_path
  end

  test "should block access to expired temples" do
    temple = temples(:four)
    host! "#{temple.subdomain}.example.com"

    user = users(:four)
    sign_in_as(user)

    get temple_poojas_path
    assert_response :redirect
    assert_redirected_to temple_suspended_path
  end

  test "should require authorization" do
    user = users(:two)
    sign_in_as(user)

    get temple_poojas_path
    assert_response :redirect
    assert_redirected_to new_session_path
  end
end
