class Admin::ExperiencesController < Admin::BaseController
  before_action :set_experience, only: [ :edit, :update, :destroy ]

  def index
    @experiences = Experience.chronological
  end

  def new
    @experience = Experience.new
  end

  def edit; end

  def create
    @experience = Experience.new(experience_params)
    if @experience.save
      redirect_to admin_experiences_path, notice: "Experience created successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @experience.update(experience_params)
      redirect_to admin_experiences_path, notice: "Experience updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @experience.destroy
    redirect_to admin_experiences_path, notice: "Experience deleted successfully."
  end

  private

  def set_experience
    @experience = Experience.find(params[:id])
  end

  def experience_params
    params.require(:experience).permit(:company, :role, :description, :start_date, :end_date, :current, :position)
  end
end
