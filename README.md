first_app
=========

The first app for Ruby on Rails Tutorial

## Bad Request Error Handling

This Rails application implements comprehensive bad request error handling that returns consistent JSON error responses.

### Error Response Format

When a bad request error occurs (400 status), the API returns a JSON response in the following format:

```json
{
  "error": "ERROR_BAD_REQUEST",
  "details": {
    "title": "Bad request.",
    "detail": "Bad Request",
    "isRetryable": false,
    "additionalInfo": {},
    "buttons": [],
    "planChoices": []
  },
  "isExpected": true
}
```

### Implementation Components

1. **ErrorHandler Concern** (`app/controllers/concerns/error_handler.rb`)
   - Rescues common bad request exceptions
   - Provides consistent error response formatting

2. **BadRequestHandler Middleware** (`lib/bad_request_handler.rb`)
   - Catches bad request errors at the Rack level
   - Handles JSON parsing errors

3. **ErrorsController** (`app/controllers/errors_controller.rb`)
   - Handles application-level error responses
   - Formats errors according to status codes

4. **ApplicationController** (`app/controllers/application_controller.rb`)
   - Includes ErrorHandler concern
   - Base controller for all API controllers

### Usage Example

To test the error handling, try these endpoints:

```bash
# Missing required parameter - triggers bad request
curl -X POST http://localhost:3000/api/v1/example \
  -H "Content-Type: application/json" \
  -d '{}'

# Invalid JSON format
curl -X GET http://localhost:3000/api/v1/invalid_json
```

### Setup

1. Install dependencies:
   ```bash
   bundle install
   ```

2. Setup database:
   ```bash
   rails db:create db:migrate
   ```

3. Start the server:
   ```bash
   rails server
   ```

### Error Handling Features

- **Automatic Exception Rescue**: Common bad request exceptions are automatically caught
- **Consistent Format**: All error responses follow the same JSON structure
- **Middleware Protection**: Rack-level middleware catches errors before they reach the application
- **Custom Error Details**: Exception messages are included in the error response