require "fileutils"
require "json"

class WebhookMessageRecorder
  def self.call(payload)
    new(payload).call
  end

  def initialize(payload)
    @payload = payload
  end

  def call
    FileUtils.mkdir_p(storage_path.dirname)
    File.open(storage_path, "a") do |file|
      file.puts(payload.to_json)
    end
    Rails.logger.info("webhook.received phone=#{payload[:phone]}")
  end

  private

  attr_reader :payload

  def storage_path
    Rails.root.join("log", "webhook_messages.log")
  end
end