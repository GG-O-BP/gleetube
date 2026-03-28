import gleam/dynamic/decode
import gleam/json
import gleam/option.{Some}
import gleetube/decoder/auth_decoder

pub fn decode_client_secrets_web_format_test() {
  let body =
    "{\"web\":{\"client_id\":\"123.apps.googleusercontent.com\",\"client_secret\":\"secret123\",\"redirect_uris\":[\"http://localhost:8080/callback\"]}}"
  let assert Ok(True) = json.parse(body, test_web_decoder())
}

pub fn decode_access_token_with_scope_test() {
  let body =
    "{\"access_token\":\"ya29.test\",\"token_type\":\"Bearer\",\"expires_in\":3600,\"scope\":\"https://www.googleapis.com/auth/youtube\"}"
  let assert Ok(token) = json.parse(body, auth_decoder.access_token_decoder())
  let assert True = token.access_token == "ya29.test"
  let assert Some(scope) = token.scope
  let assert True = scope == "https://www.googleapis.com/auth/youtube"
}

fn test_web_decoder() -> decode.Decoder(Bool) {
  use _id <- decode.subfield(["web", "client_id"], decode.string)
  decode.success(True)
}
