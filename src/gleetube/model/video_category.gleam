import gleam/option.{type Option}

/// Video category snippet.
pub type VideoCategorySnippet {
  VideoCategorySnippet(
    channel_id: Option(String),
    title: Option(String),
    assignable: Option(Bool),
  )
}

/// A YouTube video category resource.
pub type VideoCategory {
  VideoCategory(
    kind: Option(String),
    etag: Option(String),
    id: Option(String),
    snippet: Option(VideoCategorySnippet),
  )
}

/// Response from videoCategories.list API call.
pub type VideoCategoryListResponse {
  VideoCategoryListResponse(
    kind: Option(String),
    etag: Option(String),
    items: List(VideoCategory),
  )
}
