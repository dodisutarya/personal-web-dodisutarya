class Education < ApplicationRecord
  validates :institution, presence: true

  scope :ordered, -> { order(position: :asc) }
  scope :chronological, -> { order(start_date: :desc) }

  def period
    start_label = start_date&.strftime("%Y")
    end_label = end_date&.strftime("%Y") || "Present"
    "#{start_label} — #{end_label}"
  end
end
