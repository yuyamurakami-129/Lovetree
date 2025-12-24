FactoryBot.define do
  factory :user do
    name { "テストユーザー" }
    email { "test@example.com" }
    password { "password" }
    password_confirmation { "password" }
    affection_points { 0 }
  end
end


