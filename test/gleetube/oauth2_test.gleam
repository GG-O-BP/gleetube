import gleam/json
import gleam/option.{None, Some}
import gleam/string
import gleetube/decoder/auth_decoder
import gleetube/oauth2

pub fn authorize_url_test() {
  let config =
    oauth2.new(
      client_id: "test_client_id",
      client_secret: "secret",
      redirect_uri: "http://localhost:8080/callback",
    )
  let url =
    oauth2.authorize_url(
      config,
      access_type: Some("offline"),
      state: Some("xyz"),
      login_hint: None,
      prompt: None,
    )
  let assert True = string.contains(url, "accounts.google.com")
  let assert True = string.contains(url, "client_id=test_client_id")
  let assert True = string.contains(url, "response_type=code")
  let assert True = string.contains(url, "access_type=offline")
  let assert True = string.contains(url, "state=xyz")
}

pub fn authorize_url_with_prompt_test() {
  let config =
    oauth2.new(
      client_id: "cid",
      client_secret: "secret",
      redirect_uri: "http://localhost/cb",
    )
    |> oauth2.with_scopes([oauth2.youtube_scope])
  let url =
    oauth2.authorize_url(
      config,
      access_type: None,
      state: None,
      login_hint: None,
      prompt: Some(oauth2.Consent),
    )
  let assert True = string.contains(url, "prompt=consent")
  let assert True = string.contains(url, "googleapis.com%2Fauth%2Fyoutube")
}

pub fn decode_access_token_test() {
  let body =
    "{\"access_token\":\"ya29.xxx\",\"token_type\":\"Bearer\",\"expires_in\":3600,\"refresh_token\":\"1//0xxx\",\"scope\":\"https://www.googleapis.com/auth/youtube\"}"
  let assert Ok(token) = json.parse(body, auth_decoder.access_token_decoder())
  let assert True = token.access_token == "ya29.xxx"
  let assert Some("Bearer") = token.token_type
  let assert Some(3600) = token.expires_in
  let assert Some("1//0xxx") = token.refresh_token
}

pub fn decode_user_profile_test() {
  let body =
    "{\"id\":\"12345\",\"name\":\"Test User\",\"given_name\":\"Test\",\"family_name\":\"User\",\"picture\":\"https://example.com/photo.jpg\",\"locale\":\"en\"}"
  let assert Ok(profile) = json.parse(body, auth_decoder.user_profile_decoder())
  let assert Some("12345") = profile.id
  let assert Some("Test User") = profile.name
  let assert Some("Test") = profile.given_name
  let assert Some("en") = profile.locale
}
