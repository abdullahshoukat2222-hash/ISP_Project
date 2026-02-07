class HomeController < ApplicationController
	@@customers ||= [
   
  ]

  def index; end
  def contact; end
  def about; end
  def plans; end

	  def customer
    # **Instance variable must be set**
    @customers = @@customers
  end

  def new_customer; end

  def add_customer
    new_id = @@customers.empty? ? 101 : @@customers.last[:id] + 1
    new_customer = {
      id: new_id,
      name: params[:name],
      username: params[:username],
      password: params[:password],
      email: params[:email],
      contact: params[:contact],
      address: params[:address],
      plan: params[:plan],
      city: params[:city]
    }

    @@customers << new_customer
    redirect_to customer_path, notice: "Customer #{params[:name]} added successfully!"
  end
end