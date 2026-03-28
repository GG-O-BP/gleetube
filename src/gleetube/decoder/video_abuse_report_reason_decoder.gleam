import gleam/dynamic/decode
import gleam/option
import gleetube/model/video_abuse_report_reason.{
  type VideoAbuseReportReason, type VideoAbuseReportReasonListResponse,
  type VideoAbuseReportReasonSnippet, type VideoAbuseReportSecondaryReason,
}

pub fn video_abuse_report_reason_list_response_decoder() -> decode.Decoder(
  VideoAbuseReportReasonListResponse,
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
    decode.list(video_abuse_report_reason_decoder()),
  )
  decode.success(video_abuse_report_reason.VideoAbuseReportReasonListResponse(
    kind:,
    etag:,
    items:,
  ))
}

pub fn video_abuse_report_reason_decoder() -> decode.Decoder(
  VideoAbuseReportReason,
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
  decode.success(video_abuse_report_reason.VideoAbuseReportReason(
    kind:,
    etag:,
    id:,
    snippet:,
  ))
}

fn snippet_decoder() -> decode.Decoder(VideoAbuseReportReasonSnippet) {
  use label <- decode.optional_field(
    "label",
    option.None,
    decode.optional(decode.string),
  )
  use secondary_reasons <- decode.optional_field(
    "secondaryReasons",
    option.None,
    decode.optional(decode.list(secondary_reason_decoder())),
  )
  decode.success(video_abuse_report_reason.VideoAbuseReportReasonSnippet(
    label:,
    secondary_reasons:,
  ))
}

fn secondary_reason_decoder() -> decode.Decoder(VideoAbuseReportSecondaryReason) {
  use id <- decode.optional_field(
    "id",
    option.None,
    decode.optional(decode.string),
  )
  use label <- decode.optional_field(
    "label",
    option.None,
    decode.optional(decode.string),
  )
  decode.success(video_abuse_report_reason.VideoAbuseReportSecondaryReason(
    id:,
    label:,
  ))
}
