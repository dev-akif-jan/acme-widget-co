class ProductCatalogue
  def initialize(products)
    @products = products
  end

  def find(code)
    @products.find { |product| product.code == code }
  end
end
