import gleam/json
import gleetube/encoder/common_encoder as enc

/// Encode a comment snippet for insert/update (reply to a comment).
pub fn encode_snippet(
  text_original text_original: String,
  parent_id parent_id: String,
) -> json.Json {
  enc.fields([
    enc.required_string("textOriginal", text_original),
    enc.required_string("parentId", parent_id),
  ])
}

/// Build a complete comment insert/update body.
pub fn encode_comment(snippet snippet: json.Json) -> json.Json {
  json.object([#("snippet", snippet)])
}
