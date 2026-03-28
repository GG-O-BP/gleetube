import gleam/json
import gleam/list
import gleam/option.{type Option}
import gleam/result
import gleam/string
import gleetube/client.{type Client}
import gleetube/decoder/playlist_decoder
import gleetube/error.{type GleeTubeError}
import gleetube/model/playlist.{type Playlist, type PlaylistListResponse}
import gleetube/pagination
import gleetube/param

/// Valid part values for the playlists resource.
pub type PlaylistPart {
  ContentDetails
  Id
  Localizations
  Player
  Snippet
  Status
}

/// Filter for playlists.list.
pub type PlaylistFilter {
  ByChannelId(channel_id: String)
  ById(ids: List(String))
  Mine
}

/// List playlists matching the given filter.
pub fn list(
  client: Client,
  parts parts: List(PlaylistPart),
  filter filter: PlaylistFilter,
  hl hl: Option(String),
  max_results max_results: Option(Int),
  on_behalf_of_content_owner on_behalf_of_content_owner: Option(String),
  on_behalf_of_content_owner_channel on_behalf_of_content_owner_channel: Option(
    String,
  ),
  page_token page_token: Option(String),
) -> Result(PlaylistListResponse, GleeTubeError) {
  let params =
    []
    |> param.required("part", parts_to_string(parts))
    |> apply_filter(filter)
    |> param.optional_string("hl", hl)
    |> param.optional_int("maxResults", max_results)
    |> param.optional_string(
      "onBehalfOfContentOwner",
      on_behalf_of_content_owner,
    )
    |> param.optional_string(
      "onBehalfOfContentOwnerChannel",
      on_behalf_of_content_owner_channel,
    )
    |> param.optional_string("pageToken", page_token)

  client.get(
    client,
    "playlists",
    params,
    playlist_decoder.playlist_list_response_decoder(),
  )
}

/// Fetch all playlists across all pages.
pub fn list_all(
  client: Client,
  parts parts: List(PlaylistPart),
  filter filter: PlaylistFilter,
  hl hl: Option(String),
  on_behalf_of_content_owner on_behalf_of_content_owner: Option(String),
  on_behalf_of_content_owner_channel on_behalf_of_content_owner_channel: Option(
    String,
  ),
) -> Result(List(Playlist), GleeTubeError) {
  let fetch = fn(token) {
    use resp <- result.try(list(
      client,
      parts:,
      filter:,
      hl:,
      max_results: option.Some(50),
      on_behalf_of_content_owner:,
      on_behalf_of_content_owner_channel:,
      page_token: token,
    ))
    Ok(pagination.Page(items: resp.items, next_page_token: resp.next_page_token))
  }
  pagination.list_all(fetch)
}

/// Insert a new playlist.
pub fn insert(
  client: Client,
  parts parts: List(PlaylistPart),
  body body: json.Json,
  on_behalf_of_content_owner on_behalf_of_content_owner: Option(String),
  on_behalf_of_content_owner_channel on_behalf_of_content_owner_channel: Option(
    String,
  ),
) -> Result(Playlist, GleeTubeError) {
  let params =
    []
    |> param.required("part", parts_to_string(parts))
    |> param.optional_string(
      "onBehalfOfContentOwner",
      on_behalf_of_content_owner,
    )
    |> param.optional_string(
      "onBehalfOfContentOwnerChannel",
      on_behalf_of_content_owner_channel,
    )

  client.post(
    client,
    "playlists",
    params,
    body,
    playlist_decoder.playlist_decoder(),
  )
}

/// Update a playlist.
pub fn update(
  client: Client,
  parts parts: List(PlaylistPart),
  body body: json.Json,
  on_behalf_of_content_owner on_behalf_of_content_owner: Option(String),
) -> Result(Playlist, GleeTubeError) {
  let params =
    []
    |> param.required("part", parts_to_string(parts))
    |> param.optional_string(
      "onBehalfOfContentOwner",
      on_behalf_of_content_owner,
    )

  client.put(
    client,
    "playlists",
    params,
    body,
    playlist_decoder.playlist_decoder(),
  )
}

/// Delete a playlist.
pub fn delete(
  client: Client,
  playlist_id playlist_id: String,
  on_behalf_of_content_owner on_behalf_of_content_owner: Option(String),
) -> Result(Nil, GleeTubeError) {
  let params =
    []
    |> param.required("id", playlist_id)
    |> param.optional_string(
      "onBehalfOfContentOwner",
      on_behalf_of_content_owner,
    )

  client.delete(client, "playlists", params)
}

fn parts_to_string(parts: List(PlaylistPart)) -> String {
  list.map(parts, part_to_string) |> string.join(",")
}

fn part_to_string(part: PlaylistPart) -> String {
  case part {
    ContentDetails -> "contentDetails"
    Id -> "id"
    Localizations -> "localizations"
    Player -> "player"
    Snippet -> "snippet"
    Status -> "status"
  }
}

fn apply_filter(
  params: List(#(String, String)),
  filter: PlaylistFilter,
) -> List(#(String, String)) {
  case filter {
    ByChannelId(channel_id) -> param.required(params, "channelId", channel_id)
    ById(ids) -> param.required(params, "id", string.join(ids, ","))
    Mine -> param.required(params, "mine", "true")
  }
}
