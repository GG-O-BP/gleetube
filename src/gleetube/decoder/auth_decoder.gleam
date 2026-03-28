import gleam/dynamic/decode
import gleam/option
import gleetube/model/auth.{type AccessToken, type UserProfile}

/// Decoder for an OAuth2 AccessToken response.
pub fn access_token_decoder() -> decode.Decoder(AccessToken) {
  use access_token <- decode.field("access_token", decode.string)
  use token_type <- decode.optional_field(
    "token_type",
    option.None,
    decode.optional(decode.string),
  )
  use expires_in <- decode.optional_field(
    "expires_in",
    option.None,
    decode.optional(decode.int),
  )
  use refresh_token <- decode.optional_field(
    "refresh_token",
    option.None,
    decode.optional(decode.string),
  )
  use scope <- decode.optional_field(
    "scope",
    option.None,
    decode.optional(decode.string),
  )
  decode.success(auth.AccessToken(
    access_token:,
    token_type:,
    expires_in:,
    refresh_token:,
    scope:,
  ))
}

/// Decoder for a Google UserProfile response.
pub fn user_profile_decoder() -> decode.Decoder(UserProfile) {
  use id <- decode.optional_field(
    "id",
    option.None,
    decode.optional(decode.string),
  )
  use name <- decode.optional_field(
    "name",
    option.None,
    decode.optional(decode.string),
  )
  use given_name <- decode.optional_field(
    "given_name",
    option.None,
    decode.optional(decode.string),
  )
  use family_name <- decode.optional_field(
    "family_name",
    option.None,
    decode.optional(decode.string),
  )
  use picture <- decode.optional_field(
    "picture",
    option.None,
    decode.optional(decode.string),
  )
  use locale <- decode.optional_field(
    "locale",
    option.None,
    decode.optional(decode.string),
  )
  decode.success(auth.UserProfile(
    id:,
    name:,
    given_name:,
    family_name:,
    picture:,
    locale:,
  ))
}
