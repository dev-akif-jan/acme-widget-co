# Basket manages a shopping cart and calculates totals
require 'bigdecimal'

class Basket
  attr_reader :items, :catalogue, :delivery_calculator, :offer_set

  def initialize(catalogue:, delivery_calculator:, offer_set:)
    @catalogue = catalogue
    @delivery_calculator = delivery_calculator
    @offer_set = offer_set
    @items = []
  end

  def add(product_code)
    product = catalogue.find(product_code)
    raise ArgumentError, "Product not found: #{product_code}" unless product
    items << product
  end

  def total
    total = items.sum { |item| dec(item.price) }
    discount = dec(offer_set.calculate_total_discount(items))
    subtotal = total - discount
    
    delivery_charges = delivery_calculator.calculate(subtotal.to_f)
    
    (subtotal + dec(delivery_charges)).round(2, BigDecimal::ROUND_HALF_DOWN)
  end

  def to_s
    format(total)
  end

  private

  def dec(n)
    BigDecimal(n.to_s)
  end

  def format(n)
    Kernel.format('$%.2f', n.to_f)
  end
end
