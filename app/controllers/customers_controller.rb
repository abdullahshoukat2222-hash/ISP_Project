class CustomersController < ApplicationController
before_action :authenticate_user!
  @@customers ||= []

  # GET /customers
  def index
    
    @customers = Customer.all
  end

  # GET /customers/new
  def new
  end

 def edit
 
  @customer = Customer.find(params[:id])
end
def update
  @customer = Customer.find(params[:id])

   @customer.update(
      username: params[:username],
      name: params[:abd],
      email: params[:email],
      isp_password: params[:isp_password],
      city: params[:City],
      address: params[:Address],
      status: params[:Status]
    )
    redirect_to customers_path, notice: "Customer updated successfully!"
  
end
def delete
  @customer = Customer.find(params[:id])
  @customer.delete
  redirect_to customers_path, notice: "Customer deleted successfully!"
end
  # POST /customers
  def create
  a = Customer.new(username:params[:username],name:params[:abd],email:params[:email],isp_password:params[:isp_password],city:params[:city])
   a.save

   
    redirect_to customers_path, notice: "Customer #{params[:name]} added successfully!"
  end

end
