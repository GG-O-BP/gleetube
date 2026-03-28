import gleam/json
import gleetube/encoder/common_encoder as enc
import gleetube/model/video.{type VideoSnippet, type VideoStatus}

/// Encode a VideoSnippet for insert/update request body.
pub fn encode_snippet(s: VideoSnippet) -> json.Json {
  enc.fields([
    enc.optional_string("title", s.title),
    enc.optional_string("description", s.description),
    enc.optional_string("categoryId", s.category_id),
    enc.optional_string_list("tags", s.tags),
    enc.optional_string("defaultLanguage", s.default_language),
    enc.optional_string("defaultAudioLanguage", s.default_audio_language),
  ])
}

/// Encode a VideoStatus for insert/update request body.
pub fn encode_status(s: VideoStatus) -> json.Json {
  enc.fields([
    enc.optional_string("privacyStatus", s.privacy_status),
    enc.optional_string("publishAt", s.publish_at),
    enc.optional_string("license", s.license),
    enc.optional_bool("embeddable", s.embeddable),
    enc.optional_bool("publicStatsViewable", s.public_stats_viewable),
    enc.optional_bool("madeForKids", s.made_for_kids),
    enc.optional_bool("selfDeclaredMadeForKids", s.self_declared_made_for_kids),
  ])
}

/// Build a complete video insert/update body from optional parts.
pub fn encode_video(
  snippet snippet: json.Json,
  status status: json.Json,
) -> json.Json {
  json.object([#("snippet", snippet), #("status", status)])
}
