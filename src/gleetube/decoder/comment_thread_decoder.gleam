import gleam/dynamic/decode
import gleam/option
import gleetube/decoder/comment_decoder
import gleetube/decoder/common_decoder
import gleetube/model/comment_thread.{
  type CommentThread, type CommentThreadListResponse, type CommentThreadReplies,
  type CommentThreadSnippet,
}

/// Decoder for a CommentThreadListResponse.
pub fn comment_thread_list_response_decoder() -> decode.Decoder(
  CommentThreadListResponse,
) {
  use kind <- decode.optional_field(
    "kind",
    option.None,
    decode.optional(decode.string),
  )
  use etag <- decode.optional_field(
    "etag",
    option.None,
    decode.optional(decode.string),
  )
  use next_page_token <- decode.optional_field(
    "nextPageToken",
    option.None,
    decode.optional(decode.string),
  )
  use prev_page_token <- decode.optional_field(
    "prevPageToken",
    option.None,
    decode.optional(decode.string),
  )
  use page_info <- decode.optional_field(
    "pageInfo",
    option.None,
    decode.optional(common_decoder.page_info_decoder()),
  )
  use items <- decode.optional_field(
    "items",
    [],
    decode.list(comment_thread_decoder()),
  )
  decode.success(comment_thread.CommentThreadListResponse(
    kind:,
    etag:,
    next_page_token:,
    prev_page_token:,
    page_info:,
    items:,
  ))
}

/// Decoder for a single CommentThread resource.
pub fn comment_thread_decoder() -> decode.Decoder(CommentThread) {
  use kind <- decode.optional_field(
    "kind",
    option.None,
    decode.optional(decode.string),
  )
  use etag <- decode.optional_field(
    "etag",
    option.None,
    decode.optional(decode.string),
  )
  use id <- decode.optional_field(
    "id",
    option.None,
    decode.optional(decode.string),
  )
  use snippet <- decode.optional_field(
    "snippet",
    option.None,
    decode.optional(comment_thread_snippet_decoder()),
  )
  use replies <- decode.optional_field(
    "replies",
    option.None,
    decode.optional(comment_thread_replies_decoder()),
  )
  decode.success(comment_thread.CommentThread(
    kind:,
    etag:,
    id:,
    snippet:,
    replies:,
  ))
}

fn comment_thread_snippet_decoder() -> decode.Decoder(CommentThreadSnippet) {
  use channel_id <- decode.optional_field(
    "channelId",
    option.None,
    decode.optional(decode.string),
  )
  use video_id <- decode.optional_field(
    "videoId",
    option.None,
    decode.optional(decode.string),
  )
  use top_level_comment <- decode.optional_field(
    "topLevelComment",
    option.None,
    decode.optional(comment_decoder.comment_decoder()),
  )
  use can_reply <- decode.optional_field(
    "canReply",
    option.None,
    decode.optional(decode.bool),
  )
  use total_reply_count <- decode.optional_field(
    "totalReplyCount",
    option.None,
    decode.optional(decode.int),
  )
  use is_public <- decode.optional_field(
    "isPublic",
    option.None,
    decode.optional(decode.bool),
  )
  decode.success(comment_thread.CommentThreadSnippet(
    channel_id:,
    video_id:,
    top_level_comment:,
    can_reply:,
    total_reply_count:,
    is_public:,
  ))
}

fn comment_thread_replies_decoder() -> decode.Decoder(CommentThreadReplies) {
  use comments <- decode.optional_field(
    "comments",
    [],
    decode.list(comment_decoder.comment_decoder()),
  )
  decode.success(comment_thread.CommentThreadReplies(comments:))
}
