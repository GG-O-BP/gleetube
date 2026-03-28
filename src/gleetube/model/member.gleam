import gleam/option.{type Option}
import gleetube/model/common.{type PageInfo}

/// Member details (channel info).
pub type MemberSnippetMemberDetails {
  MemberSnippetMemberDetails(
    channel_id: Option(String),
    channel_url: Option(String),
    display_name: Option(String),
    profile_image_url: Option(String),
  )
}

/// Membership duration info.
pub type MemberSnippetMembershipsDuration {
  MemberSnippetMembershipsDuration(
    member_since: Option(String),
    member_total_duration_months: Option(Int),
  )
}

/// Membership duration at a specific level.
pub type MemberSnippetMembershipsDurationAtLevel {
  MemberSnippetMembershipsDurationAtLevel(
    level: Option(String),
    member_since: Option(String),
    member_total_duration_months: Option(Int),
  )
}

/// Membership details.
pub type MemberSnippetMembershipsDetails {
  MemberSnippetMembershipsDetails(
    highest_accessible_level: Option(String),
    highest_accessible_level_display_name: Option(String),
    accessible_levels: Option(List(String)),
    memberships_duration: Option(MemberSnippetMembershipsDuration),
    memberships_duration_at_level: Option(
      List(MemberSnippetMembershipsDurationAtLevel),
    ),
  )
}

/// Member snippet.
pub type MemberSnippet {
  MemberSnippet(
    creator_channel_id: Option(String),
    member_details: Option(MemberSnippetMemberDetails),
    memberships_details: Option(MemberSnippetMembershipsDetails),
  )
}

/// A YouTube channel member resource.
pub type Member {
  Member(
    kind: Option(String),
    etag: Option(String),
    snippet: Option(MemberSnippet),
  )
}

/// Response from members.list API call.
pub type MemberListResponse {
  MemberListResponse(
    kind: Option(String),
    etag: Option(String),
    next_page_token: Option(String),
    page_info: Option(PageInfo),
    items: List(Member),
  )
}
