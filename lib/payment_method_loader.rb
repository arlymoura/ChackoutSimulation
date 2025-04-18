# lib/payment_method_loader.rb
module PaymentMethodLoader
  def self.available_methods
    Dir[Rails.root.join("app/services/payment_methods/*_payment.rb")].each { |file| require file }
    ObjectSpace.each_object(Class).select do |klass|
      klass < PaymentMethods::BasePaymentMethod
    end
  end

  def self.available_methods_by_customer(customer)
    available_methods.map{ |payment_method| payment_method.new(customer: customer) }
  end

  def self.available_methods_for_select(customer)
    available_methods_by_customer(customer).map do |payment_method|
      [payment_method.name, payment_method.identifier]
    end
  end

  def self.find_payment_method_by_customer(customer)
    available_methods_by_customer(customer).find do |payment_method|
      payment_method.identifier == customer.payment_method_type
    end
  end
end
