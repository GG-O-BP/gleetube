import gleam/dynamic/decode
import gleam/option
import gleetube/decoder/common_decoder
import gleetube/model/search_result.{
  type SearchListResponse, type SearchResult, type SearchResultId,
  type SearchResultSnippet,
}

/// Decoder for a SearchListResponse.
pub fn search_list_response_decoder() -> decode.Decoder(SearchListResponse) {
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
  use region_code <- decode.optional_field(
    "regionCode",
    option.None,
    decode.optional(decode.string),
  )
  use items <- decode.optional_field(
    "items",
    [],
    decode.list(search_result_decoder()),
  )
  decode.success(search_result.SearchListResponse(
    kind:,
    etag:,
    next_page_token:,
    prev_page_token:,
    page_info:,
    region_code:,
    items:,
  ))
}

/// Decoder for a single SearchResult.
pub fn search_result_decoder() -> decode.Decoder(SearchResult) {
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
    decode.optional(search_result_id_decoder()),
  )
  use snippet <- decode.optional_field(
    "snippet",
    option.None,
    decode.optional(search_result_snippet_decoder()),
  )
  decode.success(search_result.SearchResult(kind:, etag:, id:, snippet:))
}

fn search_result_id_decoder() -> decode.Decoder(SearchResultId) {
  use kind <- decode.optional_field(
    "kind",
    option.None,
    decode.optional(decode.string),
  )
  use video_id <- decode.optional_field(
    "videoId",
    option.None,
    decode.optional(decode.string),
  )
  use channel_id <- decode.optional_field(
    "channelId",
    option.None,
    decode.optional(decode.string),
  )
  use playlist_id <- decode.optional_field(
    "playlistId",
    option.None,
    decode.optional(decode.string),
  )
  decode.success(search_result.SearchResultId(
    kind:,
    video_id:,
    channel_id:,
    playlist_id:,
  ))
}

fn search_result_snippet_decoder() -> decode.Decoder(SearchResultSnippet) {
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
  use live_broadcast_content <- decode.optional_field(
    "liveBroadcastContent",
    option.None,
    decode.optional(decode.string),
  )
  decode.success(search_result.SearchResultSnippet(
    published_at:,
    channel_id:,
    title:,
    description:,
    thumbnails:,
    channel_title:,
    live_broadcast_content:,
  ))
}
