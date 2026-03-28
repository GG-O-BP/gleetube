import gleam/json
import gleetube/encoder/common_encoder as enc
import gleetube/model/channel_section.{
  type ChannelSectionContentDetails, type ChannelSectionSnippet,
}

/// Encode a ChannelSectionSnippet for insert/update request body.
pub fn encode_snippet(s: ChannelSectionSnippet) -> json.Json {
  enc.fields([
    enc.optional_string("type", s.type_),
    enc.optional_string("title", s.title),
    enc.optional_int("position", s.position),
  ])
}

/// Encode ChannelSectionContentDetails.
pub fn encode_content_details(cd: ChannelSectionContentDetails) -> json.Json {
  enc.fields([
    enc.optional_string_list("playlists", cd.playlists),
    enc.optional_string_list("channels", cd.channels),
  ])
}

/// Build a complete channel section insert/update body.
pub fn encode_channel_section(
  snippet snippet: json.Json,
  content_details content_details: json.Json,
) -> json.Json {
  json.object([
    #("snippet", snippet),
    #("contentDetails", content_details),
  ])
}
