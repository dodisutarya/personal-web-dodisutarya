class Admin::ProfilesController < Admin::BaseController
  def edit
    @profile = Profile.instance
  end

  def update
    @profile = Profile.instance
    if @profile.update(profile_params)
      redirect_to edit_admin_profile_path, notice: "Profile updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def profile_params
    params.require(:profile).permit(:name, :title, :bio, :avatar_url, :email, :phone, :location, :github_url, :linkedin_url)
  end
end
