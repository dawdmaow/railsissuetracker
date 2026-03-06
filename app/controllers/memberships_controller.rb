class MembershipsController < ApplicationController
  before_action :require_login
  before_action :set_project
  before_action :require_project_owner

  def create
    user = User.find_by(username: membership_params[:username].to_s.downcase.strip)
    if user.nil?
      redirect_to project_path(@project), alert: "User not found."
      return
    end

    membership = @project.memberships.new(user:, role: :member)
    if membership.save
      redirect_to project_path(@project), notice: "Member added."
    else
      redirect_to project_path(@project), alert: membership.errors.full_messages.to_sentence
    end
  end

  def destroy
    membership = @project.memberships.find(params.expect(:id))

    if membership.owner?
      redirect_to project_path(@project), alert: "Owner membership cannot be removed."
      return
    end

    membership.destroy!
    redirect_to project_path(@project), notice: "Member removed."
  end

  private

  def set_project
    @project = Project.find(params.expect(:project_id))
  end

  def require_project_owner
    owner_membership = @project.memberships.find_by(user_id: current_user.id)
    return if owner_membership&.owner?

    redirect_to project_path(@project), alert: "Only project owners can do that."
  end

  def membership_params
    params.expect(membership: [:username])
  end
end
