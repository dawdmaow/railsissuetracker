class User < ApplicationRecord
  has_secure_password

  has_many :owned_projects, class_name: "Project", foreign_key: :owner_id, inverse_of: :owner, dependent: :restrict_with_exception
  has_many :memberships, dependent: :destroy
  has_many :projects, through: :memberships
  has_many :created_issues, class_name: "Issue", foreign_key: :creator_id, inverse_of: :creator, dependent: :restrict_with_exception
  has_many :assigned_issues, class_name: "Issue", foreign_key: :assignee_id, inverse_of: :assignee, dependent: :nullify

  before_validation :normalize_identity_fields

  validates :username, presence: true, uniqueness: { case_sensitive: false }
  validates :full_name, presence: true
  validates :email, presence: true, uniqueness: { case_sensitive: false }
  validates :email, format: { with: URI::MailTo::EMAIL_REGEXP }

  private

  def normalize_identity_fields
    self.username = username.to_s.strip.downcase
    self.email = email.to_s.strip.downcase
    self.full_name = full_name.to_s.strip
  end
end
