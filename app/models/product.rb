class Product < ApplicationRecord
  belongs_to :user

  validates :name_product, :description_product, :price, presence: true
end
