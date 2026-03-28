import gleam/option.{type Option}
import gleetube/model/common.{type PageInfo, type ResourceId, type Thumbnails}

/// Playlist item snippet.
pub type PlaylistItemSnippet {
  PlaylistItemSnippet(
    published_at: Option(String),
    channel_id: Option(String),
    title: Option(String),
    description: Option(String),
    thumbnails: Option(Thumbnails),
    channel_title: Option(String),
    playlist_id: Option(String),
    position: Option(Int),
    resource_id: Option(ResourceId),
    video_owner_channel_title: Option(String),
    video_owner_channel_id: Option(String),
  )
}

/// Playlist item content details.
pub type PlaylistItemContentDetails {
  PlaylistItemContentDetails(
    video_id: Option(String),
    note: Option(String),
    video_published_at: Option(String),
  )
}

/// Playlist item status.
pub type PlaylistItemStatus {
  PlaylistItemStatus(privacy_status: Option(String))
}

/// A YouTube playlist item resource.
pub type PlaylistItem {
  PlaylistItem(
    kind: Option(String),
    etag: Option(String),
    id: Option(String),
    snippet: Option(PlaylistItemSnippet),
    content_details: Option(PlaylistItemContentDetails),
    status: Option(PlaylistItemStatus),
  )
}

/// Response from playlistItems.list API call.
pub type PlaylistItemListResponse {
  PlaylistItemListResponse(
    kind: Option(String),
    etag: Option(String),
    next_page_token: Option(String),
    prev_page_token: Option(String),
    page_info: Option(PageInfo),
    items: List(PlaylistItem),
  )
}
