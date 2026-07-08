require "csv"

Tree.destroy_all
Category.destroy_all
Neighbourhood.destroy_all

csv_file = Rails.root.join("db", "data", "Tree_Inventory_20260707.csv")

category_cache = {}
neighbourhood_cache = {}
count = 0

CSV.foreach(csv_file, headers: true) do |row|
  next if row.to_h.values.all?(&:blank?)

  category_name = row["Botanical"].presence || "Unknown"
  neighbourhood_name = row["Neighbourhood"].presence || "Unknown"

  category_cache[category_name] ||= Category.create!(name: category_name)
  neighbourhood_cache[neighbourhood_name] ||= Neighbourhood.create!(name: neighbourhood_name)

  Tree.create!(
    tree_id: row["Tree ID"],
    common_name: row["Common"].presence || "Unknown",
    botanical_name: row["Botanical"].presence || "Unknown",
    diameter: row["Diameter"],
    latitude: row["Y"],
    longitude: row["X"],
    category: category_cache[category_name],
    neighbourhood: neighbourhood_cache[neighbourhood_name]
  )

  count += 1
  break if count >= 500
end

puts "Import completed successfully!"
puts "Trees: #{Tree.count}"
puts "Categories: #{Category.count}"
puts "Neighbourhoods: #{Neighbourhood.count}"
