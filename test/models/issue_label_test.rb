require "test_helper"

class IssueLabelTest < ActiveSupport::TestCase
  test "rejects label from different project" do
    issue_label = IssueLabel.new(issue: issues(:login_bug), label: labels(:docs))

    assert_not issue_label.valid?
    assert_includes issue_label.errors[:label_id], "must belong to the issue project"
  end
end
