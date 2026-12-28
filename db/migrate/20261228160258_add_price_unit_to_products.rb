class AddPriceUnitToProducts < ActiveRecord::Migration[8.1]
  def change
    add_column :products, :price_unit, :string, null: false, default: "unit"
  end
end
