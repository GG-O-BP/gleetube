import gleam/json
import gleetube/encoder/common_encoder as enc
import gleetube/model/caption.{type CaptionSnippet}

/// Encode a CaptionSnippet for insert/update request body.
pub fn encode_snippet(s: CaptionSnippet) -> json.Json {
  enc.fields([
    enc.optional_string("videoId", s.video_id),
    enc.optional_string("language", s.language),
    enc.optional_string("name", s.name),
    enc.optional_bool("isDraft", s.is_draft),
  ])
}

/// Build a complete caption insert/update body.
pub fn encode_caption(snippet snippet: json.Json) -> json.Json {
  json.object([#("snippet", snippet)])
}
