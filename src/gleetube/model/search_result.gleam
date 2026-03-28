import gleam/option.{type Option}
import gleetube/model/common.{type PageInfo, type Thumbnails}

/// Search result ID identifying the resource type.
pub type SearchResultId {
  SearchResultId(
    kind: Option(String),
    video_id: Option(String),
    channel_id: Option(String),
    playlist_id: Option(String),
  )
}

/// Search result snippet.
pub type SearchResultSnippet {
  SearchResultSnippet(
    published_at: Option(String),
    channel_id: Option(String),
    title: Option(String),
    description: Option(String),
    thumbnails: Option(Thumbnails),
    channel_title: Option(String),
    live_broadcast_content: Option(String),
  )
}

/// A YouTube search result.
pub type SearchResult {
  SearchResult(
    kind: Option(String),
    etag: Option(String),
    id: Option(SearchResultId),
    snippet: Option(SearchResultSnippet),
  )
}

/// Response from search.list API call.
pub type SearchListResponse {
  SearchListResponse(
    kind: Option(String),
    etag: Option(String),
    next_page_token: Option(String),
    prev_page_token: Option(String),
    page_info: Option(PageInfo),
    region_code: Option(String),
    items: List(SearchResult),
  )
}
