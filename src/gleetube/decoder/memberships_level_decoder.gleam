import gleam/dynamic/decode
import gleam/option
import gleetube/model/memberships_level.{
  type MembershipLevelSnippetLevelDetails, type MembershipsLevel,
  type MembershipsLevelListResponse, type MembershipsLevelSnippet,
}

pub fn memberships_level_list_response_decoder() -> decode.Decoder(
  MembershipsLevelListResponse,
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
    decode.list(memberships_level_decoder()),
  )
  decode.success(memberships_level.MembershipsLevelListResponse(
    kind:,
    etag:,
    items:,
  ))
}

pub fn memberships_level_decoder() -> decode.Decoder(MembershipsLevel) {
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
    decode.optional(memberships_level_snippet_decoder()),
  )
  decode.success(memberships_level.MembershipsLevel(kind:, etag:, id:, snippet:))
}

fn memberships_level_snippet_decoder() -> decode.Decoder(
  MembershipsLevelSnippet,
) {
  use creator_channel_id <- decode.optional_field(
    "creatorChannelId",
    option.None,
    decode.optional(decode.string),
  )
  use level_details <- decode.optional_field(
    "levelDetails",
    option.None,
    decode.optional(level_details_decoder()),
  )
  decode.success(memberships_level.MembershipsLevelSnippet(
    creator_channel_id:,
    level_details:,
  ))
}

fn level_details_decoder() -> decode.Decoder(MembershipLevelSnippetLevelDetails) {
  use display_name <- decode.optional_field(
    "displayName",
    option.None,
    decode.optional(decode.string),
  )
  decode.success(memberships_level.MembershipLevelSnippetLevelDetails(
    display_name:,
  ))
}
