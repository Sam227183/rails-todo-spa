class TasksController < ApplicationController
  def index
    @tasks = Task.all
  end

  def create
    @task = Task.create task_params
    redirect_to root_path
  end

  def destroy
    @task = Task.find(params[:id])
    @task.destroy
    redirect_to root_path
  end

  def toggle_complete
    @task = Task.find(params[:id])
    @task.update(completed: !@task.completed)
    redirect_to root_path
  end

  def index
    @tasks = Task.all
    @edit_task = Task.find(params[:edit_id]) if params[:edit_id]
  end

  def update
    @task = Task.find(params[:id])
    if @task.update(task_params)
      redirect_to root_path
    else
      render :edit
    end
  end

  private

  def task_params
    params.require(:task).permit(:name, :completed)
  end
end