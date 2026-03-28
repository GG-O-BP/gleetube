/// Opaque authentication credential.
/// Either an API key for public data or an OAuth2 bearer token for user data.
pub opaque type Auth {
  ApiKey(key: String)
  BearerToken(token: String)
}

/// Create an Auth from an API key string.
/// API keys are used for accessing public YouTube data.
pub fn api_key(key: String) -> Auth {
  ApiKey(key:)
}

/// Create an Auth from an OAuth2 bearer token string.
/// Bearer tokens are used for accessing user-specific data.
pub fn bearer_token(token: String) -> Auth {
  BearerToken(token:)
}

/// Apply authentication to query parameters.
/// Appends `key=<value>` for API keys; returns params unchanged for bearer tokens.
pub fn apply_to_query(
  auth: Auth,
  params: List(#(String, String)),
) -> List(#(String, String)) {
  case auth {
    ApiKey(key:) -> [#("key", key), ..params]
    BearerToken(_) -> params
  }
}

/// Apply authentication to HTTP headers.
/// Prepends `Authorization: Bearer <token>` for bearer tokens; returns headers unchanged for API keys.
pub fn apply_to_headers(
  auth: Auth,
  headers: List(#(String, String)),
) -> List(#(String, String)) {
  case auth {
    BearerToken(token:) -> [#("authorization", "Bearer " <> token), ..headers]
    ApiKey(_) -> headers
  }
}
