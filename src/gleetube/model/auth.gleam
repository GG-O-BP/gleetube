import gleam/option.{type Option}

/// OAuth2 access token response from Google.
pub type AccessToken {
  AccessToken(
    access_token: String,
    token_type: Option(String),
    expires_in: Option(Int),
    refresh_token: Option(String),
    scope: Option(String),
  )
}

/// Authenticated user profile from Google OAuth2.
pub type UserProfile {
  UserProfile(
    id: Option(String),
    name: Option(String),
    given_name: Option(String),
    family_name: Option(String),
    picture: Option(String),
    locale: Option(String),
  )
}
