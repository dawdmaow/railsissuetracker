class IssueLabel < ApplicationRecord
  belongs_to :issue
  belongs_to :label

  validates :label_id, uniqueness: { scope: :issue_id }
  validate :label_must_belong_to_issue_project

  private

  def label_must_belong_to_issue_project
    return if issue.blank? || label.blank?
    return if issue.project_id == label.project_id

    errors.add(:label_id, "must belong to the issue project")
  end
end
