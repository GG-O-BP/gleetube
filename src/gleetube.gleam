import gleam/result
import gleetube/auth
import gleetube/client.{type Client}
import gleetube/config.{type Config}
import gleetube/error.{type GleeTubeError}
import gleetube/oauth2.{type OAuthConfig}

/// Create a new GleeTube client with an API key.
/// This is the simplest way to get started for public data access.
///
/// ## Example
/// ```gleam
/// let client = gleetube.new("YOUR_API_KEY")
/// ```
pub fn new(api_key: String) -> Client {
  auth.api_key(api_key)
  |> config.new()
  |> client.new()
}

/// Create a new GleeTube client with an OAuth2 bearer token.
/// Use this for accessing user-specific data.
pub fn new_with_token(token: String) -> Client {
  auth.bearer_token(token)
  |> config.new()
  |> client.new()
}

/// Create a new GleeTube client from a custom Config.
/// Use this when you need custom configuration (timeout, base URL, etc.).
///
/// ## Example
/// ```gleam
/// let client =
///   auth.api_key("YOUR_KEY")
///   |> config.new()
///   |> config.with_timeout(10_000)
///   |> gleetube.new_with_config()
/// ```
pub fn new_with_config(config: Config) -> Client {
  client.new(config)
}

/// Create a new GleeTube client by exchanging an OAuth2 authorization code.
/// This handles the full token exchange and returns a ready-to-use client.
///
/// ## Example
/// ```gleam
/// let oauth_config = oauth2.new(
///   client_id: "YOUR_CLIENT_ID",
///   client_secret: "YOUR_CLIENT_SECRET",
///   redirect_uri: "http://localhost:8080/callback",
/// )
/// use client <- result.try(gleetube.new_with_oauth(oauth_config, code: "AUTH_CODE"))
/// ```
pub fn new_with_oauth(
  oauth_config: OAuthConfig,
  code code: String,
) -> Result(Client, GleeTubeError) {
  use token <- result.try(oauth2.exchange_code(oauth_config, code:))
  Ok(new_with_token(token.access_token))
}
