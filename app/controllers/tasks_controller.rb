# frozen_string_literal: true

# Controller for managing task CRUD operations
class TasksController < ApplicationController
  before_action :set_task, only: [:show, :edit, :update, :destroy]

  def index
    @tasks = Task.all
  end

  def new
    @task = Task.new
  end

  def create
    @task = Task.new(task_params)
    if @task.save
      redirect_to tasks_path, notice: 'New task successfully created.'
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit; end
  def show; end

  def update
    if @task.update(task_params)
      redirect_to task_path(@task), notice: 'Task successfully updated.'
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @task.destroy
    redirect_to task_path, notice: 'Task successfully deleted.'
  end

  private

  def set_task
    @task = Task.find(params[:id])
  end

  def task_params
    params.require(:task).permit(:title, :details, :completed)
  end
end
