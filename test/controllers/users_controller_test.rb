require "test_helper"

class UsersControllerTest < ActionDispatch::IntegrationTest
  test "creates user account" do
    assert_difference("User.count") do
      post users_url, params: {
        user: {
          username: "newuser",
          full_name: "New User",
          email: "newuser@example.com",
          password: "password123",
          password_confirmation: "password123"
        }
      }
    end

    assert_redirected_to projects_url
  end
end
