import gleam/option.{type Option}
import gleetube/model/common.{type PageInfo}

/// Author channel ID value wrapper.
pub type CommentAuthorChannelId {
  CommentAuthorChannelId(value: Option(String))
}

/// Comment snippet.
pub type CommentSnippet {
  CommentSnippet(
    author_display_name: Option(String),
    author_profile_image_url: Option(String),
    author_channel_url: Option(String),
    author_channel_id: Option(CommentAuthorChannelId),
    channel_id: Option(String),
    video_id: Option(String),
    text_display: Option(String),
    text_original: Option(String),
    parent_id: Option(String),
    can_rate: Option(Bool),
    viewer_rating: Option(String),
    like_count: Option(Int),
    moderation_status: Option(String),
    published_at: Option(String),
    updated_at: Option(String),
  )
}

/// A YouTube comment resource.
pub type Comment {
  Comment(
    kind: Option(String),
    etag: Option(String),
    id: Option(String),
    snippet: Option(CommentSnippet),
  )
}

/// Response from comments.list API call.
pub type CommentListResponse {
  CommentListResponse(
    kind: Option(String),
    etag: Option(String),
    next_page_token: Option(String),
    prev_page_token: Option(String),
    page_info: Option(PageInfo),
    items: List(Comment),
  )
}
