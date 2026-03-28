import gleam/json
import gleam/list
import gleam/option.{type Option}
import gleam/result
import gleam/string
import gleetube/client.{type Client}
import gleetube/decoder/playlist_item_decoder
import gleetube/error.{type GleeTubeError}
import gleetube/model/playlist_item.{
  type PlaylistItem, type PlaylistItemListResponse,
}
import gleetube/pagination
import gleetube/param

/// Valid part values for the playlistItems resource.
pub type PlaylistItemPart {
  ContentDetails
  Id
  Snippet
  Status
}

/// Filter for playlistItems.list.
pub type PlaylistItemFilter {
  ById(ids: List(String))
  ByPlaylistId(playlist_id: String)
}

/// List playlist items matching the given filter.
pub fn list(
  client: Client,
  parts parts: List(PlaylistItemPart),
  filter filter: PlaylistItemFilter,
  max_results max_results: Option(Int),
  on_behalf_of_content_owner on_behalf_of_content_owner: Option(String),
  page_token page_token: Option(String),
  video_id video_id: Option(String),
) -> Result(PlaylistItemListResponse, GleeTubeError) {
  let params =
    []
    |> param.required("part", parts_to_string(parts))
    |> apply_filter(filter)
    |> param.optional_int("maxResults", max_results)
    |> param.optional_string(
      "onBehalfOfContentOwner",
      on_behalf_of_content_owner,
    )
    |> param.optional_string("pageToken", page_token)
    |> param.optional_string("videoId", video_id)

  client.get(
    client,
    "playlistItems",
    params,
    playlist_item_decoder.playlist_item_list_response_decoder(),
  )
}

/// Fetch all playlist items across all pages.
pub fn list_all(
  client: Client,
  parts parts: List(PlaylistItemPart),
  filter filter: PlaylistItemFilter,
  on_behalf_of_content_owner on_behalf_of_content_owner: Option(String),
  video_id video_id: Option(String),
) -> Result(List(PlaylistItem), GleeTubeError) {
  let fetch = fn(token) {
    use resp <- result.try(list(
      client,
      parts:,
      filter:,
      max_results: option.Some(50),
      on_behalf_of_content_owner:,
      page_token: token,
      video_id:,
    ))
    Ok(pagination.Page(items: resp.items, next_page_token: resp.next_page_token))
  }
  pagination.list_all(fetch)
}

/// Insert a new playlist item.
pub fn insert(
  client: Client,
  parts parts: List(PlaylistItemPart),
  body body: json.Json,
  on_behalf_of_content_owner on_behalf_of_content_owner: Option(String),
) -> Result(PlaylistItem, GleeTubeError) {
  let params =
    []
    |> param.required("part", parts_to_string(parts))
    |> param.optional_string(
      "onBehalfOfContentOwner",
      on_behalf_of_content_owner,
    )

  client.post(
    client,
    "playlistItems",
    params,
    body,
    playlist_item_decoder.playlist_item_decoder(),
  )
}

/// Update a playlist item.
pub fn update(
  client: Client,
  parts parts: List(PlaylistItemPart),
  body body: json.Json,
  on_behalf_of_content_owner on_behalf_of_content_owner: Option(String),
) -> Result(PlaylistItem, GleeTubeError) {
  let params =
    []
    |> param.required("part", parts_to_string(parts))
    |> param.optional_string(
      "onBehalfOfContentOwner",
      on_behalf_of_content_owner,
    )

  client.put(
    client,
    "playlistItems",
    params,
    body,
    playlist_item_decoder.playlist_item_decoder(),
  )
}

/// Delete a playlist item.
pub fn delete(
  client: Client,
  playlist_item_id playlist_item_id: String,
  on_behalf_of_content_owner on_behalf_of_content_owner: Option(String),
) -> Result(Nil, GleeTubeError) {
  let params =
    []
    |> param.required("id", playlist_item_id)
    |> param.optional_string(
      "onBehalfOfContentOwner",
      on_behalf_of_content_owner,
    )

  client.delete(client, "playlistItems", params)
}

fn parts_to_string(parts: List(PlaylistItemPart)) -> String {
  list.map(parts, part_to_string) |> string.join(",")
}

fn part_to_string(part: PlaylistItemPart) -> String {
  case part {
    ContentDetails -> "contentDetails"
    Id -> "id"
    Snippet -> "snippet"
    Status -> "status"
  }
}

fn apply_filter(
  params: List(#(String, String)),
  filter: PlaylistItemFilter,
) -> List(#(String, String)) {
  case filter {
    ById(ids) -> param.required(params, "id", string.join(ids, ","))
    ByPlaylistId(playlist_id) ->
      param.required(params, "playlistId", playlist_id)
  }
}
