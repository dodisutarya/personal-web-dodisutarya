class PagesController < ApplicationController
  def home
    @profile = Profile.first
    @featured_projects = Project.featured.ordered.limit(6)
    @skills = Skill.grouped_by_category
    @experiences = Experience.chronological.limit(3)
  end
end
