class PaymentAttempt < ApplicationRecord
  before_save :set_default_attempted_at

  belongs_to :invoice

  enum :status, { processing: 0, success: 1, failed: 2 }

  validates :status, presence: true
  validates :payment_method, presence: true

  delegate :customer, to: :invoice

  private

  def set_default_attempted_at
    self.attempted_at ||= Time.current
  end
end
