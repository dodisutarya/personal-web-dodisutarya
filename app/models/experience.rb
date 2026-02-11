class Experience < ApplicationRecord
  validates :company, :role, :start_date, presence: true

  scope :ordered, -> { order(position: :asc) }
  scope :chronological, -> { order(start_date: :desc) }

  def duration
    end_label = current? ? "Present" : end_date&.strftime("%b %Y")
    "#{start_date.strftime("%b %Y")} — #{end_label}"
  end
end
