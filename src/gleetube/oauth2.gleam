import gleam/dynamic/decode
import gleam/http
import gleam/http/request
import gleam/httpc
import gleam/json
import gleam/option.{type Option}
import gleam/result
import gleam/string
import gleam/uri
import gleetube/decoder/auth_decoder
import gleetube/error.{type GleeTubeError}
import gleetube/model/auth.{type AccessToken, type UserProfile}

const authorize_endpoint = "https://accounts.google.com/o/oauth2/v2/auth"

const token_endpoint = "https://oauth2.googleapis.com/token"

const revoke_endpoint = "https://oauth2.googleapis.com/revoke"

const userinfo_endpoint = "https://www.googleapis.com/oauth2/v2/userinfo"

/// Default YouTube API scopes.
pub const youtube_scope = "https://www.googleapis.com/auth/youtube"

pub const youtube_readonly_scope = "https://www.googleapis.com/auth/youtube.readonly"

pub const youtube_upload_scope = "https://www.googleapis.com/auth/youtube.upload"

pub const youtube_force_ssl_scope = "https://www.googleapis.com/auth/youtube.force-ssl"

/// OAuth2 configuration for Google/YouTube authentication.
pub type OAuthConfig {
  OAuthConfig(
    client_id: String,
    client_secret: String,
    redirect_uri: String,
    scopes: List(String),
  )
}

/// OAuth2 prompt type.
pub type Prompt {
  PromptNone
  Consent
  SelectAccount
}

/// Create a new OAuth2 config.
pub fn new(
  client_id client_id: String,
  client_secret client_secret: String,
  redirect_uri redirect_uri: String,
) -> OAuthConfig {
  OAuthConfig(client_id:, client_secret:, redirect_uri:, scopes: [
    youtube_readonly_scope,
  ])
}

/// Set the scopes for OAuth2 authorization.
pub fn with_scopes(config: OAuthConfig, scopes: List(String)) -> OAuthConfig {
  OAuthConfig(..config, scopes:)
}

/// Build the Google OAuth2 authorization URL.
/// Users should be redirected to this URL to begin the OAuth flow.
pub fn authorize_url(
  config: OAuthConfig,
  access_type access_type: Option(String),
  state state: Option(String),
  login_hint login_hint: Option(String),
  prompt prompt: Option(Prompt),
) -> String {
  let scope_string = join_scopes(config.scopes)
  let base_params = [
    #("client_id", config.client_id),
    #("redirect_uri", config.redirect_uri),
    #("response_type", "code"),
    #("scope", scope_string),
  ]
  let params =
    base_params
    |> append_optional("access_type", access_type)
    |> append_optional("state", state)
    |> append_optional("login_hint", login_hint)
    |> append_optional_prompt(prompt)

  authorize_endpoint <> "?" <> uri.query_to_string(params)
}

/// Exchange an authorization code for an access token.
pub fn exchange_code(
  config: OAuthConfig,
  code code: String,
) -> Result(AccessToken, GleeTubeError) {
  let body =
    uri.query_to_string([
      #("client_id", config.client_id),
      #("client_secret", config.client_secret),
      #("code", code),
      #("grant_type", "authorization_code"),
      #("redirect_uri", config.redirect_uri),
    ])

  post_form(token_endpoint, body, auth_decoder.access_token_decoder())
}

/// Refresh an expired access token using a refresh token.
pub fn refresh_token(
  config: OAuthConfig,
  refresh_token refresh_token: String,
) -> Result(AccessToken, GleeTubeError) {
  let body =
    uri.query_to_string([
      #("client_id", config.client_id),
      #("client_secret", config.client_secret),
      #("refresh_token", refresh_token),
      #("grant_type", "refresh_token"),
    ])

  post_form(token_endpoint, body, auth_decoder.access_token_decoder())
}

/// Revoke an access or refresh token.
pub fn revoke_token(token token: String) -> Result(Nil, GleeTubeError) {
  let body = uri.query_to_string([#("token", token)])

  use req <- result.try(
    request.to(revoke_endpoint)
    |> result.map_error(fn(_) { error.HttpError(message: "Invalid revoke URL") }),
  )

  let req =
    req
    |> request.set_method(http.Post)
    |> request.set_body(body)
    |> request.set_header("content-type", "application/x-www-form-urlencoded")

  use resp <- result.try(
    httpc.send(req)
    |> result.map_error(fn(_) {
      error.HttpError(message: "Failed to revoke token")
    }),
  )

  case resp.status >= 400 {
    True -> Error(error.AuthError(message: "Token revocation failed"))
    False -> Ok(Nil)
  }
}

/// Get the authenticated user's profile.
pub fn get_profile(
  access_token access_token: String,
) -> Result(UserProfile, GleeTubeError) {
  use req <- result.try(
    request.to(userinfo_endpoint)
    |> result.map_error(fn(_) {
      error.HttpError(message: "Invalid userinfo URL")
    }),
  )

  let req =
    req
    |> request.set_method(http.Get)
    |> request.set_header("authorization", "Bearer " <> access_token)

  use resp <- result.try(
    httpc.send(req)
    |> result.map_error(fn(_) {
      error.HttpError(message: "Failed to fetch profile")
    }),
  )

  case resp.status >= 400 {
    True -> Error(error.AuthError(message: "Failed to get user profile"))
    False ->
      json.parse(resp.body, auth_decoder.user_profile_decoder())
      |> result.map_error(fn(_) {
        error.DecodeError(message: "Failed to decode user profile")
      })
  }
}

fn post_form(
  url: String,
  body: String,
  decoder: decode.Decoder(a),
) -> Result(a, GleeTubeError) {
  use req <- result.try(
    request.to(url)
    |> result.map_error(fn(_) {
      error.HttpError(message: "Invalid URL: " <> url)
    }),
  )

  let req =
    req
    |> request.set_method(http.Post)
    |> request.set_body(body)
    |> request.set_header("content-type", "application/x-www-form-urlencoded")

  use resp <- result.try(
    httpc.send(req)
    |> result.map_error(fn(_) {
      error.HttpError(message: "HTTP request failed")
    }),
  )

  case resp.status >= 400 {
    True -> Error(error.AuthError(message: resp.body))
    False ->
      json.parse(resp.body, decoder)
      |> result.map_error(fn(_) {
        error.DecodeError(message: "Failed to decode token response")
      })
  }
}

fn join_scopes(scopes: List(String)) -> String {
  string.join(scopes, " ")
}

fn append_optional(
  params: List(#(String, String)),
  key: String,
  value: Option(String),
) -> List(#(String, String)) {
  case value {
    option.Some(v) -> [#(key, v), ..params]
    option.None -> params
  }
}

fn append_optional_prompt(
  params: List(#(String, String)),
  prompt: Option(Prompt),
) -> List(#(String, String)) {
  case prompt {
    option.Some(PromptNone) -> [#("prompt", "none"), ..params]
    option.Some(Consent) -> [#("prompt", "consent"), ..params]
    option.Some(SelectAccount) -> [#("prompt", "select_account"), ..params]
    option.None -> params
  }
}
