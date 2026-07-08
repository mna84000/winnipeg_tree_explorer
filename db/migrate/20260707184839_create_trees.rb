class CreateTrees < ActiveRecord::Migration[8.1]
  def change
    create_table :trees do |t|
      t.integer :tree_id
      t.string :common_name
      t.string :botanical_name
      t.integer :diameter
      t.decimal :latitude
      t.decimal :longitude

      t.timestamps
    end
  end
end
