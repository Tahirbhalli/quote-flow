class QuoteResponse < ApplicationRecord
  belongs_to :quote

  scope :by_price, -> { order(:price, :delivery_days, :created_at) }
  scope :by_delivery_time, -> { order(:delivery_days, :price, :created_at) }
  scope :sorted, ->(sort_by) { sort_by == "delivery_time" ? by_delivery_time : by_price }

  validates :supplier_name, :supplier_email, :price, :contact_info, :delivery_days, presence: true
  validates :supplier_email, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :price, numericality: { greater_than: 0 }
  validates :delivery_days, numericality: { only_integer: true, greater_than: 0, less_than_or_equal_to: 365 }
end
