
puts "Criando dados de teste para jobs de billing..."

# Limpa dados antigos para testes
User.destroy_all
PaymentAttempt.destroy_all
Invoice.destroy_all
Customer.destroy_all

# Creiação de Usuário
User.create!(email: 'admin_demo@admin.com', password: '12345678'
)

# Data atual
today = Date.current

  # Criação de 3 clientes com due_day HOJE
  3.times do |i|
    customer = Customer.create!(
      name: "Cliente #{i + 1}",
      due_day: today.day,
      payment_method_type: ["CreditCardPayment", "BankSlipPayment"].sample,
    )
  end

  customer_first = Customer.first

  invoice = customer_first.invoices.create!(
    due_date: today,
    paid: false
  )

  3.times do |j|
    invoice.payment_attempts.create!(
      status: :failed,
      payment_method: ["CreditCardPayment", "BankSlipPayment"].sample,
    )
  end

  customer_retry = Customer.create!(
    name: "Cliente Retry",
    due_day: today.day,
    payment_method_type: ["CreditCardPayment", "BankSlipPayment"].sample,
  )

  invoice_retry = customer_retry.invoices.create!(
    due_date: today,
    paid: false
  )

  invoice_retry.payment_attempts.create!(
    status: :failed,
    payment_method: ["CreditCardPayment", "BankSlipPayment"].sample,
    attempted_at: Time.current,
    error_message: "Erro ao processar pagamento",
  )

  puts "Criando customer para testar tentativa de 3 errors."
  customer_error = Customer.create!(
    name: "Cliente Error",
    due_day: today.day,
    payment_method_type: "ErrorPaymentMethod",
  )

puts "\n Pronto! Tudo certo para testar no ambiente dev."
