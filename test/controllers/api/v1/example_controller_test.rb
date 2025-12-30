require "test_helper"

class Api::V1::ExampleControllerTest < ActionDispatch::IntegrationTest
  test "should return bad request error when required param is missing" do
    post api_v1_example_url, params: {}, as: :json
    
    assert_response :bad_request
    
    json_response = JSON.parse(response.body)
    assert_equal "ERROR_BAD_REQUEST", json_response["error"]
    assert_equal "Bad request.", json_response["details"]["title"]
    assert_equal false, json_response["details"]["isRetryable"]
    assert_equal true, json_response["isExpected"]
  end

  test "should succeed when required param is provided" do
    post api_v1_example_url, params: { required_param: "test_value" }, as: :json
    
    assert_response :created
    
    json_response = JSON.parse(response.body)
    assert_equal true, json_response["success"]
    assert_equal "test_value", json_response["data"]["received"]
  end

  test "should return bad request error for invalid json endpoint" do
    get api_v1_invalid_json_url, as: :json
    
    assert_response :bad_request
    
    json_response = JSON.parse(response.body)
    assert_equal "ERROR_BAD_REQUEST", json_response["error"]
    assert_equal true, json_response["isExpected"]
  end
end
