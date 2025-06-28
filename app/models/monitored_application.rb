class MonitoredApplication < ApplicationRecord
  HTTP_METHODS = ['GET', 'POST', 'PUT', 'DELETE'].freeze

  validates :name, presence: true
  validates :url, presence: true
  validates :http_method, inclusion: { in: HTTP_METHODS }
  validates :email, presence: true
end
