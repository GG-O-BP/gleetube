import gleam/json
import gleetube/encoder/common_encoder as enc
import gleetube/model/playlist.{type PlaylistSnippet, type PlaylistStatus}

/// Encode a PlaylistSnippet for insert/update request body.
pub fn encode_snippet(s: PlaylistSnippet) -> json.Json {
  enc.fields([
    enc.optional_string("title", s.title),
    enc.optional_string("description", s.description),
    enc.optional_string("defaultLanguage", s.default_language),
  ])
}

/// Encode a PlaylistStatus for insert/update request body.
pub fn encode_status(s: PlaylistStatus) -> json.Json {
  enc.fields([enc.optional_string("privacyStatus", s.privacy_status)])
}

/// Build a complete playlist insert/update body.
pub fn encode_playlist(
  snippet snippet: json.Json,
  status status: json.Json,
) -> json.Json {
  json.object([#("snippet", snippet), #("status", status)])
}
