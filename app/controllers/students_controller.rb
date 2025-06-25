class StudentsController < ApplicationController
  before_action :set_student, only: [:edit, :update, :show, :destroy]

  def index
    @students = Student.all
  end

  def edit
  end

  def new
    @student = Student.new
  end

  def create
    @student = Student.new(student_params)

    if @student.save
      redirect_to @student
    else
      render :new
    end
  end

  def show
  end

  def update
    if @student.update(student_params)
      redirect_to student_path

    else
      render :edit
    end
  end

  def destroy
    @student.destroy
    redirect_to students_path
  end

  private

  def student_params
    params.require(:student).permit(:first_name, :last_name, :age, :email, :address)
  end

  def set_student
    @student = Student.find(params[:id])
  end
end
