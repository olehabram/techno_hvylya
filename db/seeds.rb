puts "Створення користувачів..."
admin = User.find_or_create_by!(email: "admin@techno-hvylya.test") do |user|
  user.password = "password"
  user.password_confirmation = "password"
  user.first_name = "Admin"
  user.last_name = "User"
  user.role = :admin
end

client1 = User.find_or_create_by!(email: "client1@techno-hvylya.test") do |user|
  user.password = "password"
  user.password_confirmation = "password"
  user.first_name = "Олена"
  user.last_name = "Клієнт"
end

client2 = User.find_or_create_by!(email: "client2@techno-hvylya.test") do |user|
  user.password = "password"
  user.password_confirmation = "password"
  user.first_name = "Іван"
  user.last_name = "Клієнт"
end

puts "Створення категорій..."
categories_data = [
  { name: "Холодильники", slug: "holodylnyky" },
  { name: "Пральні машини", slug: "pralni-mashyny" },
  { name: "Плити", slug: "plyty" },
  { name: "Посудомийні машини", slug: "posudomijni-mashyny" }
]

categories = {}
categories_data.each do |attrs|
  categories[attrs[:slug]] = Category.find_or_create_by!(slug: attrs[:slug]) do |category|
    category.name = attrs[:name]
  end
end

puts "Створення товарів..."
products_data = [
  {
    name: "Холодильник Samsung RB34",
    sku: "FR-001",
    category: categories["holodylnyky"],
    price: 18999.99,
    description: "Двокамерний холодильник з системою No Frost.",
    properties: { brand: "Samsung", energy_class: "A++", capacity: "344 л", color: "Срібний" },
    image_url: "https://content1.rozetka.com.ua/goods/images/big_tile/445009411.jpg"
  },
  {
    name: "Холодильник LG DoorCooling+",
    sku: "FR-002",
    category: categories["holodylnyky"],
    price: 21999.00,
    description: "Інверторний компресор, зона свіжості.",
    properties: { brand: "LG", energy_class: "A++", capacity: "360 л", color: "Білий" },
    image_url: "https://content2.rozetka.com.ua/goods/images/big/549747178.jpg"
  },
  {
    name: "Холодильник Bosch Serie 4",
    sku: "FR-003",
    category: categories["holodylnyky"],
    price: 19999.50,
    description: "Технологія MultiAirflow та VitaFresh.",
    properties: { brand: "Bosch", energy_class: "A+", capacity: "330 л", color: "Стальний" },
    image_url: "https://content.rozetka.com.ua/goods/images/big_tile/481332857.jpg"
  },
  {
    name: "Пральна машина Bosch WAN28",
    sku: "WM-001",
    category: categories["pralni-mashyny"],
    price: 14999.90,
    description: "EcoSilence Drive, 8 кг, 1400 об/хв.",
    properties: { brand: "Bosch", energy_class: "A++", load_type: "Фронтальне", capacity: "8 кг" },
    image_url: "https://content.rozetka.com.ua/goods/images/big_tile/607064237.jpg"
  },
  {
    name: "Пральна машина LG AI DD",
    sku: "WM-002",
    category: categories["pralni-mashyny"],
    price: 16999.00,
    description: "AI DD, парова обробка, 9 кг.",
    properties: { brand: "LG", energy_class: "A+++", load_type: "Фронтальне", capacity: "9 кг" },
    image_url: "https://content.rozetka.com.ua/goods/images/big/587108046.jpg"
  },
  {
    name: "Пральна машина Electrolux PerfectCare",
    sku: "WM-003",
    category: categories["pralni-mashyny"],
    price: 13999.00,
    description: "SteamCare, інверторний двигун, 7 кг.",
    properties: { brand: "Electrolux", energy_class: "A++", load_type: "Фронтальне", capacity: "7 кг" },
    image_url: "https://content.rozetka.com.ua/goods/images/big_tile/530630622.jpg"
  },
  {
    name: "Плита Gorenje електрична",
    sku: "CO-001",
    category: categories["plyty"],
    price: 10999.00,
    description: "Склокерамічна поверхня, конвекція.",
    properties: { brand: "Gorenje", burners: "4", oven_volume: "70 л", type: "Електро" },
    image_url: "https://content1.rozetka.com.ua/goods/images/big_tile/298941826.png"
  },
  {
    name: "Плита Beko газова",
    sku: "CO-002",
    category: categories["plyty"],
    price: 9499.00,
    description: "Газова поверхня, електродуховка.",
    properties: { brand: "Beko", burners: "4", oven_volume: "72 л", type: "Газова" },
    image_url: "https://content.rozetka.com.ua/goods/images/big_tile/524478180.png"
  },
  {
    name: "Плита Bosch Serie 6",
    sku: "CO-003",
    category: categories["plyty"],
    price: 15499.00,
    description: "Індукційна поверхня, швидкий нагрів.",
    properties: { brand: "Bosch", burners: "4", oven_volume: "65 л", type: "Електро" },
    image_url: "https://content1.rozetka.com.ua/goods/images/big_tile/511662930.jpg"
  },
  {
    name: "Посудомийна машина ELEYUS DWF 45024",
    sku: "DW-001",
    category: categories["posudomijni-mashyny"],
    price: 12400.00,
    description: "Компактна посудомийна машина на 10 комплектів із захистом від протікань.",
    properties: { brand: "ELEYUS", width: "45 см", programs: "6", color: "Нержавійка" },
    image_url: "https://files.foxtrot.com.ua/PhotoNew/img_0_126_523_0_1_YMZXdc_Small.webp"
  },
  {
    name: "Посудомийна машина WHIRLPOOL WSFO3O23PF",
    sku: "DW-002",
    category: categories["posudomijni-mashyny"],
    price: 13500.00,
    description: "Вузька посудомийка з інверторним мотором і функцією половинного завантаження.",
    properties: { brand: "Whirlpool", width: "45 см", programs: "8", color: "Білий" },
    image_url: "https://files.foxtrot.com.ua/PhotoNew/img_0_126_463_0_1_oEnfHK_Small.webp"
  },
  {
    name: "Посудомийна машина ELECTROLUX SEA94720SX",
    sku: "DW-003",
    category: categories["posudomijni-mashyny"],
    price: 10000.00,
    description: "Вбудована модель із регульованими кошиками та тихою роботою.",
    properties: { brand: "Electrolux", width: "60 см", programs: "5", color: "Нержавійка" },
    image_url: "https://files.foxtrot.com.ua/PhotoNew/img_0_126_549_0_1_cW6TSL_Small.webp"
  }
]

products = products_data.map do |attrs|
  product = Product.find_or_initialize_by(sku: attrs[:sku])
  product.assign_attributes(
    name: attrs[:name],
    category: attrs[:category],
    price: attrs[:price],
    description: attrs[:description],
    properties: attrs[:properties],
    image_url: attrs[:image_url]
  )
  product.save!
  product
end

puts "Створення замовлень..."
order1 = Order.where(user: client1, status: :completed).first_or_initialize
order1.payment_status = "paid"
order1.delivery_data = {
  full_name: "Олена Клієнт",
  city: "Київ",
  delivery_type: "nova_poshta_branch",
  warehouse: "Відділення №1",
  payment_method: "cod"
}
order1.status = :completed
order1.save!
if order1.order_items.empty?
  [products[0], products[3]].each do |product|
    order1.order_items.create!(product: product, quantity: 1, price: product.price)
  end
  order1.recalculate_total!
end

order2 = Order.where(user: client2, status: :new).first_or_initialize
order2.payment_status = "pending"
order2.delivery_data = {
  full_name: "Іван Клієнт",
  city: "Львів",
  delivery_type: "courier",
  address: "вул. Зеленая, 12",
  payment_method: "liqpay"
}
order2.status = :new
order2.save!
if order2.order_items.empty?
  order2.order_items.create!(product: products[1], quantity: 1, price: products[1].price)
  order2.order_items.create!(product: products[7], quantity: 2, price: products[7].price)
  order2.recalculate_total!
end

puts "Створення відгуків..."
Review.find_or_create_by!(user: client1, product: products[0], rating: 5) do |review|
  review.body = "Супер холодильник, працює тихо та економно."
end

Review.find_or_create_by!(user: client2, product: products[3], rating: 4) do |review|
  review.body = "Пральна машина якісна, але програми трішки довгі."
end

puts "Створення тестових звернень..."
ContactMessage.find_or_create_by!(email: "client1@techno-hvylya.test", subject: "Питання щодо доставки") do |message|
  message.name = "Олена"
  message.body = "Чи можлива доставка у вихідні?"
end

puts "Seeds завершено."
