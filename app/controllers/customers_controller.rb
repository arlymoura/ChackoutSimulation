class CustomersController < ApplicationController
  before_action :set_customer, only: %i[show edit update destroy]

  def index
    @customers = Customer.all
  end

  def show; end

  def new
    @customer = Customer.new
  end

  def edit; end

  def create
    result = Customers::CreateService.call(customer_params)

    if result.success?
      redirect_to customers_path, notice: "Cliente criado com sucesso!"
    else
      @customer = Customer.new(customer_params)
      flash.now[:alert] = result.data[:errors].join(", ")
      render :new
    end
  end

  def update
    result = Customers::UpdateService.call(@customer, customer_params)

    if result.success?
      redirect_to customers_path, notice: "Cliente atualizado com sucesso!"
    else
      flash.now[:alert] = result.data[:errors].join(", ")
      render :edit
    end
  end

  def destroy
    result = Customers::DestroyService.call(@customer)

    if result.success?
      redirect_to customers_path, notice: "Cliente removido com sucesso!"
    else
      flash[:alert] = result.data[:errors].join(", ")
      redirect_to customers_path
    end
  end

  private

  def set_customer
    @customer = Customer.find(params[:id])
  end

  def customer_params
    params.require(:customer).permit(:name, :payment_method_type, :due_day)
  end
end
