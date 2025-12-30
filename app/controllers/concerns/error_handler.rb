module ErrorHandler
  extend ActiveSupport::Concern

  included do
    rescue_from ActionController::ParameterMissing, with: :handle_bad_request
    rescue_from ActionController::BadRequest, with: :handle_bad_request
    rescue_from ActiveRecord::RecordInvalid, with: :handle_bad_request
  end

  private

  def handle_bad_request(exception)
    error_response = {
      error: "ERROR_BAD_REQUEST",
      details: {
        title: "Bad request.",
        detail: exception.message || "Bad Request",
        isRetryable: false,
        additionalInfo: {},
        buttons: [],
        planChoices: []
      },
      isExpected: true
    }

    render json: error_response, status: :bad_request
  end
end
