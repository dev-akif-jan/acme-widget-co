require_relative 'lib/product'
require_relative 'lib/product_catalogue'
require_relative 'lib/delivery_calculator'
require_relative 'lib/offer'
require_relative 'lib/buy_one_get_second_half_price'
require_relative 'lib/offer_set'
require_relative 'lib/basket'

products = [
  Product.new(name: 'Red Widget', code: 'R01', price: 32.95),
  Product.new(name: 'Green Widget', code: 'G01', price: 24.95),
  Product.new(name: 'Blue Widget', code: 'B01', price: 7.95)
]

catalogue = ProductCatalogue.new(products)
delivery_calculator = DeliveryCalculator.new

offers = [
  BuyOneGetSecondHalfPrice.new(product_code: 'R01')
]
offer_set = OfferSet.new(offers)

puts "Example Scenarios"

# Scenario 1: Blue and Green Widgets
puts "Scenario 1: Blue and Green Widgets"
basket1 = Basket.new(
  catalogue: catalogue,
  delivery_calculator: delivery_calculator,
  offer_set: offer_set
)
basket1.add('B01')
basket1.add('G01')
puts "  Items: Blue Widget, Green Widget"
puts "  Total: #{basket1}"

# Scenario 2: Two Red Widgets
puts "Scenario 2: Two Red Widgets (Offer Applied)"
basket2 = Basket.new(
  catalogue: catalogue,
  delivery_calculator: delivery_calculator,
  offer_set: offer_set
)
basket2.add('R01')
basket2.add('R01')
puts "  Items: Red Widget (full), Red Widget (half price)"
puts "  Total: #{basket2}"


# Scenario 3: Red and Green Widgets
puts "Scenario 3: Red and Green Widgets"
basket3 = Basket.new(
  catalogue: catalogue,
  delivery_calculator: delivery_calculator,
  offer_set: offer_set
)
basket3.add('R01')
basket3.add('G01')
puts "  Items: Red Widget, Green Widget"
puts "  Total: #{basket3}"

# Scenario 4: Multiple items with offer
puts "Scenario 4: Multiple Items with Offer"
basket4 = Basket.new(
  catalogue: catalogue,
  delivery_calculator: delivery_calculator,
  offer_set: offer_set
)
basket4.add('B01')
basket4.add('G01')
basket4.add('G01')
basket4.add('R01')
basket4.add('R01')
puts "  Items: Blue Widget, Green Widget, Green Widget, Red Widget, Red Widget"
puts "  Total: #{basket4}"

# Scenario 5: Three Red Widgets
puts "Scenario 5: Three Red Widgets (Offer Applied to Pair)"
basket5 = Basket.new(
  catalogue: catalogue,
  delivery_calculator: delivery_calculator,
  offer_set: offer_set
)
basket5.add('R01')
basket5.add('R01')
basket5.add('R01')
puts "  Items: Red Widget (full), Red Widget (half price), Red Widget (full)"
puts "  Total: #{basket5}"

# Scenario 6: Two Blue and Three Red Widgets
puts "\nScenario 6: Two Blue and Three Red Widgets"
basket6 = Basket.new(
  catalogue: catalogue,
  delivery_calculator: delivery_calculator,
  offer_set: offer_set
)
basket6.add('B01')
basket6.add('B01')
basket6.add('R01')
basket6.add('R01')
basket6.add('R01')
puts "  Items: Blue Widget, Blue Widget, Red Widget, Red Widget, Red Widget"
puts "  Total: #{basket6}"