class Label < ApplicationRecord
  belongs_to :project

  has_many :issue_labels, dependent: :destroy
  has_many :issues, through: :issue_labels

  validates :name, presence: true, uniqueness: { scope: :project_id, case_sensitive: false }
end
