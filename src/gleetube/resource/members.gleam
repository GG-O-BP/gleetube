import gleam/option.{type Option}
import gleam/result
import gleetube/client.{type Client}
import gleetube/decoder/member_decoder
import gleetube/error.{type GleeTubeError}
import gleetube/model/member.{type Member, type MemberListResponse}
import gleetube/pagination
import gleetube/param

/// Listing mode for members.
pub type MemberMode {
  ListMembers
  Updates
}

pub fn list(
  client: Client,
  mode mode: Option(MemberMode),
  max_results max_results: Option(Int),
  page_token page_token: Option(String),
  has_access_to_level has_access_to_level: Option(String),
  filter_by_member_channel_id filter_by_member_channel_id: Option(String),
) -> Result(MemberListResponse, GleeTubeError) {
  let params =
    []
    |> param.required("part", "snippet")
    |> apply_optional_mode(mode)
    |> param.optional_int("maxResults", max_results)
    |> param.optional_string("pageToken", page_token)
    |> param.optional_string("hasAccessToLevel", has_access_to_level)
    |> param.optional_string(
      "filterByMemberChannelId",
      filter_by_member_channel_id,
    )

  client.get(
    client,
    "members",
    params,
    member_decoder.member_list_response_decoder(),
  )
}

/// Fetch all members across all pages.
pub fn list_all(
  client: Client,
  mode mode: Option(MemberMode),
  has_access_to_level has_access_to_level: Option(String),
  filter_by_member_channel_id filter_by_member_channel_id: Option(String),
) -> Result(List(Member), GleeTubeError) {
  let fetch = fn(token) {
    use resp <- result.try(list(
      client,
      mode:,
      max_results: option.Some(50),
      page_token: token,
      has_access_to_level:,
      filter_by_member_channel_id:,
    ))
    Ok(pagination.Page(items: resp.items, next_page_token: resp.next_page_token))
  }
  pagination.list_all(fetch)
}

fn apply_optional_mode(
  params: List(#(String, String)),
  mode: Option(MemberMode),
) -> List(#(String, String)) {
  case mode {
    option.Some(ListMembers) -> [#("mode", "listMembers"), ..params]
    option.Some(Updates) -> [#("mode", "updates"), ..params]
    option.None -> params
  }
}
