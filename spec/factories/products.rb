FactoryBot.define do
  factory :product do
    name_product { "T-shirt" }
    description_product { "A comfortable cotton T-shirt" }
    price { 100_000 }

    association :user
  end


end