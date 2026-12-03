# Sample records for the local development database.
if Rails.env.development?
  ApplicationRecord.transaction do
    notebook_owner = User.find_or_create_by!(email: "admin@example.test")
    pencil_case_owner = User.find_or_create_by!(email: "user@example.test")

    notebook_owner.products.find_or_create_by!(name_product: "Notebook") do |product|
      product.description_product = "A ruled notebook"
      product.price = 50_000
    end

    pencil_case_owner.products.find_or_create_by!(name_product: "Pencil Case") do |product|
      product.description_product = "A fabric pencil case"
      product.price = 75_000
    end
  end
end
