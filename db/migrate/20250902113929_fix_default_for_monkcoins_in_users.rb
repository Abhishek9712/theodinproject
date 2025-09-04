class FixDefaultForMonkcoinsInUsers < ActiveRecord::Migration[7.1]
  def change
    change_column :users, :monkcoins, :integer, default: 0, null: false
  end
end
