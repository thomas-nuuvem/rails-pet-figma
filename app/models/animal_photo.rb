class AnimalPhoto < ApplicationRecord
  belongs_to :animal

  validates :url, presence: true
end
