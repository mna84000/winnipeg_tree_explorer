class AddCategoryAndNeighbourhoodToTrees < ActiveRecord::Migration[8.1]
  def change
    add_reference :trees, :category, null: false, foreign_key: true
    add_reference :trees, :neighbourhood, null: false, foreign_key: true
  end
end
