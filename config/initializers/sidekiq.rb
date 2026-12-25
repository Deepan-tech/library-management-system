sidekiq_redis_url = ENV.fetch(
  "SIDEKIQ_REDIS_URL",
  "redis://127.0.0.1:6380/0"
)

Sidekiq.configure_client do |config|
  config.redis = {
    url: sidekiq_redis_url
  }
end

Sidekiq.configure_server do |config|
  config.redis = {
    url: sidekiq_redis_url
  }
end