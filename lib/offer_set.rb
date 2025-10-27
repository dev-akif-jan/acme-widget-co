class OfferSet
  attr_reader :offers

  def initialize(offers)
    @offers = offers
  end

  def calculate_total_discount(items)
    total_discount = 0.0
    offers.each do |offer|
      discount = offer.discount(items)
      total_discount += discount
    end
    total_discount
  end
end
