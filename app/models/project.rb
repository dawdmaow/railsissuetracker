class Project < ApplicationRecord
  belongs_to :owner, class_name: "User", inverse_of: :owned_projects

  has_many :memberships, dependent: :destroy
  has_many :members, through: :memberships, source: :user
  has_many :labels, dependent: :destroy
  has_many :issues, dependent: :destroy

  validates :name, presence: true, uniqueness: { scope: :owner_id, case_sensitive: false }
end
