class CreateQuoteResponses < ActiveRecord::Migration[8.1]
  def change
    create_table :quote_responses do |t|
      t.references :quote, null: false, foreign_key: true
      t.string :supplier_name
      t.string :supplier_email
      t.decimal :price, precision: 10, scale: 2
      t.text :contact_info
      t.text :notes

      t.timestamps
    end
  end
end
