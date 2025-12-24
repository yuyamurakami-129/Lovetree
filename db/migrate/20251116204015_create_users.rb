class CreateUsers < ActiveRecord::Migration[7.1]
  def change
    create_table :users do |t|
      t.string :email,              null: false, default: ""
      t.string :encrypted_password, null: false, default: ""
      t.string :name
      t.integer :affection_points, default: 0
      t.integer :partner_id
      t.timestamps null: false
    end
    add_index :users, :email, unique: true
  end
end
