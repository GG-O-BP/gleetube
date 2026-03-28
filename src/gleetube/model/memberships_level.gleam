import gleam/option.{type Option}

/// Level details within a memberships level snippet.
pub type MembershipLevelSnippetLevelDetails {
  MembershipLevelSnippetLevelDetails(display_name: Option(String))
}

/// Memberships level snippet.
pub type MembershipsLevelSnippet {
  MembershipsLevelSnippet(
    creator_channel_id: Option(String),
    level_details: Option(MembershipLevelSnippetLevelDetails),
  )
}

/// A YouTube memberships level resource.
pub type MembershipsLevel {
  MembershipsLevel(
    kind: Option(String),
    etag: Option(String),
    id: Option(String),
    snippet: Option(MembershipsLevelSnippet),
  )
}

/// Response from membershipsLevels.list API call.
pub type MembershipsLevelListResponse {
  MembershipsLevelListResponse(
    kind: Option(String),
    etag: Option(String),
    items: List(MembershipsLevel),
  )
}
