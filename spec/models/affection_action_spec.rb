require 'rails_helper'

RSpec.describe AffectionAction, type: :model do
  let(:user) { User.create!(name: "太郎", email: "taro@example.com", password: "password") }
  let(:partner) { User.create!(name: "花子", email: "hanako@example.com", password: "password") }

  describe "バリデーション" do
    it "すべて揃っていれば有効" do
      action = AffectionAction.new(
        title: "皿洗い",
        description: "食器を洗ったよ",
        user_id: user.id,
        partner_id: partner.id
      )
      expect(action).to be_valid
    end

    it "title が空だと無効" do
      action = AffectionAction.new(title: "", description: "test", user_id: user.id, partner_id: partner.id)
      action.valid?
      expect(action.errors[:title]).to include("を入力してください")
    end

    it "description が空だと無効" do
      action = AffectionAction.new(title: "test", description: "", user_id: user.id, partner_id: partner.id)
      action.valid?
      expect(action.errors[:description]).to include("を入力してください")
    end

    it "user_id がないと無効" do
      action = AffectionAction.new(title: "test", description: "test", partner_id: partner.id)
      action.valid?
      expect(action.errors[:user]).to include("を入力してください")
    end

    it "partner_id がないと無効" do
      action = AffectionAction.new(title: "test", description: "test", user_id: user.id)
      action.valid?
      expect(action.errors[:partner]).to include("を入力してください")
    end

    it "score が 1〜5 の範囲外だと無効" do
      action = AffectionAction.new(title: "test", description: "test", user_id: user.id, partner_id: partner.id, score: 6)
      action.valid?
      expect(action.errors[:score]).to include("は1から5の間で入力してください")
    end
  end
end
