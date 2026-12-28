require "rails_helper"

RSpec.describe "Product price", type: :request do
  it "shows the price in reais on the menu" do
    create(:product, price: 4.5, price_unit: "slice")

    get products_path

    expect(response.body).to include("R$ 4,50/slice")
  end
end
