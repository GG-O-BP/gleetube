import gleam/option.{type Option}
import gleetube/model/common.{
  type Localized, type PageInfo, type Player, type Thumbnails,
}

/// Playlist content details.
pub type PlaylistContentDetails {
  PlaylistContentDetails(item_count: Option(Int))
}

/// Playlist snippet containing basic metadata.
pub type PlaylistSnippet {
  PlaylistSnippet(
    published_at: Option(String),
    channel_id: Option(String),
    title: Option(String),
    description: Option(String),
    thumbnails: Option(Thumbnails),
    channel_title: Option(String),
    default_language: Option(String),
    localized: Option(Localized),
  )
}

/// Playlist status.
pub type PlaylistStatus {
  PlaylistStatus(privacy_status: Option(String))
}

/// A YouTube playlist resource.
pub type Playlist {
  Playlist(
    kind: Option(String),
    etag: Option(String),
    id: Option(String),
    snippet: Option(PlaylistSnippet),
    status: Option(PlaylistStatus),
    content_details: Option(PlaylistContentDetails),
    player: Option(Player),
  )
}

/// Response from playlists.list API call.
pub type PlaylistListResponse {
  PlaylistListResponse(
    kind: Option(String),
    etag: Option(String),
    next_page_token: Option(String),
    prev_page_token: Option(String),
    page_info: Option(PageInfo),
    items: List(Playlist),
  )
}
