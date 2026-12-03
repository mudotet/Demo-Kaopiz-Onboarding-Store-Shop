class AddAttributeToProducts < ActiveRecord::Migration[8.1]
  def change
    add_column :products, :name_product, :string
    add_column :products, :description_product, :text
    add_column :products, :price, :integer
  end
end
