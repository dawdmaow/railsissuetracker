class IssuesController < ApplicationController
  before_action :require_login
  before_action :set_project
  before_action :require_project_member
  before_action :set_issue, only: %i[show edit update destroy]
  before_action :load_form_collections, only: %i[new create edit update]

  def index
    @status_filter = params[:status].to_s
    @issues = @project.issues.with_status(@status_filter).order(created_at: :desc).includes(:assignee, :labels)
  end

  def show
  end

  def new
    @issue = @project.issues.new(status: :open, priority: :medium)
  end

  def create
    @issue = @project.issues.new(issue_params)
    @issue.creator = current_user

    if @issue.save
      redirect_to project_issue_path(@project, @issue), notice: "Issue created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @issue.update(issue_params)
      redirect_to project_issue_path(@project, @issue), notice: "Issue updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @issue.destroy!
    redirect_to project_issues_path(@project), notice: "Issue deleted."
  end

  private

  def set_project
    @project = Project.find(params.expect(:project_id))
  end

  def require_project_member
    return if @project.members.exists?(current_user.id)

    redirect_to projects_path, alert: "You are not a member of that project."
  end

  def set_issue
    @issue = @project.issues.find(params.expect(:id))
  end

  def load_form_collections
    @project_members = @project.members.order(:username)
    @project_labels = @project.labels.order(:name)
  end

  def issue_params
    permitted = params.expect(issue: %i[title description status priority assignee_id due_date] + [label_ids: []])
    permitted[:label_ids] ||= []
    permitted
  end
end
