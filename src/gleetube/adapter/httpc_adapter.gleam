/// Default HTTP transport using gleam_httpc (Erlang's built-in httpc).
/// This is the default adapter used when no custom transport is specified.
import gleam/bit_array
import gleam/http/request
import gleam/http/response
import gleam/httpc
import gleam/result
import gleetube/error.{type GleeTubeError}

/// Send an HTTP request with the given timeout.
pub fn send(
  req: request.Request(String),
  timeout_ms: Int,
) -> Result(response.Response(String), GleeTubeError) {
  httpc.configure()
  |> httpc.timeout(timeout_ms)
  |> httpc.dispatch(req)
  |> result.map_error(map_error)
}

/// Send an HTTP request with a BitArray body and return a BitArray response.
pub fn send_bits(
  req: request.Request(BitArray),
  timeout_ms: Int,
) -> Result(response.Response(BitArray), GleeTubeError) {
  httpc.configure()
  |> httpc.timeout(timeout_ms)
  |> httpc.dispatch_bits(req)
  |> result.map_error(map_error)
}

/// Convert BitArray response to String response.
pub fn bits_to_string_response(
  resp: response.Response(BitArray),
) -> response.Response(String) {
  response.Response(
    status: resp.status,
    headers: resp.headers,
    body: bit_array.to_string(resp.body) |> result.unwrap(""),
  )
}

fn map_error(err: httpc.HttpError) -> GleeTubeError {
  case err {
    httpc.InvalidUtf8Response ->
      error.HttpError(message: "Invalid UTF-8 in response")
    httpc.FailedToConnect(_, _) -> error.HttpError(message: "Failed to connect")
    httpc.ResponseTimeout -> error.HttpError(message: "Response timeout")
  }
}
