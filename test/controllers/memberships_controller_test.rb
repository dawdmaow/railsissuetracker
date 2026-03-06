require "test_helper"

class MembershipsControllerTest < ActionDispatch::IntegrationTest
  test "owner can add member by username" do
    post sessions_url, params: { username: users(:alice).username, password: "password123" }

    assert_difference("Membership.count") do
      post project_memberships_url(projects(:alpha)), params: { membership: { username: users(:carol).username } }
    end
  end
end
