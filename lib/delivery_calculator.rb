class DeliveryCalculator
  DEFAULT_RULES = {
    50 => 4.95,
    90 => 2.95
  }.freeze

  def calculate(total)
    DEFAULT_RULES.each do |threshold, cost|
      return cost if total < threshold
    end

    0
  end
end
