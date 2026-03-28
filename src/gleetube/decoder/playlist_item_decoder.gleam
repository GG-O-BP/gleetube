import gleam/dynamic/decode
import gleam/option
import gleetube/decoder/common_decoder
import gleetube/model/playlist_item.{
  type PlaylistItem, type PlaylistItemContentDetails,
  type PlaylistItemListResponse, type PlaylistItemSnippet,
  type PlaylistItemStatus,
}

/// Decoder for a PlaylistItemListResponse.
pub fn playlist_item_list_response_decoder() -> decode.Decoder(
  PlaylistItemListResponse,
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
    decode.list(playlist_item_decoder()),
  )
  decode.success(playlist_item.PlaylistItemListResponse(
    kind:,
    etag:,
    next_page_token:,
    prev_page_token:,
    page_info:,
    items:,
  ))
}

/// Decoder for a single PlaylistItem resource.
pub fn playlist_item_decoder() -> decode.Decoder(PlaylistItem) {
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
    decode.optional(playlist_item_snippet_decoder()),
  )
  use content_details <- decode.optional_field(
    "contentDetails",
    option.None,
    decode.optional(playlist_item_content_details_decoder()),
  )
  use status <- decode.optional_field(
    "status",
    option.None,
    decode.optional(playlist_item_status_decoder()),
  )
  decode.success(playlist_item.PlaylistItem(
    kind:,
    etag:,
    id:,
    snippet:,
    content_details:,
    status:,
  ))
}

fn playlist_item_snippet_decoder() -> decode.Decoder(PlaylistItemSnippet) {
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
  use playlist_id <- decode.optional_field(
    "playlistId",
    option.None,
    decode.optional(decode.string),
  )
  use position <- decode.optional_field(
    "position",
    option.None,
    decode.optional(decode.int),
  )
  use resource_id <- decode.optional_field(
    "resourceId",
    option.None,
    decode.optional(common_decoder.resource_id_decoder()),
  )
  use video_owner_channel_title <- decode.optional_field(
    "videoOwnerChannelTitle",
    option.None,
    decode.optional(decode.string),
  )
  use video_owner_channel_id <- decode.optional_field(
    "videoOwnerChannelId",
    option.None,
    decode.optional(decode.string),
  )
  decode.success(playlist_item.PlaylistItemSnippet(
    published_at:,
    channel_id:,
    title:,
    description:,
    thumbnails:,
    channel_title:,
    playlist_id:,
    position:,
    resource_id:,
    video_owner_channel_title:,
    video_owner_channel_id:,
  ))
}

fn playlist_item_content_details_decoder() -> decode.Decoder(
  PlaylistItemContentDetails,
) {
  use video_id <- decode.optional_field(
    "videoId",
    option.None,
    decode.optional(decode.string),
  )
  use note <- decode.optional_field(
    "note",
    option.None,
    decode.optional(decode.string),
  )
  use video_published_at <- decode.optional_field(
    "videoPublishedAt",
    option.None,
    decode.optional(decode.string),
  )
  decode.success(playlist_item.PlaylistItemContentDetails(
    video_id:,
    note:,
    video_published_at:,
  ))
}

fn playlist_item_status_decoder() -> decode.Decoder(PlaylistItemStatus) {
  use privacy_status <- decode.optional_field(
    "privacyStatus",
    option.None,
    decode.optional(decode.string),
  )
  decode.success(playlist_item.PlaylistItemStatus(privacy_status:))
}
