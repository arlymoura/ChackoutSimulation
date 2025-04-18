class CreatePaymentAttempts < ActiveRecord::Migration[8.0]
  def change
    create_table :payment_attempts do |t|
      t.integer :status, default: 0, null: false
      t.string :payment_method
      t.text :error_message
      t.datetime :attempted_at, null: true
      t.references :invoice, null: false, foreign_key: true

      t.timestamps
    end

    add_index :payment_attempts, :status
    add_index :payment_attempts, :attempted_at
    add_index :payment_attempts, :payment_method
  end
end
