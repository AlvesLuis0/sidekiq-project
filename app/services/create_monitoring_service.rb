# frozen_string_literal: true

class CreateMonitoringService
  def initialize(monitored_application)
    @monitored_application = monitored_application
  end

  def call!
    response = nil

    response_time_ms = calculate_response_time do
      response = get_response
    end

    Monitoring.create!(
      monitored_application_id: @monitored_application.id,
      timestamp: DateTime.now,
      response_time_ms: response_time_ms,
      http_status: response[:status],
      status: response[:success] ? "UP" : "DOWN"
    )
  end

  def calculate_response_time
    starting = Process.clock_gettime(Process::CLOCK_MONOTONIC)
    yield
    ending = Process.clock_gettime(Process::CLOCK_MONOTONIC)

    (ending - starting) * 1000
  end

  def get_response
    response = Faraday.get(@monitored_application.url)
    { status: response.status, success: response.success? }

  rescue Faraday::ConnectionFailed => e
    { status: 500, success: false }
  end
end
