# app/controllers/affection_actions_controller.rb
class AffectionActionsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_action, only: [:show, :destroy, :evaluate]
  before_action :ensure_partner_only, only: [:show, :evaluate]

  def index
    @actions = AffectionAction.all
  end

  def new
    @action = AffectionAction.new
  end

  def create
    @action = current_user.affection_actions.new(action_params)
    @action.partner_id = current_user.partner_id

    if @action.partner_id.nil?
      flash.now[:alert] = "先にパートナーを設定してください。"
      return render :new, status: :unprocessable_entity
    end

    if @action.save
      redirect_to affection_action_path(@action), notice: "行動を登録しました！"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def show
  end

  def evaluate
    score = params.dig(:affection_action, :score).to_i

    # ★ 評価の保存
    @action.update(score: score)

    # ★ パートナーにポイント加算する
    partner = @action.user  # 行動した本人 → 評価される側

    if partner.present?
      partner.affection_points ||= 0
      partner.affection_points += score
      partner.save!
    end

    redirect_to tree_path, notice: "評価しました！🌱"
  end

  def destroy
    @action.destroy
    redirect_to affection_actions_path, notice: "行動を削除しました"
  end

  private

  def set_action
    @action = AffectionAction.find(params[:id])
  end

  def ensure_partner_only
    return if @action.partner_id == current_user.id

    redirect_to affection_actions_path, alert: "この行動を評価できるのはパートナーだけです。"
  end

  def action_params
    params.require(:affection_action).permit(:title, :description)
  end
end

