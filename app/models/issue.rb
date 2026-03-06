class Issue < ApplicationRecord
  belongs_to :project
  belongs_to :creator, class_name: "User", inverse_of: :created_issues
  belongs_to :assignee, class_name: "User", inverse_of: :assigned_issues, optional: true

  has_many :issue_labels, dependent: :destroy
  has_many :labels, through: :issue_labels

  enum :status, {
    open: 0,
    in_progress: 1,
    resolved: 2,
    closed: 3
  }

  enum :priority, {
    low: 0,
    medium: 1,
    high: 2,
    urgent: 3
  }

  validates :title, presence: true
  validates :status, presence: true
  validates :priority, presence: true
  validate :assignee_must_be_project_member

  scope :with_status, ->(status_name) { statuses.key?(status_name) ? where(status: statuses[status_name]) : all }

  def label_ids=(ids)
    parsed_ids = Array(ids).map(&:to_i).reject(&:zero?)
    super(parsed_ids)
  end

  private

  def assignee_must_be_project_member
    return if assignee.blank?
    return if project.members.exists?(assignee.id)

    errors.add(:assignee_id, "must belong to the project")
  end
end
