require "test_helper"

class MembershipsControllerTest < ActionDispatch::IntegrationTest
  test "owner can add member by username" do
    post sessions_url, params: { username: users(:alice).username, password: "password123" }

    assert_difference("Membership.count") do
      post project_memberships_url(projects(:alpha)), params: { membership: { username: users(:carol).username } }
    end
  end

  test "owner gets project-specific error when member already exists" do
    post sessions_url, params: { username: users(:alice).username, password: "password123" }

    assert_no_difference("Membership.count") do
      post project_memberships_url(projects(:alpha)), params: { membership: { username: users(:bob).username } }
    end

    follow_redirect!
    assert_select ".flash-alert", text: "User is already a member of this project"
  end
end
