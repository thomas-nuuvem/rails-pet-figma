class ContactLink < ApplicationRecord
  belongs_to :user

  PLATFORMS = %w[whatsapp instagram facebook].freeze

  validates :platform, presence: true, inclusion: { in: PLATFORMS }
  validates :value, presence: true
end
