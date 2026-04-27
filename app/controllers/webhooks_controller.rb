class WebhooksController < ApplicationController
  def create
    if payload.invalid?
      render json: { error: "Invalid request" }, status: :unprocessable_entity
      return
    end

    WebhookMessageRecorder.call(payload.to_h)

    render json: { reply: WebhookReplyBuilder.call(payload.message) }, status: :ok
  end

  private

  def payload
    @payload ||= WebhookPayload.new(phone: webhook_params[:phone], message: webhook_params[:message])
  end

  def webhook_params
    params.permit(:phone, :message)
  end
end