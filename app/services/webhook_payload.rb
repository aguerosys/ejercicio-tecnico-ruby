class WebhookPayload
  attr_reader :phone, :message

  def initialize(phone:, message:)
    @phone = phone.to_s.strip
    @message = message.to_s.strip
  end

  def invalid?
    phone.empty? || message.empty?
  end

  def to_h
    {
      phone: phone,
      message: message,
      received_at: Time.current.iso8601
    }
  end
end