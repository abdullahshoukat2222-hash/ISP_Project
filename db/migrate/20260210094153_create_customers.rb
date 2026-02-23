class CreateCustomers < ActiveRecord::Migration[8.1]
  def change
    create_table :customers do |t|
      t.string :name
      t.string :username
      t.string :email
      t.string :isp_password
      t.string :city
      t.string :address
      t.integer :status
      t.timestamps
    end
  end
end
