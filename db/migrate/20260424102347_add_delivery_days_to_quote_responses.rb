class AddDeliveryDaysToQuoteResponses < ActiveRecord::Migration[8.1]
  def change
    add_column :quote_responses, :delivery_days, :integer, null: false, default: 7
  end
end
