class ApplicationController < ActionController::API
  include ErrorHandler

  # Handle generic bad requests
  def handle_bad_request_error
    error_response = {
      error: "ERROR_BAD_REQUEST",
      details: {
        title: "Bad request.",
        detail: "Bad Request",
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
