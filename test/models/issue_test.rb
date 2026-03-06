require "test_helper"

class IssueTest < ActiveSupport::TestCase
  test "requires title" do
    issue = Issue.new(project: projects(:alpha), creator: users(:alice), status: :open, priority: :medium)

    assert_not issue.valid?
    assert_includes issue.errors[:title], "can't be blank"
  end

  test "rejects assignee outside of project membership" do
    issue = Issue.new(
      project: projects(:alpha),
      creator: users(:alice),
      assignee: users(:carol),
      title: "Cross-project assignment",
      status: :open,
      priority: :low
    )

    assert_not issue.valid?
    assert_includes issue.errors[:assignee_id], "must belong to the project"
  end
end
