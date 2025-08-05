class AddReferrerEmailToUsers < ActiveRecord::Migration[7.1]
  def change
    add_column :users, :referrer_email, :string
  end
end
