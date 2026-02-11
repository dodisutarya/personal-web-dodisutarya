class Admin::EducationsController < Admin::BaseController
  before_action :set_education, only: [ :edit, :update, :destroy ]

  def index
    @educations = Education.chronological
  end

  def new
    @education = Education.new
  end

  def edit; end

  def create
    @education = Education.new(education_params)
    if @education.save
      redirect_to admin_educations_path, notice: "Education created successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @education.update(education_params)
      redirect_to admin_educations_path, notice: "Education updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @education.destroy
    redirect_to admin_educations_path, notice: "Education deleted successfully."
  end

  private

  def set_education
    @education = Education.find(params[:id])
  end

  def education_params
    params.require(:education).permit(:institution, :degree, :field, :start_date, :end_date, :description, :position)
  end
end
