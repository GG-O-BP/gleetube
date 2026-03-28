import gleam/http/request
import gleam/http/response
import gleetube/adapter/httpc_adapter
import gleetube/auth.{type Auth}
import gleetube/error.{type GleeTubeError}

/// Default YouTube Data API v3 base URL.
pub const default_base_url = "https://www.googleapis.com/youtube/v3"

/// Default request timeout in milliseconds (30 seconds).
pub const default_timeout_ms = 30_000

/// HTTP transport function for string-body requests.
pub type Transport =
  fn(request.Request(String), Int) ->
    Result(response.Response(String), GleeTubeError)

/// HTTP transport function for binary-body requests (used by resumable uploads).
pub type TransportBits =
  fn(request.Request(BitArray), Int) ->
    Result(response.Response(BitArray), GleeTubeError)

/// Client configuration.
/// Not opaque — allows record update syntax for easy customization.
pub type Config {
  Config(
    auth: Auth,
    base_url: String,
    timeout_ms: Int,
    headers: List(#(String, String)),
    transport: Transport,
    transport_bits: TransportBits,
  )
}

/// Create a Config with default settings for the given auth.
/// Uses gleam_httpc as the default HTTP transport.
pub fn new(auth: Auth) -> Config {
  Config(
    auth:,
    base_url: default_base_url,
    timeout_ms: default_timeout_ms,
    headers: [],
    transport: httpc_adapter.send,
    transport_bits: httpc_adapter.send_bits,
  )
}

/// Set a custom base URL (useful for testing with a mock server).
pub fn with_base_url(config: Config, base_url: String) -> Config {
  Config(..config, base_url:)
}

/// Set a custom timeout in milliseconds.
pub fn with_timeout(config: Config, timeout_ms: Int) -> Config {
  Config(..config, timeout_ms:)
}

/// Set custom HTTP headers to include with every request.
pub fn with_headers(config: Config, headers: List(#(String, String))) -> Config {
  Config(..config, headers:)
}

/// Set a custom HTTP transport (e.g., hackney adapter for proxy support).
///
/// ## Example
/// ```gleam
/// import gleetube/adapter/hackney_adapter
///
/// let opts = hackney_adapter.new() |> hackney_adapter.with_proxy("http://proxy:8080")
/// let config =
///   config.new(auth)
///   |> config.with_transport(
///     hackney_adapter.transport(opts),
///     hackney_adapter.transport_bits(opts),
///   )
/// ```
pub fn with_transport(
  config: Config,
  transport: Transport,
  transport_bits: TransportBits,
) -> Config {
  Config(..config, transport:, transport_bits:)
}
