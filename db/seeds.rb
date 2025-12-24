# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
# ------------------------------
# Users
# ------------------------------

puts "Seeding users..."

User.destroy_all
AffectionAction.destroy_all

# 管理者
admin = User.create!(
  name: "管理者",
  email: "admin@example.com",
  password: "password",
  admin: true,
  affection_points: 0
)

# 一般ユーザー A & B
user_a = User.create!(
  name: "ユーザーA",
  email: "a@example.com",
  password: "password",
  affection_points: 10
)

user_b = User.create!(
  name: "ユーザーB",
  email: "b@example.com",
  password: "password",
  affection_points: 20
)

# パートナー設定（相互）
user_a.update!(partner_id: user_b.id)
user_b.update!(partner_id: user_a.id)

# 一般ユーザー C & D
user_c = User.create!(
  name: "ユーザーC",
  email: "c@example.com",
  password: "password",
  affection_points: 5
)

user_d = User.create!(
  name: "ユーザーD",
  email: "d@example.com",
  password: "password",
  affection_points: 7
)

# パートナー設定（相互）
user_c.update!(partner_id: user_d.id)
user_d.update!(partner_id: user_c.id)

puts "Users created!"

# ------------------------------
# Affection Actions
# ------------------------------

puts "Seeding affection actions..."

AffectionAction.create!([
  {
    title: "ありがとうを伝えた",
    description: "朝ごはん作ってくれて感謝",
    user_id: user_a.id,
    partner_id: user_b.id,
    score: 5
  },
  {
    title: "手伝いをした",
    description: "洗濯物を畳んだ",
    user_id: user_b.id,
    partner_id: user_a.id,
    score: 4
  },
  {
    title: "優しく接した",
    description: "疲れてる時にマッサージした",
    user_id: user_c.id,
    partner_id: user_d.id,
    score: 3
  },
  {
    title: "家事を手伝った",
    description: "掃除機をかけた",
    user_id: user_d.id,
    partner_id: user_c.id,
    score: 4
  },
  {
    title: "気遣った行動",
    description: "コーヒーを淹れた",
    user_id: admin.id,
    partner_id: user_a.id,
    score: 5
  }
])

puts "Affection actions created!"
puts "🌱 Seed 完了！"
