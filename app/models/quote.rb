class Quote < ApplicationRecord
  has_many :quote_responses, dependent: :destroy

  validates :customer_name, :customer_email, :customer_phone, :material_description, :quantity, :unit, :delivery_location, presence: true
  validates :customer_email, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :quantity, numericality: { only_integer: true, greater_than: 0 }

  def best_quote
    return quote_responses.min_by(&:price) if quote_responses.loaded?

    quote_responses.by_price.first
  end
end
