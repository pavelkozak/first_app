require_relative "../../lib/bad_request_handler"

Rails.application.config.middleware.insert_before 0, BadRequestHandler
