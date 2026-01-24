class CreateRewards < ActiveRecord::Migration[8.0]
  def change
    create_table :rewards do |t|
      t.string :name, null: false
      t.integer :cost_points, null: false
      t.integer :quantity_available, null: false
      t.boolean :active, null: false, default: true

      t.timestamps
    end

    add_check_constraint :rewards, "cost_points > 0", name: "rewards_cost_points_positive"
    add_check_constraint :rewards, "quantity_available >= 0", name: "rewards_quantity_available_non_negative"

    add_index :rewards, :active
  end
end
