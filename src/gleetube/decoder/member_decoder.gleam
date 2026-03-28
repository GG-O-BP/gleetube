import gleam/dynamic/decode
import gleam/option
import gleetube/decoder/common_decoder
import gleetube/model/member.{
  type Member, type MemberListResponse, type MemberSnippet,
  type MemberSnippetMemberDetails, type MemberSnippetMembershipsDetails,
  type MemberSnippetMembershipsDuration,
  type MemberSnippetMembershipsDurationAtLevel,
}

pub fn member_list_response_decoder() -> decode.Decoder(MemberListResponse) {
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
  use page_info <- decode.optional_field(
    "pageInfo",
    option.None,
    decode.optional(common_decoder.page_info_decoder()),
  )
  use items <- decode.optional_field("items", [], decode.list(member_decoder()))
  decode.success(member.MemberListResponse(
    kind:,
    etag:,
    next_page_token:,
    page_info:,
    items:,
  ))
}

pub fn member_decoder() -> decode.Decoder(Member) {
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
  use snippet <- decode.optional_field(
    "snippet",
    option.None,
    decode.optional(member_snippet_decoder()),
  )
  decode.success(member.Member(kind:, etag:, snippet:))
}

fn member_snippet_decoder() -> decode.Decoder(MemberSnippet) {
  use creator_channel_id <- decode.optional_field(
    "creatorChannelId",
    option.None,
    decode.optional(decode.string),
  )
  use member_details <- decode.optional_field(
    "memberDetails",
    option.None,
    decode.optional(member_details_decoder()),
  )
  use memberships_details <- decode.optional_field(
    "membershipsDetails",
    option.None,
    decode.optional(memberships_details_decoder()),
  )
  decode.success(member.MemberSnippet(
    creator_channel_id:,
    member_details:,
    memberships_details:,
  ))
}

fn member_details_decoder() -> decode.Decoder(MemberSnippetMemberDetails) {
  use channel_id <- decode.optional_field(
    "channelId",
    option.None,
    decode.optional(decode.string),
  )
  use channel_url <- decode.optional_field(
    "channelUrl",
    option.None,
    decode.optional(decode.string),
  )
  use display_name <- decode.optional_field(
    "displayName",
    option.None,
    decode.optional(decode.string),
  )
  use profile_image_url <- decode.optional_field(
    "profileImageUrl",
    option.None,
    decode.optional(decode.string),
  )
  decode.success(member.MemberSnippetMemberDetails(
    channel_id:,
    channel_url:,
    display_name:,
    profile_image_url:,
  ))
}

fn memberships_details_decoder() -> decode.Decoder(
  MemberSnippetMembershipsDetails,
) {
  use highest_accessible_level <- decode.optional_field(
    "highestAccessibleLevel",
    option.None,
    decode.optional(decode.string),
  )
  use highest_accessible_level_display_name <- decode.optional_field(
    "highestAccessibleLevelDisplayName",
    option.None,
    decode.optional(decode.string),
  )
  use accessible_levels <- decode.optional_field(
    "accessibleLevels",
    option.None,
    decode.optional(decode.list(decode.string)),
  )
  use memberships_duration <- decode.optional_field(
    "membershipsDuration",
    option.None,
    decode.optional(memberships_duration_decoder()),
  )
  use memberships_duration_at_level <- decode.optional_field(
    "membershipsDurationAtLevel",
    option.None,
    decode.optional(decode.list(memberships_duration_at_level_decoder())),
  )
  decode.success(member.MemberSnippetMembershipsDetails(
    highest_accessible_level:,
    highest_accessible_level_display_name:,
    accessible_levels:,
    memberships_duration:,
    memberships_duration_at_level:,
  ))
}

fn memberships_duration_decoder() -> decode.Decoder(
  MemberSnippetMembershipsDuration,
) {
  use member_since <- decode.optional_field(
    "memberSince",
    option.None,
    decode.optional(decode.string),
  )
  use member_total_duration_months <- decode.optional_field(
    "memberTotalDurationMonths",
    option.None,
    decode.optional(decode.int),
  )
  decode.success(member.MemberSnippetMembershipsDuration(
    member_since:,
    member_total_duration_months:,
  ))
}

fn memberships_duration_at_level_decoder() -> decode.Decoder(
  MemberSnippetMembershipsDurationAtLevel,
) {
  use level <- decode.optional_field(
    "level",
    option.None,
    decode.optional(decode.string),
  )
  use member_since <- decode.optional_field(
    "memberSince",
    option.None,
    decode.optional(decode.string),
  )
  use member_total_duration_months <- decode.optional_field(
    "memberTotalDurationMonths",
    option.None,
    decode.optional(decode.int),
  )
  decode.success(member.MemberSnippetMembershipsDurationAtLevel(
    level:,
    member_since:,
    member_total_duration_months:,
  ))
}
