class CreateCareerServices < ActiveRecord::Migration[7.0]
  def change
    create_table :career_services do |t|
      t.string  :name, null: false
      t.text    :description
      t.integer :cost_in_monkcoins, null: false
      t.boolean :active, default: true
      t.boolean :coming_soon, default: false
      t.string  :service_type

      t.timestamps
    end

    add_index :career_services, :active
    add_index :career_services, :service_type
  end
end