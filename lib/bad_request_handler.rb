class BadRequestHandler
  def initialize(app)
    @app = app
  end

  def call(env)
    begin
      @app.call(env)
    rescue ActionDispatch::Http::Parameters::ParseError => e
      return bad_request_response(e.message)
    rescue ActionController::BadRequest => e
      return bad_request_response(e.message)
    end
  end

  private

  def bad_request_response(message)
    body = {
      error: "ERROR_BAD_REQUEST",
      details: {
        title: "Bad request.",
        detail: message || "Bad Request",
        isRetryable: false,
        additionalInfo: {},
        buttons: [],
        planChoices: []
      },
      isExpected: true
    }.to_json

    [
      400,
      {
        "Content-Type" => "application/json",
        "Content-Length" => body.bytesize.to_s
      },
      [body]
    ]
  end
end
