class CreateInvoices < ActiveRecord::Migration[8.0]
  def change
    create_table :invoices do |t|
      t.date :due_date
      t.boolean :paid
      t.datetime :paid_at
      t.references :customer, null: false, foreign_key: true

      t.timestamps
    end
  end
end
