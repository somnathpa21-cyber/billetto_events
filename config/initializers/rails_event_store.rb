
require Rails.root.join("lib/application_subscriptions")

Rails.application.config.to_prepare do
  event_store = RailsEventStore::JSONClient.new

  Rails.configuration.event_store = event_store

  ApplicationSubscriptions.new(
    event_store: event_store
  ).register
end
