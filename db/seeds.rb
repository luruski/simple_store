require "csv"

Product.destroy_all
Category.destroy_all

CSV.foreach(Rails.root.join("db/products.csv"), headers: true) do |row|
  category = Category.find_or_create_by!(name: row["category"])
  Product.create!(
    title: row["name"],
    description: row["description"],
    price: row["price"],
    stock_quantity: row["stock quantity"],
    category_id: category.id
  )
end