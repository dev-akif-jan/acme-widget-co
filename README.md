# Acme Widget Co - Sales System

A proof of concept for a sales basket system with delivery calculation and promotional offers.

### Core Components

- **`Product`** - Value object representing a single product
- **`ProductCatalogue`** - Manages the collection of available products
- **`Basket`** - Main shopping basket interface
- **`DeliveryCalculator`** - Calculates delivery charges based on order value
- **`Offer`** - Base interface for promotional offers
- **`BuyOneGetSecondHalfPrice`** - Implementation of custom offer
- **`OfferSet`** - Applies one or more offer strategies to a basket

### Design Patterns

**Dependency Injection**: The `Basket` class accepts all its dependencies through the constructor (catalogue, delivery calculator, and offer set), making it testable and flexible.

## Running Tests

```bash
ruby test/basket_test.rb
```

This runs all test cases

## Delivery Rules

- Orders under $50: $4.95 delivery
- Orders under $90: $2.95 delivery
- Orders $90 or more: FREE delivery

## Current Offer

**"Buy one Red Widget, get the second half price"**

- Applies to product code R01
- Works in multiples (every pair of R01 gets the discount)
- Example: 3 Red Widgets = 1 full price + 1 half price + 1 full price

## Extensibility

### Adding New Offers

Create a new class that extends `Offer`:

```ruby
class NewOffer < Offer
  def discount(items)
    # Calculate discount logic
    discount_amount
  end
end
```

Then add it to the offers list:

```ruby
offers = [
  BuyOneGetSecondHalfPrice.new(product_code: 'R01'),
  NewOffer.new(...)
]
```

### Changing Delivery Rules

Update the `DEFAULT_RULES` constant in `DeliveryCalculator`:

```ruby
DEFAULT_RULES = {
  50 => 4.95,
  90 => 2.95,
  150 => 1.95  # New tier
}.freeze
```

## Project Structure

```
acme-widget-co/
├── lib/
│   ├── product.rb
│   ├── product_catalogue.rb
│   ├── basket.rb
│   ├── delivery_calculator.rb
│   ├── offer.rb
│   ├── buy_one_get_second_half_price.rb
│   └── offer_set.rb
├── test/
│   └── basket_test.rb
├── main.rb
└── README.md
```
