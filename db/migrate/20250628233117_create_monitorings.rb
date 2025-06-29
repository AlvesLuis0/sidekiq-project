class CreateMonitorings < ActiveRecord::Migration[8.0]
  def change
    create_table :monitorings do |t|
      t.belongs_to :monitored_application, foreign_key: true
      t.string :http_status
      t.integer :response_time_ms
      t.integer :status
      t.datetime :timestamp
    end
  end
end
