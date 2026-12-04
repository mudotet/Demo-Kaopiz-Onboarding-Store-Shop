require "rails_helper"

RSpec.describe Product, type: :model do
  it "is valid with all required attributes" do
    product = FactoryBot.build(:product)

    expect(product).to be_valid
  end

  it "is invalid without a name" do
    product = FactoryBot.build(:product, name_product: nil)

    expect(product).not_to be_valid
    expect(product.errors[:name_product]).to include("can't be blank")
  end
end