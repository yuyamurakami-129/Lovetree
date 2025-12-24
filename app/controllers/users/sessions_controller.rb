class Users::SessionsController < Devise::SessionsController

  def guest_login
    user = User.find_or_create_by(email: 'guest@example.com') do |u|
      u.password = SecureRandom.urlsafe_base64
      u.name = "ゲストユーザー"
      u.affection_points = 0
    end

    sign_in user
    redirect_to root_path, notice: "ゲストログインしました！（データは保存されません）"
  end

  def admin_guest_login
  user = User.find_or_create_by!(email: "admin_guest@example.com") do |u|
    u.password = "password"
    u.name = "管理者ゲスト"
    u.admin = true
  end

  sign_in(user)
  redirect_to admin_dashboard_path, notice: "管理者ゲストでログインしました"
end


end

