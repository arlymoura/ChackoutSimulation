require 'rails_helper'

RSpec.describe CustomersController, type: :controller do

  describe "GET #index" do
    let!(:customer) { create(:customer) }

    it "returns a successful response when accessing the index page" do
      get :index
      expect(response).to be_successful
    end
  end

  describe "GET #new" do
    it "returns a successful response when accessing the new customer form" do
      get :new
      expect(response).to be_successful
    end
  end

  describe "POST #create" do
    let(:customer_params) { attributes_for(:customer) }

    context "with valid parameters" do
      it "creates a new customer and increases the customer count by 1" do
        expect {
          post :create, params: { customer: customer_params }
        }.to change(Customer, :count).by(1)
      end
    end

    context "with invalid parameters" do
      it "does not create a new customer and renders the new template" do
        expect {
          post :create, params: { customer: { name: "" } }
        }.not_to change(Customer, :count)
        expect(response).to render_template(:new)
      end
    end
  end

  describe "PATCH #update" do
    let!(:customer) { create(:customer) }

    context "with valid parameters" do
      it "updates the customer's attributes and reflects the changes in the database" do
        patch :update, params: {
          id: customer.id,
          customer: { name: "Updated Name" }
        }
        expect(customer.reload.name).to eq("Updated Name")
      end
    end

    context "with invalid parameters" do
      it "does not update the customer's attributes and renders the edit template" do
        patch :update, params: {
          id: customer.id,
          customer: { name: "" }
        }
        expect(customer.reload.name).not_to eq("")
        expect(response).to render_template(:edit)
      end
    end
  end

  describe "DELETE #destroy" do
    let!(:customer) { create(:customer) }
    context "when the customer can be destroyed" do
      it "deletes the customer and decreases the customer count by 1" do
        expect {
          delete :destroy, params: { id: customer.id }
        }.to change(Customer, :count).by(-1)
      end
    end

    context "when the customer cannot be destroyed" do
      before do
        allow_any_instance_of(Customer).to receive(:destroy).and_return(false)
        allow_any_instance_of(Customer).to receive_message_chain(:errors, :full_messages).and_return(["Erro interno ao remover o cliente."])
      end

      it "does not delete the customer and redirects to the index page with an error message" do
        expect {
          delete :destroy, params: { id: customer.id }
        }.not_to change(Customer, :count)
        expect(response).to redirect_to(customers_path)
        expect(flash[:alert]).to eq("Erro interno ao remover o cliente.")
      end
    end
  end
end
