import gleam/dynamic/decode
import gleam/option
import gleetube/model/caption.{
  type Caption, type CaptionListResponse, type CaptionSnippet,
}

pub fn caption_list_response_decoder() -> decode.Decoder(CaptionListResponse) {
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
    decode.list(caption_decoder()),
  )
  decode.success(caption.CaptionListResponse(kind:, etag:, items:))
}

pub fn caption_decoder() -> decode.Decoder(Caption) {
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
    decode.optional(caption_snippet_decoder()),
  )
  decode.success(caption.Caption(kind:, etag:, id:, snippet:))
}

fn caption_snippet_decoder() -> decode.Decoder(CaptionSnippet) {
  use video_id <- decode.optional_field(
    "videoId",
    option.None,
    decode.optional(decode.string),
  )
  use last_updated <- decode.optional_field(
    "lastUpdated",
    option.None,
    decode.optional(decode.string),
  )
  use track_kind <- decode.optional_field(
    "trackKind",
    option.None,
    decode.optional(decode.string),
  )
  use language <- decode.optional_field(
    "language",
    option.None,
    decode.optional(decode.string),
  )
  use name <- decode.optional_field(
    "name",
    option.None,
    decode.optional(decode.string),
  )
  use audio_track_type <- decode.optional_field(
    "audioTrackType",
    option.None,
    decode.optional(decode.string),
  )
  use is_cc <- decode.optional_field(
    "isCC",
    option.None,
    decode.optional(decode.bool),
  )
  use is_large <- decode.optional_field(
    "isLarge",
    option.None,
    decode.optional(decode.bool),
  )
  use is_easy_reader <- decode.optional_field(
    "isEasyReader",
    option.None,
    decode.optional(decode.bool),
  )
  use is_draft <- decode.optional_field(
    "isDraft",
    option.None,
    decode.optional(decode.bool),
  )
  use is_auto_synced <- decode.optional_field(
    "isAutoSynced",
    option.None,
    decode.optional(decode.bool),
  )
  use status <- decode.optional_field(
    "status",
    option.None,
    decode.optional(decode.string),
  )
  use failure_reason <- decode.optional_field(
    "failureReason",
    option.None,
    decode.optional(decode.string),
  )
  decode.success(caption.CaptionSnippet(
    video_id:,
    last_updated:,
    track_kind:,
    language:,
    name:,
    audio_track_type:,
    is_cc:,
    is_large:,
    is_easy_reader:,
    is_draft:,
    is_auto_synced:,
    status:,
    failure_reason:,
  ))
}
