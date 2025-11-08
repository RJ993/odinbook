# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

John = User.create(username: "John Doe", email: 'example@example.com', password: '#4EagleLover')
Jane = User.create(username: "Jane Doe", email: 'lover@example.com', password: '#1DoeLover')
Johnny = User.create(username: "Johnny Doe", email: 'bestson@example.com', password: '#1SoNSuCkiT!')

Profile.create(user: John, information: "Loves eagles")
Profile.create(user: Jane, information: "John Doe my babe.")
Profile.create(user: Johnny, information: "Where is future father?")
