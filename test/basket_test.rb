#!/usr/bin/env ruby

require 'minitest/autorun'
require 'bigdecimal'
require_relative '../lib/product'
require_relative '../lib/product_catalogue'
require_relative '../lib/delivery_calculator'
require_relative '../lib/offer'
require_relative '../lib/buy_one_get_second_half_price'
require_relative '../lib/offer_set'
require_relative '../lib/basket'

class BasketTest < Minitest::Test
  def setup
    @products = [
      Product.new(name: 'Red Widget', code: 'R01', price: 32.95),
      Product.new(name: 'Green Widget', code: 'G01', price: 24.95),
      Product.new(name: 'Blue Widget', code: 'B01', price: 7.95)
    ]

    @catalogue = ProductCatalogue.new(@products)
    @delivery_calculator = DeliveryCalculator.new

    offers = [
      BuyOneGetSecondHalfPrice.new(product_code: 'R01')
    ]
    @offer_set = OfferSet.new(offers)
  end

  def create_basket
    Basket.new(
      catalogue: @catalogue,
      delivery_calculator: @delivery_calculator,
      offer_set: @offer_set
    )
  end

  def test_blue_and_green_widgets
    # B01, G01 → $37.85
    basket = create_basket
    basket.add('B01')
    basket.add('G01')

    assert_equal BigDecimal('37.85'), basket.total
  end

  def test_two_red_widgets
    # R01, R01 → $54.37
    basket = create_basket
    basket.add('R01')
    basket.add('R01')
    
    assert_equal BigDecimal('54.37'), basket.total
  end

  def test_red_and_green_widgets
    # R01, G01 → $60.85
    basket = create_basket
    basket.add('R01')
    basket.add('G01')
    
    assert_equal BigDecimal('60.85'), basket.total
  end

  def test_multiple_items_with_offer
    # B01, G01, G01, R01, R01 → $107.27
    basket = create_basket
    basket.add('B01')
    basket.add('G01')
    basket.add('G01')
    basket.add('R01')
    basket.add('R01')
    
    assert_equal BigDecimal('107.27'), basket.total
  end

  def test_three_red_widgets_offer_applies_to_pair
    # R01, R01, R01 = first pair gets discount, third at full price
    basket = create_basket
    basket.add('R01')
    basket.add('R01')
    basket.add('R01')
    
    assert_equal BigDecimal('85.32'), basket.total
  end

  def test_two_blue_and_three_red_widgets
    basket = create_basket
    basket.add('B01')
    basket.add('B01')
    basket.add('R01')
    basket.add('R01')
    basket.add('R01')

    assert_equal BigDecimal('98.27'), basket.total
  end

  def test_invalid_product_code_raises_error
    basket = create_basket
    assert_raises(ArgumentError) do
      basket.add('INVALID')
    end
  end
end
