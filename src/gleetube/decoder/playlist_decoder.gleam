import gleam/dynamic/decode
import gleam/option
import gleetube/decoder/common_decoder
import gleetube/model/playlist.{
  type Playlist, type PlaylistContentDetails, type PlaylistListResponse,
  type PlaylistSnippet, type PlaylistStatus,
}

/// Decoder for a PlaylistListResponse.
pub fn playlist_list_response_decoder() -> decode.Decoder(PlaylistListResponse) {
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
  use next_page_token <- decode.optional_field(
    "nextPageToken",
    option.None,
    decode.optional(decode.string),
  )
  use prev_page_token <- decode.optional_field(
    "prevPageToken",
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
    decode.list(playlist_decoder()),
  )
  decode.success(playlist.PlaylistListResponse(
    kind:,
    etag:,
    next_page_token:,
    prev_page_token:,
    page_info:,
    items:,
  ))
}

/// Decoder for a single Playlist resource.
pub fn playlist_decoder() -> decode.Decoder(Playlist) {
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
    decode.optional(playlist_snippet_decoder()),
  )
  use status <- decode.optional_field(
    "status",
    option.None,
    decode.optional(playlist_status_decoder()),
  )
  use content_details <- decode.optional_field(
    "contentDetails",
    option.None,
    decode.optional(playlist_content_details_decoder()),
  )
  use player <- decode.optional_field(
    "player",
    option.None,
    decode.optional(common_decoder.player_decoder()),
  )
  decode.success(playlist.Playlist(
    kind:,
    etag:,
    id:,
    snippet:,
    status:,
    content_details:,
    player:,
  ))
}

fn playlist_snippet_decoder() -> decode.Decoder(PlaylistSnippet) {
  use published_at <- decode.optional_field(
    "publishedAt",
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
  use description <- decode.optional_field(
    "description",
    option.None,
    decode.optional(decode.string),
  )
  use thumbnails <- decode.optional_field(
    "thumbnails",
    option.None,
    decode.optional(common_decoder.thumbnails_decoder()),
  )
  use channel_title <- decode.optional_field(
    "channelTitle",
    option.None,
    decode.optional(decode.string),
  )
  use default_language <- decode.optional_field(
    "defaultLanguage",
    option.None,
    decode.optional(decode.string),
  )
  use localized <- decode.optional_field(
    "localized",
    option.None,
    decode.optional(common_decoder.localized_decoder()),
  )
  decode.success(playlist.PlaylistSnippet(
    published_at:,
    channel_id:,
    title:,
    description:,
    thumbnails:,
    channel_title:,
    default_language:,
    localized:,
  ))
}

fn playlist_status_decoder() -> decode.Decoder(PlaylistStatus) {
  use privacy_status <- decode.optional_field(
    "privacyStatus",
    option.None,
    decode.optional(decode.string),
  )
  decode.success(playlist.PlaylistStatus(privacy_status:))
}

fn playlist_content_details_decoder() -> decode.Decoder(PlaylistContentDetails) {
  use item_count <- decode.optional_field(
    "itemCount",
    option.None,
    decode.optional(decode.int),
  )
  decode.success(playlist.PlaylistContentDetails(item_count:))
}
