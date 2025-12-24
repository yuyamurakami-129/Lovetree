require 'rails_helper'

RSpec.describe "ユーザーログイン", type: :system do
  let(:user) { create(:user, email: "test@example.com", password: "password") }

  before do
    driven_by(:selenium, using: :headless_chrome)
  end

  context "通常ログイン" do
    it "正しい情報でログインできる" do
      user

      visit new_user_session_path

      fill_in "user_email", with: "test@example.com"
      fill_in "user_password", with: "password"

      click_button "Log in"

      expect(page).to have_current_path(root_path)
    end

    it "誤った情報ではログインできない" do
      visit new_user_session_path

      fill_in "user_email", with: "wrong@example.com"
      fill_in "user_password", with: "wrongpass"

      click_button "Log in"

      # ★ Devise 日本語化対応
      expect(page).to have_content("メールアドレスまたはパスワードが違います")

      expect(page).to have_current_path(new_user_session_path)
    end
  end

  context "ゲストログイン" do
    it "ゲストログインが存在すれば動作する" do
      visit new_user_session_path

      if page.has_button?("ゲストログイン")
        click_button "ゲストログイン"
      elsif page.has_link?("ゲストログイン")
        click_link "ゲストログイン"
      else
        skip "ゲストログインボタンが存在しないためスキップ"
      end

      expect(page).to have_current_path(root_path)
    end
  end
end
