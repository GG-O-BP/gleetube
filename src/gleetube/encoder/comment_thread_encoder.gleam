import gleam/json
import gleetube/encoder/common_encoder as enc

/// Encode a comment thread snippet for insert (top-level comment on a video).
pub fn encode_snippet(
  video_id video_id: String,
  text_original text_original: String,
) -> json.Json {
  enc.fields([
    enc.required_string("videoId", video_id),
    [
      #(
        "topLevelComment",
        json.object([
          #(
            "snippet",
            json.object([#("textOriginal", json.string(text_original))]),
          ),
        ]),
      ),
    ],
  ])
}

/// Build a complete comment thread insert body.
pub fn encode_comment_thread(snippet snippet: json.Json) -> json.Json {
  json.object([#("snippet", snippet)])
}
