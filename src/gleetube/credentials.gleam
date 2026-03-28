import gleam/bit_array
import gleam/dynamic/decode
import gleam/json
import gleam/option
import gleam/result
import gleetube/error.{type GleeTubeError}
import gleetube/oauth2.{type OAuthConfig}

/// Load OAuth2 credentials from a Google client_secret.json file.
/// Supports both "web" and "installed" application types.
pub fn from_client_secrets_file(
  path: String,
) -> Result(OAuthConfig, GleeTubeError) {
  use content <- result.try(
    read_file(path)
    |> result.map_error(fn(_) {
      error.AuthError(message: "Failed to read client secrets file: " <> path)
    }),
  )

  use #(client_id, client_secret, redirect_uri) <- result.try(
    json.parse(content, client_secrets_decoder())
    |> result.map_error(fn(_) {
      error.DecodeError(message: "Failed to parse client secrets JSON")
    }),
  )

  Ok(oauth2.new(
    client_id:,
    client_secret:,
    redirect_uri: option.unwrap(redirect_uri, "http://localhost"),
  ))
}

fn client_secrets_decoder() -> decode.Decoder(
  #(String, String, option.Option(String)),
) {
  decode.one_of(app_type_decoder("web"), [app_type_decoder("installed")])
}

fn app_type_decoder(
  key: String,
) -> decode.Decoder(#(String, String, option.Option(String))) {
  use client_id <- decode.subfield([key, "client_id"], decode.string)
  use client_secret <- decode.subfield([key, "client_secret"], decode.string)
  decode.success(#(client_id, client_secret, option.None))
}

@external(erlang, "file", "read_file")
fn erlang_read_file(path: String) -> Result(BitArray, dynamic)

fn read_file(path: String) -> Result(String, Nil) {
  case erlang_read_file(path) {
    Ok(bits) -> bit_array.to_string(bits)
    Error(_) -> Error(Nil)
  }
}
