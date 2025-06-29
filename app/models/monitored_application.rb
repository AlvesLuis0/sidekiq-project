class MonitoredApplication < ApplicationRecord
  validates :name, presence: true
  validates :url, presence: true
  validates :email, presence: true

  has_many :monitorings
end
