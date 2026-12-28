module ProductsHelper
  # Prices are always in Brazilian reais, whatever the page language
  def price_in_reais(product)
    amount = number_to_currency(product.price, unit: "R$ ", separator: ",", delimiter: ".", format: "%u%n")
    "#{amount}/#{t("products.units.#{product.price_unit}.short")}"
  end

  def price_unit_options
    Product::PRICE_UNITS.map { |unit| [ t("products.units.#{unit}.name"), unit ] }
  end
end
