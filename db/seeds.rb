# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
admin_password =
  if Rails.env.production?
    ENV.fetch("ADMIN_PASSWORD")
  else
    "password"
  end

admin = User.find_or_initialize_by(email: "montan@co.jp")
admin.nickname = "管理者"
admin.password = admin_password
admin.password_confirmation = admin_password
admin.role = :admin
admin.save!
