import gleam/json
import gleam/list
import gleam/option.{type Option}
import gleam/result
import gleam/string
import gleetube/client.{type Client}
import gleetube/decoder/channel_decoder
import gleetube/error.{type GleeTubeError}
import gleetube/model/channel.{type Channel, type ChannelListResponse}
import gleetube/pagination
import gleetube/param

/// Valid part values for the channels resource.
pub type ChannelPart {
  AuditDetails
  BrandingSettings
  ContentDetails
  ContentOwnerDetails
  Id
  Localizations
  Snippet
  Statistics
  Status
  TopicDetails
}

/// Filter for channels.list — exactly one filter must be specified.
/// Enforced at compile time as a required argument.
pub type ChannelFilter {
  /// Filter by one or more channel IDs.
  ById(ids: List(String))
  /// Filter by YouTube handle (with or without @ prefix).
  ByHandle(handle: String)
  /// Filter by YouTube username.
  ByUsername(username: String)
  /// Return only the authenticated user's channel (requires OAuth2).
  Mine
  /// Return channels managed by the authenticated content owner.
  ManagedByMe
}

/// List channels matching the given filter.
///
/// ## Example
/// ```gleam
/// client
/// |> channels.list(
///   parts: [Snippet, Statistics],
///   filter: ById(["UC_x5XG1OV2P6uZZ5FSM9Ttw"]),
///   max_results: option.None,
///   page_token: option.None,
///   hl: option.None,
/// )
/// ```
pub fn list(
  client: Client,
  parts parts: List(ChannelPart),
  filter filter: ChannelFilter,
  max_results max_results: Option(Int),
  page_token page_token: Option(String),
  hl hl: Option(String),
) -> Result(ChannelListResponse, GleeTubeError) {
  let parts_string = parts_to_string(parts)

  let params =
    []
    |> param.required("part", parts_string)
    |> apply_filter(filter)
    |> param.optional_int("maxResults", max_results)
    |> param.optional_string("pageToken", page_token)
    |> param.optional_string("hl", hl)

  client.get(
    client,
    "channels",
    params,
    channel_decoder.channel_list_response_decoder(),
  )
}

/// Fetch all channels across all pages.
pub fn list_all(
  client: Client,
  parts parts: List(ChannelPart),
  filter filter: ChannelFilter,
  hl hl: Option(String),
) -> Result(List(Channel), GleeTubeError) {
  let fetch = fn(token) {
    use resp <- result.try(list(
      client,
      parts:,
      filter:,
      max_results: option.Some(50),
      page_token: token,
      hl:,
    ))
    Ok(pagination.Page(items: resp.items, next_page_token: resp.next_page_token))
  }
  pagination.list_all(fetch)
}

/// Update a channel's metadata.
/// The `part` parameter specifies which part is being updated.
pub fn update(
  client: Client,
  part part: ChannelPart,
  body body: json.Json,
  on_behalf_of_content_owner on_behalf_of_content_owner: Option(String),
) -> Result(Channel, GleeTubeError) {
  let params =
    []
    |> param.required("part", part_to_string(part))
    |> param.optional_string(
      "onBehalfOfContentOwner",
      on_behalf_of_content_owner,
    )

  client.put(
    client,
    "channels",
    params,
    body,
    channel_decoder.channel_decoder(),
  )
}

fn parts_to_string(parts: List(ChannelPart)) -> String {
  list.map(parts, part_to_string) |> string.join(",")
}

fn part_to_string(part: ChannelPart) -> String {
  case part {
    AuditDetails -> "auditDetails"
    BrandingSettings -> "brandingSettings"
    ContentDetails -> "contentDetails"
    ContentOwnerDetails -> "contentOwnerDetails"
    Id -> "id"
    Localizations -> "localizations"
    Snippet -> "snippet"
    Statistics -> "statistics"
    Status -> "status"
    TopicDetails -> "topicDetails"
  }
}

fn apply_filter(
  params: List(#(String, String)),
  filter: ChannelFilter,
) -> List(#(String, String)) {
  case filter {
    ById(ids) -> param.required(params, "id", string.join(ids, ","))
    ByHandle(handle) -> param.required(params, "forHandle", handle)
    ByUsername(username) -> param.required(params, "forUsername", username)
    Mine -> param.required(params, "mine", "true")
    ManagedByMe -> param.required(params, "managedByMe", "true")
  }
}
