class Monitoring < ApplicationRecord
  STATUSES = ["UP", "DOWN"].freeze

  belongs_to :monitored_application

  validates :http_status, presence: true
  validates :response_time_ms, presence: true
  validates :status, inclusion: { in: STATUSES }
  validates :timestamp, presence: true

  def to_h
    {
      http_status: http_status,
      response_time_ms: response_time_ms,
      status: status,
      timestamp: timestamp,
    }
  end
end
