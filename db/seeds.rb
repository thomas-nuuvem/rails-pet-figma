# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
Animal.destroy_all
User.destroy_all

user_ana = User.create!(
  name: "Ana Souza",
  email: "ana@example.com",
  profile_image: "https://api.dicebear.com/7.x/avataaars/svg?seed=Ana",
  state: "SP",
  municipality: "São Paulo"
)
user_ana.contact_links.create!(platform: "whatsapp", value: "5511987654321")
user_ana.contact_links.create!(platform: "instagram", value: "ana.adota")

user_rafa = User.create!(
  name: "Rafael Lima",
  email: "rafa@example.com",
  profile_image: "https://api.dicebear.com/7.x/avataaars/svg?seed=Rafa",
  state: "RJ",
  municipality: "Rio de Janeiro"
)
user_rafa.contact_links.create!(platform: "facebook", value: "rafael.lima")

thor = user_ana.animals.create!(
  name: "Thor",
  animal_type: "dog",
  age: "2 anos",
  sex: "male",
  size: "M",
  description: "Carinhoso, brincalhão e acostumado com crianças.",
  state: "SP",
  municipality: "São Paulo",
  animal_photos_attributes: [
    { url: "https://images.unsplash.com/photo-1517849845537-4d257902454a?q=80&w=1200&auto=format&fit=crop" }
  ]
)

maya = user_ana.animals.create!(
  name: "Maya",
  animal_type: "cat",
  age: "1 ano",
  sex: "female",
  size: "P",
  description: "Gata tranquila e muito carinhosa. Castrada e vacinada.",
  state: "SP",
  municipality: "Campinas",
  animal_photos_attributes: [
    { url: "https://images.unsplash.com/photo-1518791841217-8f162f1e1131?q=80&w=1200&auto=format&fit=crop" }
  ]
)

bento = user_rafa.animals.create!(
  name: "Bento",
  animal_type: "dog",
  age: "3 anos",
  sex: "male",
  size: "G",
  description: "Cheio de energia, ideal para quem gosta de passeios longos.",
  state: "RJ",
  municipality: "Rio de Janeiro",
  animal_photos_attributes: [
    { url: "https://images.unsplash.com/photo-1507146426996-ef05306b995a?q=80&w=1200&auto=format&fit=crop" }
  ]
)

luna = user_rafa.animals.create!(
  name: "Luna",
  animal_type: "cat",
  age: "8 meses",
  sex: "female",
  size: "P",
  description: "Curiosa e brincalhona, adora um carinho.",
  state: "RJ",
  municipality: "Niterói",
  animal_photos_attributes: [
    { url: "https://images.unsplash.com/photo-1518791841217-8f162f1e1131?q=80&w=1200&auto=format&fit=crop" }
  ]
)
