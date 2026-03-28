import gleam/dynamic/decode
import gleam/json
import gleam/option.{type Option}

/// Detail from an individual YouTube API error entry.
pub type ApiErrorDetail {
  ApiErrorDetail(
    domain: String,
    reason: String,
    message: String,
    location_type: Option(String),
    location: Option(String),
  )
}

/// All possible errors from GleeTube operations.
pub type GleeTubeError {
  /// YouTube API returned an error response (4xx/5xx).
  ApiError(status: Int, message: String, errors: List(ApiErrorDetail))
  /// HTTP transport failure (connection refused, timeout, TLS error).
  HttpError(message: String)
  /// Authentication or authorization issue.
  AuthError(message: String)
  /// JSON decode failure.
  DecodeError(message: String)
  /// Required parameter missing at runtime.
  MissingParamsError(message: String)
}

/// Parse a YouTube API error response body into an ApiError.
/// Always succeeds — falls back to raw body as message if JSON parsing fails.
pub fn decode_api_error(status: Int, body: String) -> GleeTubeError {
  case json.parse(body, api_error_response_decoder()) {
    Ok(#(message, errors)) -> ApiError(status:, message:, errors:)
    Error(_) -> ApiError(status:, message: body, errors: [])
  }
}

fn api_error_response_decoder() -> decode.Decoder(
  #(String, List(ApiErrorDetail)),
) {
  use message <- decode.subfield(["error", "message"], decode.string)
  use errors <- decode.subfield(
    ["error", "errors"],
    decode.list(api_error_detail_decoder()),
  )
  decode.success(#(message, errors))
}

fn api_error_detail_decoder() -> decode.Decoder(ApiErrorDetail) {
  use domain <- decode.field("domain", decode.string)
  use reason <- decode.field("reason", decode.string)
  use message <- decode.field("message", decode.string)
  use location_type <- decode.optional_field(
    "locationType",
    option.None,
    decode.optional(decode.string),
  )
  use location <- decode.optional_field(
    "location",
    option.None,
    decode.optional(decode.string),
  )
  decode.success(ApiErrorDetail(
    domain:,
    reason:,
    message:,
    location_type:,
    location:,
  ))
}
