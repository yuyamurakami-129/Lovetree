require 'rails_helper'

RSpec.describe User, type: :model do
  describe "バリデーション" do
    it "name があれば有効" do
      user = User.new(name: "太郎", email: "test@example.com", password: "password")
      expect(user).to be_valid
    end

    it "name が空だと無効" do
      user = User.new(name: "", email: "test@example.com", password: "password")
      user.valid?
      expect(user.errors[:name]).to include("を入力してください")
    end

    it "name が20文字以内なら有効" do
      user = User.new(name: "a" * 20, email: "test@example.com", password: "password")
      expect(user).to be_valid
    end

    it "name が21文字以上だと無効" do
      user = User.new(name: "a" * 21, email: "test@example.com", password: "password")
      user.valid?
      expect(user.errors[:name]).to include("は20文字以内で入力してください")
    end

    it "affection_points が0以上なら有効" do
      user = User.new(name: "太郎", email: "test@example.com", password: "password", affection_points: 0)
      expect(user).to be_valid
    end

    it "affection_points が負の値だと無効" do
      user = User.new(name: "太郎", email: "test@example.com", password: "password", affection_points: -1)
      user.valid?
      expect(user.errors[:affection_points]).to include("は0以上の値にしてください")
    end

    it "admin が true/false の場合は有効" do
      expect(User.new(name: "太郎", email: "a@test.com", password: "password", admin: true)).to be_valid
      expect(User.new(name: "花子", email: "b@test.com", password: "password", admin: false)).to be_valid
    end

    it "admin? メソッドが boolean を返す" do
      user = User.new(name: "太郎", email: "test@example.com", password: "password", admin: true)
      expect(user.admin?).to eq(true)
    end
  end
end
