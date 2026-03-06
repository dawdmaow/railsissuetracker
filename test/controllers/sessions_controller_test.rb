require "test_helper"

class SessionsControllerTest < ActionDispatch::IntegrationTest
  test "logs user in with valid credentials" do
    post sessions_url, params: {
      username: users(:alice).username,
      password: "password123"
    }

    assert_response :redirect
    assert_redirected_to projects_url
    follow_redirect!
    assert_response :success
  end

  test "rejects invalid credentials" do
    post sessions_url, params: {
      username: users(:alice).username,
      password: "not-the-right-password"
    }

    assert_response :unprocessable_entity
    assert_match "Invalid username or password.", @response.body
  end
end
