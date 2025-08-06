class AddMonkcoinsToUsers < ActiveRecord::Migration[7.1]
  def change
    add_column :users, :monkcoins, :integer
  end
end
