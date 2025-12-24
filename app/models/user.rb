class User < ApplicationRecord
  # Devise モジュール
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  # --- バリデーション ---
  validates :name, presence: true, length: { maximum: 20 }

  validates :affection_points,
            numericality: { greater_than_or_equal_to: 0 },
            allow_nil: true

  # --- 関連 ---
  has_many :affection_actions, dependent: :destroy

  belongs_to :partner, class_name: "User", optional: true

  has_many :partner_actions,
           class_name: "AffectionAction",
           foreign_key: "partner_id"

  has_one :reverse_partner,
          class_name: "User",
          foreign_key: "partner_id"

  # --- 管理者判定 ---
  def admin?
    admin == true
  end
end

