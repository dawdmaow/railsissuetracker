class ProjectsController < ApplicationController
  before_action :require_login
  before_action :set_project, only: %i[show destroy]
  before_action :require_project_member, only: :show
  before_action :require_project_owner, only: :destroy

  def index
    @projects = current_user.projects.order(:name)
  end

  def show
    @issues = @project.issues.order(created_at: :desc).includes(:assignee, :labels)
    @labels = @project.labels.order(:name)
    @memberships = @project.memberships.includes(:user).order(created_at: :asc)
    @membership = @project.memberships.find_by(user_id: current_user.id)
    @can_manage_project = @membership&.owner?
    @new_label = @project.labels.new
    @new_membership = @project.memberships.new
  end

  def new
    @project = Project.new
  end

  def create
    @project = Project.new(project_params)
    @project.owner = current_user

    Project.transaction do
      @project.save!
      @project.memberships.create!(user: current_user, role: :owner)
    end

    redirect_to project_path(@project), notice: "Project created."
  rescue ActiveRecord::RecordInvalid
    render :new, status: :unprocessable_entity
  end

  def destroy
    @project.destroy!
    redirect_to projects_path, notice: "Project deleted."
  end

  private

  def set_project
    @project = Project.find(params.expect(:id))
  end

  def require_project_member
    return if @project.members.exists?(current_user.id)

    redirect_to projects_path, alert: "You are not a member of that project."
  end

  def require_project_owner
    owner_membership = @project.memberships.find_by(user_id: current_user.id)
    return if owner_membership&.owner?

    redirect_to project_path(@project), alert: "Only project owners can do that."
  end

  def project_params
    params.expect(project: [:name, :description])
  end
end
