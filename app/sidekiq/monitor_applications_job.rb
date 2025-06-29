require "sidekiq-scheduler"

class MonitorApplicationsJob
  include Sidekiq::Job

  CHUNK_SIZE = 100

  def perform
    MonitoredApplication.find_in_batches(batch_size: CHUNK_SIZE) do |chunk|
      chunk = chunk.map { |i| [i.id, i.url] }
      CheckMonitoredApplicationsJob.perform_async(chunk)
    end
  end
end
