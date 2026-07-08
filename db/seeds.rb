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

  category_name = row["Botanical Name"].presence || "Unknown"
  neighbourhood_name = row["Neighbourhood"].presence || "Unknown"

  category = category_cache[category_name] ||= Category.find_or_create_by!(name: category_name)
  neighbourhood = neighbourhood_cache[neighbourhood_name] ||= Neighbourhood.find_or_create_by!(name: neighbourhood_name)

  # Extract longitude and latitude from the Point column
  point = row["Point"].to_s
  coordinates = point.scan(/-?\d+\.\d+/)

  longitude = coordinates[0]
  latitude = coordinates[1]

  Tree.create!(
    tree_id: row["Tree ID"],
    common_name: row["Common Name"].presence || "Unknown",
    botanical_name: row["Botanical Name"].presence || "Unknown",
    diameter: row["Diameter at Breast Height"],
    latitude: latitude,
    longitude: longitude,
    category: category,
    neighbourhood: neighbourhood
  )

  count += 1
  break if count >= 500
end

puts "Import completed successfully!"
puts "Trees: #{Tree.count}"
puts "Categories: #{Category.count}"
puts "Neighbourhoods: #{Neighbourhood.count}"
