class ProjectsController < ApplicationController
  def index
    @projects = Project.all
  end

  def show
    # project/1
    # params = { 'id' => '1' }
    @project = Project.find(params[:id])
  end

  def new
    @project = Project.new
  end

  def create
    @project = Project.new(project_params)
    # project_params filters the form data and returns only neccessary data
    # from the project bag, in Ruby's hash presentation, it's:
    # {
    # "project" =>
    #   {
    #   "name" => "Plan a vacation"
    #   }
    # }

    if @project.save
        flash[:notice] = "Proejct created successfully!"
        redirect_to project_path(@project)
    else
        render :new, status: :unprocessable_entity
    end
  end

  def edit
    @project = Project.find(params[:id])
  end

  def update
    @project = Project.find(params[:id])

    if @project.update(project_params)
        flash[:notice] = "Proejct updated successfully!"
        redirect_to project_path(@project)
    else
        render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @project = Project.find(params[:id])

    @project.destroy
    flash[:notice] = "Project deleted."
    redirect_to projects_path
  end

  def project_params
    params.require(:project).permit(:name)
  end
end
