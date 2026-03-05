if Rails.env.development?
  Product.destroy_all
  User.destroy_all
end

p Product.create!(name: "Trousers", description: "A pair of bluejeans best suited for tall people.", price: 50)
p Product.create!(name: "Shirt", description: "A white shirt with a pocket.", price: 20)
p Product.create!(name: "Shoes", description: "A pair of black shoes.", price: 30)
p Product.create!(name: "Hat", description: "A baseball cap.", price: 10)
p Product.create!(name: "Chair", description: "A wooden chair.", price: 40)
p Product.create!(name: "Table", description: "A metal table.", price: 60)
p Product.create!(name: "Sofa", description: "A leather sofa.", price: 100)
p Product.create!(name: "Bed", description: "A queen-sized bed.", price: 200)
p User.create(email: "doug@lewagon.com", password: "123123")
