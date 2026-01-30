class User < ApplicationRecord
  has_many :animals, dependent: :destroy
  has_many :contact_links, dependent: :destroy

  accepts_nested_attributes_for :contact_links, allow_destroy: true, reject_if: ->(attrs) { attrs["value"].blank? }

  validates :name, presence: true
  validates :email, presence: true
  validates :state, :municipality, presence: true, on: :update

  validate :must_have_contact_link, on: :update

  private

  def must_have_contact_link
    errors.add(:base, "Adicione pelo menos um método de contato") if contact_links.reject(&:marked_for_destruction?).empty?
  end
end
