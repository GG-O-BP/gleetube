import gleam/option.{type Option}

/// Thumbnail image at a specific resolution.
pub type Thumbnail {
  Thumbnail(url: String, width: Option(Int), height: Option(Int))
}

/// Set of thumbnails at different resolutions.
pub type Thumbnails {
  Thumbnails(
    default: Option(Thumbnail),
    medium: Option(Thumbnail),
    high: Option(Thumbnail),
    standard: Option(Thumbnail),
    maxres: Option(Thumbnail),
  )
}

/// Localized text in a specific language.
pub type Localized {
  Localized(title: Option(String), description: Option(String))
}

/// Pagination info returned in list responses.
pub type PageInfo {
  PageInfo(total_results: Int, results_per_page: Int)
}

/// Resource identifier used across multiple YouTube API resources.
pub type ResourceId {
  ResourceId(
    kind: Option(String),
    video_id: Option(String),
    channel_id: Option(String),
    playlist_id: Option(String),
  )
}

/// Embedded player information.
pub type Player {
  Player(
    embed_html: Option(String),
    embed_height: Option(Int),
    embed_width: Option(Int),
  )
}
