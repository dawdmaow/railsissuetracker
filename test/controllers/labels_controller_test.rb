require "test_helper"

class LabelsControllerTest < ActionDispatch::IntegrationTest
  test "only owner can create label" do
    post sessions_url, params: { username: users(:bob).username, password: "password123" }

    assert_no_difference("Label.count") do
      post project_labels_url(projects(:alpha)), params: { label: { name: "ops", color: "#123456" } }
    end
    assert_redirected_to project_url(projects(:alpha))

    delete logout_url
    post sessions_url, params: { username: users(:alice).username, password: "password123" }
    assert_difference("Label.count") do
      post project_labels_url(projects(:alpha)), params: { label: { name: "ops", color: "#123456" } }
    end
  end
end
