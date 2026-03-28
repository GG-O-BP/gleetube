import gleam/bit_array
import gleam/dynamic/decode
import gleam/http
import gleam/http/request
import gleam/http/response
import gleam/int
import gleam/json
import gleam/list
import gleam/result
import gleetube/adapter/httpc_adapter
import gleetube/auth
import gleetube/config.{type Config}
import gleetube/error.{type GleeTubeError}

/// YouTube upload API base URL (different from regular API).
pub const upload_base_url = "https://www.googleapis.com/upload/youtube/v3"

/// Opaque HTTP client wrapping configuration.
pub opaque type Client {
  Client(config: Config)
}

/// Create a new Client from a Config.
pub fn new(config: Config) -> Client {
  Client(config:)
}

/// Get the configuration from a client.
pub fn config(client: Client) -> Config {
  client.config
}

/// Execute a GET request against the YouTube API.
pub fn get(
  client: Client,
  path: String,
  query_params: List(#(String, String)),
  decoder: decode.Decoder(a),
) -> Result(a, GleeTubeError) {
  let config = client.config
  let url = config.base_url <> "/" <> path
  let params = auth.apply_to_query(config.auth, query_params)

  use req <- result.try(build_request(url))

  let req =
    req
    |> request.set_query(params)
    |> request.set_method(http.Get)
    |> apply_headers(config)

  use resp <- result.try(config.transport(req, config.timeout_ms))
  decode_response(resp, decoder)
}

/// Execute a POST request against the YouTube API.
pub fn post(
  client: Client,
  path: String,
  query_params: List(#(String, String)),
  body: json.Json,
  decoder: decode.Decoder(a),
) -> Result(a, GleeTubeError) {
  let config = client.config
  let url = config.base_url <> "/" <> path
  let params = auth.apply_to_query(config.auth, query_params)

  use req <- result.try(build_request(url))

  let req =
    req
    |> request.set_query(params)
    |> request.set_method(http.Post)
    |> request.set_body(json.to_string(body))
    |> request.set_header("content-type", "application/json")
    |> apply_headers(config)

  use resp <- result.try(config.transport(req, config.timeout_ms))
  decode_response(resp, decoder)
}

/// Execute a PUT request against the YouTube API.
pub fn put(
  client: Client,
  path: String,
  query_params: List(#(String, String)),
  body: json.Json,
  decoder: decode.Decoder(a),
) -> Result(a, GleeTubeError) {
  let config = client.config
  let url = config.base_url <> "/" <> path
  let params = auth.apply_to_query(config.auth, query_params)

  use req <- result.try(build_request(url))

  let req =
    req
    |> request.set_query(params)
    |> request.set_method(http.Put)
    |> request.set_body(json.to_string(body))
    |> request.set_header("content-type", "application/json")
    |> apply_headers(config)

  use resp <- result.try(config.transport(req, config.timeout_ms))
  decode_response(resp, decoder)
}

/// Execute a POST request with raw body (for media uploads).
pub fn post_raw(
  client: Client,
  path: String,
  query_params: List(#(String, String)),
  body: String,
  content_type: String,
  decoder: decode.Decoder(a),
) -> Result(a, GleeTubeError) {
  let config = client.config
  let url = config.base_url <> "/" <> path
  let params = auth.apply_to_query(config.auth, query_params)

  use req <- result.try(build_request(url))

  let req =
    req
    |> request.set_query(params)
    |> request.set_method(http.Post)
    |> request.set_body(body)
    |> request.set_header("content-type", content_type)
    |> apply_headers(config)

  use resp <- result.try(config.transport(req, config.timeout_ms))
  decode_response(resp, decoder)
}

/// Execute a POST request with raw body, no JSON response.
pub fn post_raw_no_content(
  client: Client,
  path: String,
  query_params: List(#(String, String)),
  body: String,
  content_type: String,
) -> Result(Nil, GleeTubeError) {
  let config = client.config
  let url = config.base_url <> "/" <> path
  let params = auth.apply_to_query(config.auth, query_params)

  use req <- result.try(build_request(url))

  let req =
    req
    |> request.set_query(params)
    |> request.set_method(http.Post)
    |> request.set_body(body)
    |> request.set_header("content-type", content_type)
    |> apply_headers(config)

  use resp <- result.try(config.transport(req, config.timeout_ms))
  check_status(resp)
}

/// Execute a POST request without response body (returns Nil on success).
pub fn post_no_content(
  client: Client,
  path: String,
  query_params: List(#(String, String)),
  body: json.Json,
) -> Result(Nil, GleeTubeError) {
  let config = client.config
  let url = config.base_url <> "/" <> path
  let params = auth.apply_to_query(config.auth, query_params)

  use req <- result.try(build_request(url))

  let req =
    req
    |> request.set_query(params)
    |> request.set_method(http.Post)
    |> request.set_body(json.to_string(body))
    |> request.set_header("content-type", "application/json")
    |> apply_headers(config)

  use resp <- result.try(config.transport(req, config.timeout_ms))
  check_status(resp)
}

/// Execute a GET request that returns raw response body (for downloads).
pub fn get_raw(
  client: Client,
  path: String,
  query_params: List(#(String, String)),
) -> Result(String, GleeTubeError) {
  let config = client.config
  let url = config.base_url <> "/" <> path
  let params = auth.apply_to_query(config.auth, query_params)

  use req <- result.try(build_request(url))

  let req =
    req
    |> request.set_query(params)
    |> request.set_method(http.Get)
    |> apply_headers(config)

  use resp <- result.try(config.transport(req, config.timeout_ms))

  case resp.status >= 400 {
    True -> Error(error.decode_api_error(resp.status, resp.body))
    False -> Ok(resp.body)
  }
}

/// Execute a DELETE request against the YouTube API.
pub fn delete(
  client: Client,
  path: String,
  query_params: List(#(String, String)),
) -> Result(Nil, GleeTubeError) {
  let config = client.config
  let url = config.base_url <> "/" <> path
  let params = auth.apply_to_query(config.auth, query_params)

  use req <- result.try(build_request(url))

  let req =
    req
    |> request.set_query(params)
    |> request.set_method(http.Delete)
    |> apply_headers(config)

  use resp <- result.try(config.transport(req, config.timeout_ms))
  check_status(resp)
}

/// Initiate a resumable upload session. Returns the resumable URI.
pub fn post_upload_init(
  client: Client,
  path: String,
  query_params: List(#(String, String)),
  metadata: json.Json,
  media_type: String,
  media_size: Int,
) -> Result(String, GleeTubeError) {
  let config = client.config
  let url = upload_base_url <> "/" <> path
  let params =
    auth.apply_to_query(config.auth, [
      #("uploadType", "resumable"),
      ..query_params
    ])

  use req <- result.try(build_request(url))

  let req =
    req
    |> request.set_query(params)
    |> request.set_method(http.Post)
    |> request.set_body(json.to_string(metadata))
    |> request.set_header("content-type", "application/json")
    |> request.set_header("x-upload-content-type", media_type)
    |> request.set_header("x-upload-content-length", int.to_string(media_size))
    |> apply_headers(config)

  use resp <- result.try(config.transport(req, config.timeout_ms))

  case resp.status >= 400 {
    True -> Error(error.decode_api_error(resp.status, resp.body))
    False ->
      case response.get_header(resp, "location") {
        Ok(uri) -> Ok(uri)
        Error(_) ->
          Error(error.HttpError(
            message: "No Location header in upload init response",
          ))
      }
  }
}

/// Upload a chunk of data to a resumable upload URI.
pub fn put_chunk(
  client: Client,
  uri: String,
  chunk: BitArray,
  offset: Int,
  total: Int,
  content_type: String,
) -> Result(response.Response(String), GleeTubeError) {
  let config = client.config
  let chunk_size = bit_array.byte_size(chunk)
  let end = offset + chunk_size - 1
  let content_range =
    "bytes "
    <> int.to_string(offset)
    <> "-"
    <> int.to_string(end)
    <> "/"
    <> int.to_string(total)

  use req <- result.try(
    request.to(uri)
    |> result.map_error(fn(_) { error.HttpError(message: "Invalid upload URI") }),
  )

  let req =
    req
    |> request.set_method(http.Put)
    |> request.set_body(chunk)
    |> request.set_header("content-type", content_type)
    |> request.set_header("content-length", int.to_string(chunk_size))
    |> request.set_header("content-range", content_range)
    |> apply_headers_bits(config)

  use resp <- result.try(config.transport_bits(req, config.timeout_ms))
  Ok(httpc_adapter.bits_to_string_response(resp))
}

// --- Private helpers ---

fn build_request(url: String) -> Result(request.Request(String), GleeTubeError) {
  request.to(url)
  |> result.map_error(fn(_) { error.HttpError(message: "Invalid URL: " <> url) })
}

fn apply_headers(
  req: request.Request(String),
  config: config.Config,
) -> request.Request(String) {
  let auth_headers = auth.apply_to_headers(config.auth, [])
  let all_headers = list.append(auth_headers, config.headers)
  list.fold(all_headers, req, fn(r, header) {
    request.set_header(r, header.0, header.1)
  })
}

fn apply_headers_bits(
  req: request.Request(BitArray),
  config: config.Config,
) -> request.Request(BitArray) {
  let auth_headers = auth.apply_to_headers(config.auth, [])
  let all_headers = list.append(auth_headers, config.headers)
  list.fold(all_headers, req, fn(r, header) {
    request.set_header(r, header.0, header.1)
  })
}

fn decode_response(
  resp: response.Response(String),
  decoder: decode.Decoder(a),
) -> Result(a, GleeTubeError) {
  case resp.status >= 400 {
    True -> Error(error.decode_api_error(resp.status, resp.body))
    False ->
      json.parse(resp.body, decoder)
      |> result.map_error(map_json_error)
  }
}

fn check_status(resp: response.Response(String)) -> Result(Nil, GleeTubeError) {
  case resp.status >= 400 {
    True -> Error(error.decode_api_error(resp.status, resp.body))
    False -> Ok(Nil)
  }
}

fn map_json_error(err: json.DecodeError) -> GleeTubeError {
  case err {
    json.UnexpectedEndOfInput ->
      error.DecodeError(message: "Unexpected end of JSON input")
    json.UnexpectedByte(b) ->
      error.DecodeError(message: "Unexpected byte in JSON: " <> b)
    json.UnexpectedSequence(s) ->
      error.DecodeError(message: "Unexpected sequence in JSON: " <> s)
    json.UnableToDecode(_) ->
      error.DecodeError(message: "Unable to decode JSON response")
  }
}
