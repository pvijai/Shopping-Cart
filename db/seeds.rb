# db/seeds.rb
# Safe to run more than once: records are found or created, never duplicated.
# Run with:  bin/rails db:seed    (or bin/rails db:reset for a clean start)

# ---------- Users ----------
def seed_user(email:, name:, admin: false)
  user = User.find_or_create_by!(email: email) do |u|
    u.name                  = name
    u.password              = "password"
    u.password_confirmation = "password"
    u.admin                 = admin
  end
  user.update!(admin: true) if admin && !user.admin?
  user
end

admin = seed_user(email: "admin@example.com", name: "Admin", admin: true)
sam   = seed_user(email: "sam@example.com",   name: "Sam Carter")
priya = seed_user(email: "priya@example.com", name: "Priya Shah")

puts "Seeded #{User.count} users (admin login: #{admin.email} / password)"

# ---------- Products (shoes) ----------
shoes = [
  { name: "Stride Runner Pro",    price: 89.99,  image: "runner.jpg",
    description: "Lightweight running shoe with breathable mesh and responsive cushioning for daily miles." },
  { name: "Urban Classic Low",    price: 64.50,  image: "classic.jpg",
    description: "Clean low-top sneaker in white leather. Goes with everything." },
  { name: "Court Master High",    price: 109.00, image: "court.jpg",
    description: "High-top basketball shoe with ankle support and a grippy rubber outsole." },
  { name: "Trail Blazer GTX",     price: 134.95, image: "trail.jpg",
    description: "Waterproof trail runner with deep lugs for muddy and rocky terrain." },
  { name: "Canvas Everyday",      price: 42.00,  image: "canvas.jpg",
    description: "Simple canvas slip-on, light and easy for warm days." },
  { name: "Cloud Walker Comfort", price: 74.99,  image: "walker.jpg",
    description: "All-day walking shoe with a memory-foam insole and wide toe box." },
  { name: "Summit Hiker Boot",    price: 149.00, image: "boot.jpg",
    description: "Durable leather hiking boot with full ankle support and a cushioned midsole." },
  { name: "Slide Recovery",       price: 29.99,  image: "slide.jpg",
    description: "Soft, supportive slides for post-workout recovery or the pool." },
  { name: "Heritage Loafer",      price: 119.00, image: "loafer.jpg",
    description: "Polished leather loafer for office days and dinners out." },
  { name: "Velocity Racer",       price: 159.00, image: "racer.jpg",
    description: "Carbon-plated racing shoe built for speed on race day." }
]

content_types = {
  ".jpg" => "image/jpeg", ".jpeg" => "image/jpeg",
  ".png" => "image/png",  ".webp" => "image/webp", ".gif" => "image/gif"
}

shoes.each do |attrs|
  product = Product.find_or_initialize_by(name: attrs[:name])
  product.description = attrs[:description]
  product.price       = attrs[:price]
  product.save!

  next if product.image.attached?

  path = Rails.root.join("db", "seed_images", attrs[:image])
  unless File.exist?(path)
    puts "  (no image file for #{product.name}: #{attrs[:image]})"
    next
  end

  if File.size(path) > 5.megabytes
    puts "  WARNING: #{attrs[:image]} is over 5 MB, so #{product.name} was seeded without an image. Resize it and re-run."
    next
  end

  File.open(path) do |file|
    product.image.attach(
      io: file,
      filename: attrs[:image],
      content_type: content_types.fetch(File.extname(attrs[:image]).downcase, "image/jpeg")
    )
  end
  puts "  WARNING: could not attach #{attrs[:image]} to #{product.name}" unless product.reload.image.attached?
end

puts "Seeded #{Product.count} products"

# ---------- Reviews ----------
reviews = [
  [sam,   "Stride Runner Pro",    5, "Super light and comfortable. Ran a half marathon in these."],
  [priya, "Stride Runner Pro",    4, "Great cushioning, runs a little narrow."],
  [sam,   "Urban Classic Low",    4, "Looks great with jeans and stays clean easily."],
  [priya, "Cloud Walker Comfort", 5, "Best walking shoes I've owned. Zero foot pain after a day of travel."],
  [sam,   "Trail Blazer GTX",     3, "Grippy and waterproof, but it took a while to break in."],
  [priya, "Heritage Loafer",      4, "Nice finish and comfortable after a short break-in."]
]

reviews.each do |user, product_name, rating, comment|
  product = Product.find_by!(name: product_name)
  Review.find_or_create_by!(user: user, product: product) do |r|
    r.rating  = rating
    r.comment = comment
  end
end

puts "Seeded #{Review.count} reviews"

# ---------- Orders (with payment info: last 4 digits only) ----------
sample_orders = [
  { user: sam,   name: "Sam Carter", address: "123 Main St, San Jose, CA 95112",
    card_last4: "4242",
    items: [["Stride Runner Pro", 1], ["Canvas Everyday", 2]] },
  { user: priya, name: "Priya Shah", address: "456 Oak Ave, Santa Clara, CA 95050",
    card_last4: "1881",
    items: [["Cloud Walker Comfort", 1], ["Slide Recovery", 1]] },
  { user: sam,   name: "Sam Carter", address: "789 Pine Rd, Sunnyvale, CA 94086",
    card_last4: "4242",
    items: [["Trail Blazer GTX", 1]] }
]

sample_orders.each do |data|
  order = Order.find_or_initialize_by(user: data[:user], address: data[:address])
  next unless order.new_record?

  order.name       = data[:name]
  order.email      = data[:user].email
  order.card_last4 = data[:card_last4]
  order.save!

  cart = Cart.create!
  data[:items].each do |product_name, qty|
    Cartprod.create!(
      cart:     cart,
      order:    order,
      product:  Product.find_by!(name: product_name),
      quantity: qty
    )
  end
end

puts "Seeded #{Order.count} orders"
