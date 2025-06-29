class CheckMonitoredApplicationsJob
  include Sidekiq::Job

  def perform(check_monitored_applications)
    monitorings = check_monitored_applications.map { |i| GetMonitoringParamsService.new(*i).call! }
    Monitoring.insert_all!(monitorings)
  end
end
