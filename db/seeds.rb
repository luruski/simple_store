676.times do
  Product.create!(
    title: Faker::Commerce.product_name,
    description: "A great product",
    price: Faker::Commerce.price,
    stock_quantity: Faker::Number.between(from: 0, to: 500)
  )
end