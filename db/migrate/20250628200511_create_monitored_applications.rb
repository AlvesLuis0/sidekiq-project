class CreateMonitoredApplications < ActiveRecord::Migration[8.0]
  def change
    create_table :monitored_applications do |t|
      t.string :name
      t.string :url
      t.string :http_method
      t.string :email
    end
  end
end
