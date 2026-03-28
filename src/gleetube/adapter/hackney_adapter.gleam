/// Hackney HTTP transport adapter with proxy support.
///
/// ## Example
/// ```gleam
/// import gleetube/adapter/hackney_adapter
/// import gleetube/config
///
/// let opts =
///   hackney_adapter.new()
///   |> hackney_adapter.with_proxy("http://proxy.example.com:8080")
///
/// let my_config =
///   config.new(auth)
///   |> config.with_transport(
///     hackney_adapter.transport(opts),
///     hackney_adapter.transport_bits(opts),
///   )
/// ```
import gleam/bit_array
import gleam/bytes_tree.{type BytesTree}
import gleam/dynamic.{type Dynamic}
import gleam/http
import gleam/http/request.{type Request}
import gleam/http/response.{type Response, Response}
import gleam/list
import gleam/option.{type Option}
import gleam/result
import gleam/string
import gleam/uri
import gleetube/error.{type GleeTubeError}

/// Hackney adapter configuration options.
pub type HackneyOptions {
  HackneyOptions(
    proxy: Option(String),
    proxy_auth: Option(#(String, String)),
    connect_timeout: Option(Int),
    recv_timeout: Option(Int),
  )
}

/// Create default hackney options (no proxy, no timeout override).
pub fn new() -> HackneyOptions {
  HackneyOptions(
    proxy: option.None,
    proxy_auth: option.None,
    connect_timeout: option.None,
    recv_timeout: option.None,
  )
}

/// Set an HTTP/HTTPS proxy URL (e.g., "http://proxy:8080").
pub fn with_proxy(opts: HackneyOptions, proxy: String) -> HackneyOptions {
  HackneyOptions(..opts, proxy: option.Some(proxy))
}

/// Set proxy authentication credentials.
pub fn with_proxy_auth(
  opts: HackneyOptions,
  user: String,
  password: String,
) -> HackneyOptions {
  HackneyOptions(..opts, proxy_auth: option.Some(#(user, password)))
}

/// Set connection timeout in milliseconds.
pub fn with_connect_timeout(opts: HackneyOptions, ms: Int) -> HackneyOptions {
  HackneyOptions(..opts, connect_timeout: option.Some(ms))
}

/// Set receive timeout in milliseconds.
pub fn with_recv_timeout(opts: HackneyOptions, ms: Int) -> HackneyOptions {
  HackneyOptions(..opts, recv_timeout: option.Some(ms))
}

/// Build a string transport function from hackney options.
pub fn transport(
  opts: HackneyOptions,
) -> fn(Request(String), Int) -> Result(Response(String), GleeTubeError) {
  fn(req: Request(String), timeout_ms: Int) {
    let effective_opts = apply_timeout(opts, timeout_ms)
    send(req, effective_opts)
  }
}

/// Build a BitArray transport function from hackney options.
pub fn transport_bits(
  opts: HackneyOptions,
) -> fn(Request(BitArray), Int) -> Result(Response(BitArray), GleeTubeError) {
  fn(req: Request(BitArray), timeout_ms: Int) {
    let effective_opts = apply_timeout(opts, timeout_ms)
    send_bits(req, effective_opts)
  }
}

/// Send a string-body request via hackney with options.
pub fn send(
  req: Request(String),
  opts: HackneyOptions,
) -> Result(Response(String), GleeTubeError) {
  let method = http.method_to_string(req.method)
  let url = req |> request.to_uri |> uri.to_string
  let body = bytes_tree.from_string(req.body)

  use resp <- result.try(
    ffi_send(
      method,
      url,
      req.headers,
      body,
      opts.proxy,
      opts.proxy_auth,
      opts.connect_timeout,
      opts.recv_timeout,
    )
    |> result.map_error(map_error),
  )

  let resp = Response(..resp, headers: normalise_headers(resp.headers))

  case bit_array.to_string(resp.body) {
    Ok(body_str) -> Ok(Response(..resp, body: body_str))
    Error(_) -> Error(error.HttpError(message: "Invalid UTF-8 in response"))
  }
}

/// Send a BitArray-body request via hackney with options.
pub fn send_bits(
  req: Request(BitArray),
  opts: HackneyOptions,
) -> Result(Response(BitArray), GleeTubeError) {
  let method = http.method_to_string(req.method)
  let url = req |> request.to_uri |> uri.to_string
  let body = bytes_tree.from_bit_array(req.body)

  use resp <- result.try(
    ffi_send(
      method,
      url,
      req.headers,
      body,
      opts.proxy,
      opts.proxy_auth,
      opts.connect_timeout,
      opts.recv_timeout,
    )
    |> result.map_error(map_error),
  )

  Ok(Response(..resp, headers: normalise_headers(resp.headers)))
}

type HackneyError {
  HackneyInvalidUtf8
  HackneyOther(Dynamic)
}

@external(erlang, "gleetube_hackney_ffi", "send")
fn ffi_send(
  method: String,
  url: String,
  headers: List(http.Header),
  body: BytesTree,
  proxy: Option(String),
  proxy_auth: Option(#(String, String)),
  connect_timeout: Option(Int),
  recv_timeout: Option(Int),
) -> Result(Response(BitArray), HackneyError)

fn apply_timeout(opts: HackneyOptions, timeout_ms: Int) -> HackneyOptions {
  case opts.recv_timeout {
    option.None -> HackneyOptions(..opts, recv_timeout: option.Some(timeout_ms))
    _ -> opts
  }
}

fn normalise_headers(headers: List(http.Header)) -> List(http.Header) {
  list.map(headers, fn(h) { #(string.lowercase(h.0), h.1) })
}

fn map_error(err: HackneyError) -> GleeTubeError {
  case err {
    HackneyInvalidUtf8 -> error.HttpError(message: "Invalid UTF-8 in response")
    HackneyOther(_) -> error.HttpError(message: "HTTP request failed")
  }
}
