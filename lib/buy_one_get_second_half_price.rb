require_relative 'offer'
require 'bigdecimal'

class BuyOneGetSecondHalfPrice < Offer
  APPLICABLE_CODES = ['R01'].freeze

  attr_reader :product_code

  def initialize(product_code:)
    raise ArgumentError, "This offer only applies to #{APPLICABLE_CODES.join(', ')}" unless APPLICABLE_CODES.include?(product_code)
    @product_code = product_code
  end

  def discount(items)
    matching_items = items.select { |item| item.code == product_code }
    # If there are less than 2 matching items, no discount is applied
    return 0.0 if matching_items.size < 2

    pairs_count = matching_items.count / 2
    discount = pairs_count * (matching_items.first.price / 2.0)

    discount
  end
end
