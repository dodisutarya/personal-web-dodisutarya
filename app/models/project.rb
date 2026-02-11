class Project < ApplicationRecord
  validates :title, presence: true

  scope :featured, -> { where(featured: true) }
  scope :ordered, -> { order(position: :asc) }

  def technologies_list
    technologies.to_s.split(",").map(&:strip)
  end
end
