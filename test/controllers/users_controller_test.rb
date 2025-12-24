require "test_helper"

class UsersControllerTest < ActionDispatch::IntegrationTest
  test "should get partner" do
    get users_partner_url
    assert_response :success
  end
end
