class CreateQuotes < ActiveRecord::Migration[8.1]
  def change
    create_table :quotes do |t|
      t.string :customer_name
      t.string :customer_email
      t.string :customer_phone
      t.text :material_description
      t.integer :quantity
      t.string :unit
      t.text :delivery_location

      t.timestamps
    end
  end
end
