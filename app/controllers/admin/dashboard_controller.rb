class Admin::DashboardController < Admin::BaseController
  def index
    @projects_count = Project.count
    @skills_count = Skill.count
    @experiences_count = Experience.count
    @educations_count = Education.count
    @unread_contacts_count = Contact.unread.count
    @recent_contacts = Contact.newest_first.limit(5)
  end
end
