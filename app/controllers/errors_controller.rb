class ErrorsController < ApplicationController
  def show
    exception = request.env["action_dispatch.exception"]
    status_code = ActionDispatch::ExceptionWrapper.new(request.env, exception).status_code

    if status_code == 400 || exception.is_a?(ActionController::BadRequest)
      render json: {
        error: "ERROR_BAD_REQUEST",
        details: {
          title: "Bad request.",
          detail: exception&.message || "Bad Request",
          isRetryable: false,
          additionalInfo: {},
          buttons: [],
          planChoices: []
        },
        isExpected: true
      }, status: :bad_request
    else
      render json: {
        error: "ERROR_INTERNAL",
        details: {
          title: "An error occurred.",
          detail: exception&.message || "Internal Server Error",
          isRetryable: true,
          additionalInfo: {},
          buttons: [],
          planChoices: []
        },
        isExpected: false
      }, status: status_code
    end
  end
end
