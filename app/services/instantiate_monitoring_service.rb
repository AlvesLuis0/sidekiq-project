# frozen_string_literal: true

class InstantiateMonitoringService
  def initialize(monitored_application_id, url)
    @monitoring = Monitoring.new(monitored_application_id: monitored_application_id)
    @url = url
  end

  def call!
    calculate_response_time do
      get_response
    end

    @monitoring.timestamp = DateTime.now
    @monitoring.validate!
    @monitoring
  end

  def calculate_response_time
    starting = Process.clock_gettime(Process::CLOCK_MONOTONIC)
    yield
    ending = Process.clock_gettime(Process::CLOCK_MONOTONIC)

    @monitoring.response_time_ms = (ending - starting) * 1000
  end

  def get_response
    response = Faraday.get(@url)

    @monitoring.http_status = response.status
    @monitoring.status = response.success? ? "UP" : "DOWN"

  rescue Faraday::ConnectionFailed => e
    @monitoring.http_status = 500
    @monitoring.status = "DOWN"
  end
end
