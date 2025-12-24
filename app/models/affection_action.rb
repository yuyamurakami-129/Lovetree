class AffectionAction < ApplicationRecord
  belongs_to :user
  belongs_to :partner, class_name: "User"

  # --- バリデーション ---
  validates :title, presence: true, length: { maximum: 50 }

  validates :description,
            presence: true,
            length: { maximum: 300 }

  validates :partner_id, presence: true

  validates :score,
            numericality: {
              only_integer: true,
              greater_than_or_equal_to: 1,
              less_than_or_equal_to: 5,
              message: "は1から5の間で入力してください"
            },
            allow_nil: true

  # --- 評価時のポイント加算 ---
  after_update :add_points_to_partner, if: :saved_change_to_score?

  private

  def add_points_to_partner
    return unless partner.present? && score.present?

    partner.affection_points ||= 0
    partner.update(affection_points: partner.affection_points + score)
  end
end
