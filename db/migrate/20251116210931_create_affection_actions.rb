class CreateAffectionActions < ActiveRecord::Migration[7.1]
  def change
    create_table :affection_actions do |t|
      t.string :title
      t.text :description
      t.references :user, null: false, foreign_key: true
      t.integer :partner_id
      t.integer :score

      t.timestamps
    end
  end
end
