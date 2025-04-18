class Invoice < ApplicationRecord
  belongs_to :customer
  has_many :payment_attempts, dependent: :destroy

  validates :due_date, presence: true

  def paid?
    paid
  end
end
