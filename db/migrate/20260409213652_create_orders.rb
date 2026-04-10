class CreateOrders < ActiveRecord::Migration[8.1]
  def change
    create_table :orders do |t|
      t.string :name
      t.string :email
      t.integer :amount
      t.string :status
      t.string :stripe_charge_id

      t.timestamps
    end
  end
end
