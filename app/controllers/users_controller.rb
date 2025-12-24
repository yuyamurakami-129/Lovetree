class UsersController < ApplicationController
  before_action :authenticate_user!

  def partner
    @users = User.where.not(id: current_user.id)
  end

  def update_partner
    partner = User.find(params[:partner_id])
    current_user.update(partner: partner)
    redirect_to root_path, notice: "パートナーを設定しました！"
  end
end
