class SidekiqCheckJob < ApplicationJob
  queue_as :default

  def perform(message)
    Rails.logger.info("[SidekiqCheckJob] Processed: #{message}")
  end
end