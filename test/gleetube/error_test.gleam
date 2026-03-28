import gleam/option
import gleetube/error

pub fn decode_api_error_valid_json_test() {
  let body =
    "{\"error\":{\"code\":403,\"message\":\"Forbidden\",\"errors\":[{\"domain\":\"youtube.quota\",\"reason\":\"quotaExceeded\",\"message\":\"Quota exceeded\"}]}}"
  let err = error.decode_api_error(403, body)
  let assert error.ApiError(status: 403, message: "Forbidden", errors: [detail]) =
    err
  let assert True = detail.domain == "youtube.quota"
  let assert True = detail.reason == "quotaExceeded"
  let assert True = detail.message == "Quota exceeded"
  let assert True = detail.location_type == option.None
  let assert True = detail.location == option.None
}

pub fn decode_api_error_with_location_test() {
  let body =
    "{\"error\":{\"code\":400,\"message\":\"Bad Request\",\"errors\":[{\"domain\":\"youtube.parameter\",\"reason\":\"invalidValue\",\"message\":\"Invalid value\",\"locationType\":\"parameter\",\"location\":\"id\"}]}}"
  let err = error.decode_api_error(400, body)
  let assert error.ApiError(
    status: 400,
    message: "Bad Request",
    errors: [detail],
  ) = err
  let assert True = detail.location_type == option.Some("parameter")
  let assert True = detail.location == option.Some("id")
}

pub fn decode_api_error_malformed_json_test() {
  let body = "not json at all"
  let err = error.decode_api_error(500, body)
  let assert error.ApiError(status: 500, message: "not json at all", errors: []) =
    err
}

pub fn decode_api_error_wrong_structure_test() {
  let body = "{\"something\":\"else\"}"
  let err = error.decode_api_error(404, body)
  let assert error.ApiError(status: 404, message: _, errors: []) = err
}
