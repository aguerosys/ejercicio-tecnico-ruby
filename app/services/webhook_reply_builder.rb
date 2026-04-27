class WebhookReplyBuilder
  INFORMATION_REPLY = "Gracias por tu inter\u00e9s. En breve te contactaremos.".freeze
  PRICE_REPLY = "Nuestros precios comienzan desde 29\u20ac al mes.".freeze
  DEFAULT_REPLY = "Gracias por escribirnos.".freeze

  def self.call(message)
    new(message).call
  end

  def initialize(message)
    @message = ActiveSupport::Inflector.transliterate(message.to_s).downcase
  end

  def call
    return INFORMATION_REPLY if message.include?("informacion")
    return PRICE_REPLY if message.include?("precio")

    DEFAULT_REPLY
  end

  private

  attr_reader :message
end