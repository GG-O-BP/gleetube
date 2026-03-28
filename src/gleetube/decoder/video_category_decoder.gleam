import gleam/dynamic/decode
import gleam/option
import gleetube/model/video_category.{
  type VideoCategory, type VideoCategoryListResponse, type VideoCategorySnippet,
}

pub fn video_category_list_response_decoder() -> decode.Decoder(
  VideoCategoryListResponse,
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
  use items <- decode.optional_field(
    "items",
    [],
    decode.list(video_category_decoder()),
  )
  decode.success(video_category.VideoCategoryListResponse(kind:, etag:, items:))
}

pub fn video_category_decoder() -> decode.Decoder(VideoCategory) {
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
    decode.optional(video_category_snippet_decoder()),
  )
  decode.success(video_category.VideoCategory(kind:, etag:, id:, snippet:))
}

fn video_category_snippet_decoder() -> decode.Decoder(VideoCategorySnippet) {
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
  use assignable <- decode.optional_field(
    "assignable",
    option.None,
    decode.optional(decode.bool),
  )
  decode.success(video_category.VideoCategorySnippet(
    channel_id:,
    title:,
    assignable:,
  ))
}
