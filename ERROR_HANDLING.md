# Error Handling Documentation

## Overview

This application implements a comprehensive error handling system that provides consistent, structured JSON responses for all error scenarios, with special focus on bad request (400) errors.

## Error Response Structure

All errors follow this JSON structure:

```json
{
  "error": "ERROR_CODE",
  "details": {
    "title": "Error Title",
    "detail": "Detailed error message",
    "isRetryable": boolean,
    "additionalInfo": {},
    "buttons": [],
    "planChoices": []
  },
  "isExpected": boolean
}
```

### Field Descriptions

- **error**: A machine-readable error code (e.g., `ERROR_BAD_REQUEST`)
- **details.title**: A short, human-readable error title
- **details.detail**: A detailed error message explaining what went wrong
- **details.isRetryable**: Indicates whether the client should retry the request
- **details.additionalInfo**: Optional object for additional context
- **details.buttons**: Optional array for UI action buttons
- **details.planChoices**: Optional array for plan selection options
- **isExpected**: Indicates if this is an expected/handled error

## Error Codes

### ERROR_BAD_REQUEST (400)

Returned when the request is malformed or missing required parameters.

**Common Triggers:**
- Missing required parameters
- Invalid JSON format
- Malformed request data
- Invalid parameter types

**Example Response:**
```json
{
  "error": "ERROR_BAD_REQUEST",
  "details": {
    "title": "Bad request.",
    "detail": "param is missing or the value is empty: required_param",
    "isRetryable": false,
    "additionalInfo": {},
    "buttons": [],
    "planChoices": []
  },
  "isExpected": true
}
```

**Request ID Header:**
Each request can include a unique `X-Request-ID` header for tracking purposes. Example:
```
X-Request-ID: 5c8d3cc9-f118-4a85-b761-54dcdcdb3c9b
```

## Implementation Details

### Three-Layer Error Handling

1. **Middleware Layer** (`BadRequestHandler`)
   - Catches Rack-level errors
   - Handles JSON parsing errors
   - First line of defense

2. **Controller Concern** (`ErrorHandler`)
   - Rescues common Rails exceptions
   - Provides consistent formatting
   - Used by all controllers

3. **Error Controller** (`ErrorsController`)
   - Handles application-level errors
   - Routes errors based on status code
   - Last resort handler

### Exception Mapping

The following exceptions are automatically mapped to bad request errors:

- `ActionController::ParameterMissing` - Missing required parameter
- `ActionController::BadRequest` - Generic bad request
- `ActiveRecord::RecordInvalid` - Invalid model data
- `ActionDispatch::Http::Parameters::ParseError` - JSON parsing error

## Testing Error Handling

### Using cURL

Test missing parameter:
```bash
curl -X POST http://localhost:3000/api/v1/example \
  -H "Content-Type: application/json" \
  -H "X-Request-ID: $(uuidgen)" \
  -d '{}'
```

Test invalid JSON:
```bash
curl -X POST http://localhost:3000/api/v1/example \
  -H "Content-Type: application/json" \
  -d '{"invalid": json}'
```

### Running Tests

```bash
# Run all tests
rails test

# Run specific test
rails test test/controllers/api/v1/example_controller_test.rb
```

## Customization

### Adding New Error Types

To handle additional error types, update the `ErrorHandler` concern:

```ruby
module ErrorHandler
  extend ActiveSupport::Concern

  included do
    rescue_from YourCustomException, with: :handle_custom_error
  end

  private

  def handle_custom_error(exception)
    # Your custom error handling logic
  end
end
```

### Modifying Error Response Format

The error response format is defined in multiple places:
- `ErrorHandler#handle_bad_request` for controller-level errors
- `BadRequestHandler#bad_request_response` for middleware-level errors
- `ErrorsController#show` for application-level errors

Update all three locations to maintain consistency.

## Best Practices

1. **Always include detailed error messages** - Help developers debug issues
2. **Use appropriate HTTP status codes** - Follow REST conventions
3. **Set isRetryable correctly** - Guide client retry logic
4. **Include request IDs** - Enable request tracing and debugging
5. **Test error scenarios** - Ensure error handling works as expected
