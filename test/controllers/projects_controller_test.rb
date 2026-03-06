require "test_helper"

class ProjectsControllerTest < ActionDispatch::IntegrationTest
  test "redirects guests to login" do
    get projects_url
    assert_redirected_to login_url
  end

  test "lists member projects for logged-in user" do
    post sessions_url, params: { username: users(:bob).username, password: "password123" }

    get projects_url
    assert_response :success
    assert_includes @response.body, projects(:alpha).name
  end

  test "owner can delete project" do
    post sessions_url, params: { username: users(:alice).username, password: "password123" }

    assert_difference("Project.count", -1) do
      delete project_url(projects(:alpha))
    end

    assert_redirected_to projects_url
  end

  test "non-owner cannot delete project" do
    post sessions_url, params: { username: users(:bob).username, password: "password123" }

    assert_no_difference("Project.count") do
      delete project_url(projects(:alpha))
    end

    assert_redirected_to project_url(projects(:alpha))
  end
end
