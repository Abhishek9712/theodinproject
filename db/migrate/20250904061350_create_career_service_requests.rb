class CreateCareerServiceRequests < ActiveRecord::Migration[7.0]
  def change
    create_table :career_service_requests do |t|
      t.integer :user_id, null: false
      t.integer :career_service_id, null: false
      t.integer :status, default: 0
      t.integer :monkcoins_deducted, null: false

      t.timestamps
    end

    add_index :career_service_requests, :status
    add_index :career_service_requests, :created_at
    add_foreign_key :career_service_requests, :users
  end
end
