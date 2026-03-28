import gleam/dynamic/decode
import gleam/option
import gleetube/decoder/common_decoder
import gleetube/model/channel_section.{
  type ChannelSection, type ChannelSectionContentDetails,
  type ChannelSectionListResponse, type ChannelSectionSnippet,
}

pub fn channel_section_list_response_decoder() -> decode.Decoder(
  ChannelSectionListResponse,
) {
  use kind <- decode.optional_field(
    "kind",
    option.None,
    decode.optional(decode.string),
  )
  use etag <- decode.optional_field(
    "etag",
    option.None,
    decode.optional(decode.string),
  )
  use page_info <- decode.optional_field(
    "pageInfo",
    option.None,
    decode.optional(common_decoder.page_info_decoder()),
  )
  use items <- decode.optional_field(
    "items",
    [],
    decode.list(channel_section_decoder()),
  )
  decode.success(channel_section.ChannelSectionListResponse(
    kind:,
    etag:,
    page_info:,
    items:,
  ))
}

pub fn channel_section_decoder() -> decode.Decoder(ChannelSection) {
  use kind <- decode.optional_field(
    "kind",
    option.None,
    decode.optional(decode.string),
  )
  use etag <- decode.optional_field(
    "etag",
    option.None,
    decode.optional(decode.string),
  )
  use id <- decode.optional_field(
    "id",
    option.None,
    decode.optional(decode.string),
  )
  use snippet <- decode.optional_field(
    "snippet",
    option.None,
    decode.optional(snippet_decoder()),
  )
  use content_details <- decode.optional_field(
    "contentDetails",
    option.None,
    decode.optional(content_details_decoder()),
  )
  decode.success(channel_section.ChannelSection(
    kind:,
    etag:,
    id:,
    snippet:,
    content_details:,
  ))
}

fn snippet_decoder() -> decode.Decoder(ChannelSectionSnippet) {
  use type_ <- decode.optional_field(
    "type",
    option.None,
    decode.optional(decode.string),
  )
  use channel_id <- decode.optional_field(
    "channelId",
    option.None,
    decode.optional(decode.string),
  )
  use title <- decode.optional_field(
    "title",
    option.None,
    decode.optional(decode.string),
  )
  use position <- decode.optional_field(
    "position",
    option.None,
    decode.optional(decode.int),
  )
  decode.success(channel_section.ChannelSectionSnippet(
    type_:,
    channel_id:,
    title:,
    position:,
  ))
}

fn content_details_decoder() -> decode.Decoder(ChannelSectionContentDetails) {
  use playlists <- decode.optional_field(
    "playlists",
    option.None,
    decode.optional(decode.list(decode.string)),
  )
  use channels <- decode.optional_field(
    "channels",
    option.None,
    decode.optional(decode.list(decode.string)),
  )
  decode.success(channel_section.ChannelSectionContentDetails(
    playlists:,
    channels:,
  ))
}
