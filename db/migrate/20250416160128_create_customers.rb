class CreateCustomers < ActiveRecord::Migration[8.0]
  def change
    create_table :customers do |t|
      t.string :name
      t.string :payment_method_type
      t.integer :due_day

      t.timestamps
    end
  end
end
