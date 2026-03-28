import gleam/option.{type Option}
import gleetube/model/comment.{type Comment}
import gleetube/model/common.{type PageInfo}

/// Comment thread snippet.
pub type CommentThreadSnippet {
  CommentThreadSnippet(
    channel_id: Option(String),
    video_id: Option(String),
    top_level_comment: Option(Comment),
    can_reply: Option(Bool),
    total_reply_count: Option(Int),
    is_public: Option(Bool),
  )
}

/// Comment thread replies.
pub type CommentThreadReplies {
  CommentThreadReplies(comments: List(Comment))
}

/// A YouTube comment thread resource.
pub type CommentThread {
  CommentThread(
    kind: Option(String),
    etag: Option(String),
    id: Option(String),
    snippet: Option(CommentThreadSnippet),
    replies: Option(CommentThreadReplies),
  )
}

/// Response from commentThreads.list API call.
pub type CommentThreadListResponse {
  CommentThreadListResponse(
    kind: Option(String),
    etag: Option(String),
    next_page_token: Option(String),
    prev_page_token: Option(String),
    page_info: Option(PageInfo),
    items: List(CommentThread),
  )
}
