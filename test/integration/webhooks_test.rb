require "test_helper"

class WebhooksTest < ActionDispatch::IntegrationTest
  setup do
    File.delete(recording_path) if File.exist?(recording_path)
  end

  test "returns information reply when message asks for information" do
    post webhook_path,
         params: { phone: "123456789", message: "Hola, quiero informaci\u00f3n" },
         as: :json

    assert_response :success
    assert_equal(
      { "reply" => "Gracias por tu inter\u00e9s. En breve te contactaremos." },
      response.parsed_body
    )
    assert_recorded_message("123456789", "Hola, quiero informaci\u00f3n")
  end

  test "returns price reply when message asks for price" do
    post webhook_path,
         params: { phone: "123456789", message: "Necesito precio" },
         as: :json

    assert_response :success
    assert_equal(
      { "reply" => "Nuestros precios comienzan desde 29\u20ac al mes." },
      response.parsed_body
    )
  end

  test "returns default reply for other messages" do
    post webhook_path,
         params: { phone: "123456789", message: "Hola" },
         as: :json

    assert_response :success
    assert_equal({ "reply" => "Gracias por escribirnos." }, response.parsed_body)
  end

  test "returns error when phone is missing" do
    post webhook_path,
         params: { message: "Hola" },
         as: :json

    assert_response :unprocessable_entity
    assert_equal({ "error" => "Invalid request" }, response.parsed_body)
  end

  test "returns error when message is missing" do
    post webhook_path,
         params: { phone: "123456789" },
         as: :json

    assert_response :unprocessable_entity
    assert_equal({ "error" => "Invalid request" }, response.parsed_body)
  end

  private

  def recording_path
    Rails.root.join("log", "webhook_messages.log")
  end

  def assert_recorded_message(phone, message)
    recorded_payload = JSON.parse(File.readlines(recording_path).last)

    assert_equal(phone, recorded_payload.fetch("phone"))
    assert_equal(message, recorded_payload.fetch("message"))
    assert(recorded_payload.key?("received_at"))
  end
end