require "test_helper"

class IssuesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @project = projects(:alpha)
    @issue = issues(:login_bug)
    login_as(users(:alice))
  end

  test "should get index" do
    get project_issues_url(@project)
    assert_response :success
  end

  test "should get new" do
    get new_project_issue_url(@project)
    assert_response :success
  end

  test "should create issue" do
    assert_difference("Issue.count") do
      post project_issues_url(@project), params: {
        issue: {
          title: "API timeout in production",
          description: "Investigate elevated timeout rate.",
          status: "open",
          priority: "urgent",
          assignee_id: users(:bob).id,
          due_date: "2026-03-30",
          label_ids: [labels(:bug).id]
        }
      }
    end

    assert_redirected_to project_issue_url(@project, Issue.order(:id).last)
  end

  test "should show issue" do
    get project_issue_url(@project, @issue)
    assert_response :success
  end

  test "should get edit" do
    get edit_project_issue_url(@project, @issue)
    assert_response :success
  end

  test "should update issue" do
    patch project_issue_url(@project, @issue), params: {
      issue: {
        title: "Broken login flow",
        status: "in_progress",
        priority: "high",
        label_ids: [labels(:backend).id]
      }
    }

    assert_redirected_to project_issue_url(@project, @issue)
    @issue.reload
    assert_equal "Broken login flow", @issue.title
    assert_equal "in_progress", @issue.status
    assert_equal "high", @issue.priority
    assert_equal [labels(:backend).id], @issue.label_ids
  end

  test "should destroy issue" do
    assert_difference("Issue.count", -1) do
      delete project_issue_url(@project, @issue)
    end

    assert_redirected_to project_issues_url(@project)
  end

  test "requires login" do
    delete logout_url

    get project_issues_url(@project)
    assert_redirected_to login_url
  end

  private

  def login_as(user)
    post sessions_url, params: {
      username: user.username,
      password: "password123"
    }
  end
end
