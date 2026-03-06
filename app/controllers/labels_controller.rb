class LabelsController < ApplicationController
  before_action :require_login
  before_action :set_project
  before_action :require_project_owner

  def create
    label = @project.labels.new(label_params)

    if label.save
      redirect_to project_path(@project), notice: "Label created."
    else
      redirect_to project_path(@project), alert: label.errors.full_messages.to_sentence
    end
  end

  def destroy
    label = @project.labels.find(params.expect(:id))
    label.destroy!
    redirect_to project_path(@project), notice: "Label removed."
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

  def label_params
    params.expect(label: %i[name color])
  end
end
