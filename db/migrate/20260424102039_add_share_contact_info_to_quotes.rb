class AddShareContactInfoToQuotes < ActiveRecord::Migration[8.1]
  def change
    add_column :quotes, :share_contact_info, :boolean, default: false, null: false
  end
end
