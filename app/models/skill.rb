class Skill < ApplicationRecord
  validates :name, presence: true
  validates :proficiency, numericality: { in: 0..100 }, allow_nil: true

  scope :ordered, -> { order(position: :asc) }
  scope :by_category, -> { order(:category, :position) }

  def self.grouped_by_category
    by_category.group_by(&:category)
  end
end
