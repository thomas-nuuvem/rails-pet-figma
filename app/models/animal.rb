class Animal < ApplicationRecord
  belongs_to :user

  has_many :animal_photos, dependent: :destroy
  accepts_nested_attributes_for :animal_photos, allow_destroy: true, reject_if: ->(attrs) { attrs["url"].blank? }

  validates :name, :animal_type, :age, :sex, :size, :description, :state, :municipality, presence: true

  validate :must_have_photo

  scope :available, -> { where(archived: false) }

  private

  def must_have_photo
    errors.add(:base, "Adicione pelo menos 1 foto") if animal_photos.reject(&:marked_for_destruction?).empty?
  end
end
