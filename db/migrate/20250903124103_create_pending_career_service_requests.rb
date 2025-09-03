class CreatePendingCareerServiceRequests < ActiveRecord::Migration[7.0]
  def change
    create_table :pending_career_service_requests do |t|
      t.integer :user_id, null: false
      t.integer :career_service_id, null: false
      t.integer :status, default: 0
      t.integer :monkcoins_deducted, null: false

      t.timestamps
    end

    add_index :pending_career_service_requests, :status
    add_index :pending_career_service_requests, :created_at
    add_foreign_key :pending_career_service_requests, :users
  end
end
