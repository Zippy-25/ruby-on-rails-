require 'net/http'
require 'json'

url = URI("https://dummyjson.com/products")
response = Net::HTTP.get(url)
data = JSON.parse(response)

data["products"].each do |p|
  product = Product.create!(
    name: p["title"],
    description: p["description"],
    price: p["price"],
    stock: p["stock"],
    category: p["category"],
    discount_percentage: p["discountPercentage"],
    rating: p["rating"],
    warranty_information: p["warrantyInformation"],
    shipping_information: p["shippingInformation"]
  )

  p["images"].each do |image_url|
    product.product_images.create!(image_url: image_url)
  end

  p["reviews"].each do |r|
    product.reviews.create!(
      rating: r["rating"],
      comment: r["comment"],
      reviewer_name: r["reviewerName"],
      reviewer_email: r["reviewerEmail"]
    )
  end
end

puts "Seeded #{Product.count} products!"