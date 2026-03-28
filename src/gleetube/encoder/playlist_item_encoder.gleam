import gleam/json
import gleetube/encoder/common_encoder as enc
import gleetube/model/common.{type ResourceId}
import gleetube/model/playlist_item.{type PlaylistItemSnippet}

/// Encode a ResourceId.
pub fn encode_resource_id(rid: ResourceId) -> json.Json {
  enc.fields([
    enc.optional_string("kind", rid.kind),
    enc.optional_string("videoId", rid.video_id),
    enc.optional_string("channelId", rid.channel_id),
    enc.optional_string("playlistId", rid.playlist_id),
  ])
}

/// Encode a PlaylistItemSnippet for insert/update request body.
pub fn encode_snippet(s: PlaylistItemSnippet) -> json.Json {
  enc.fields([
    enc.optional_string("playlistId", s.playlist_id),
    enc.optional_object("resourceId", s.resource_id, encode_resource_id),
    enc.optional_int("position", s.position),
    enc.optional_string("note", s.description),
  ])
}

/// Build a complete playlist item insert/update body.
pub fn encode_playlist_item(snippet snippet: json.Json) -> json.Json {
  json.object([#("snippet", snippet)])
}
