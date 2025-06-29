class Monitoring < ApplicationRecord
  STATUSES = ["UP", "DOWN"].freeze

  belongs_to :monitored_application

  validates :http_status, presence: true
  validates :response_time_ms, presence: true
  validates :status, inclusion: { in: STATUSES }
  validates :timestamp, presence: true
end
