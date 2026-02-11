class Profile < ApplicationRecord
  validates :name, presence: true

  def self.instance
    first_or_create!(name: "Your Name")
  end
end
