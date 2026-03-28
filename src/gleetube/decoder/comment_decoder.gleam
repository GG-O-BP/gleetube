import gleam/dynamic/decode
import gleam/option
import gleetube/decoder/common_decoder
import gleetube/model/comment.{
  type Comment, type CommentAuthorChannelId, type CommentListResponse,
  type CommentSnippet,
}

/// Decoder for a CommentListResponse.
pub fn comment_list_response_decoder() -> decode.Decoder(CommentListResponse) {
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
    decode.list(comment_decoder()),
  )
  decode.success(comment.CommentListResponse(
    kind:,
    etag:,
    next_page_token:,
    prev_page_token:,
    page_info:,
    items:,
  ))
}

/// Decoder for a single Comment resource.
pub fn comment_decoder() -> decode.Decoder(Comment) {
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
    decode.optional(comment_snippet_decoder()),
  )
  decode.success(comment.Comment(kind:, etag:, id:, snippet:))
}

fn comment_snippet_decoder() -> decode.Decoder(CommentSnippet) {
  use author_display_name <- decode.optional_field(
    "authorDisplayName",
    option.None,
    decode.optional(decode.string),
  )
  use author_profile_image_url <- decode.optional_field(
    "authorProfileImageUrl",
    option.None,
    decode.optional(decode.string),
  )
  use author_channel_url <- decode.optional_field(
    "authorChannelUrl",
    option.None,
    decode.optional(decode.string),
  )
  use author_channel_id <- decode.optional_field(
    "authorChannelId",
    option.None,
    decode.optional(author_channel_id_decoder()),
  )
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
  use text_display <- decode.optional_field(
    "textDisplay",
    option.None,
    decode.optional(decode.string),
  )
  use text_original <- decode.optional_field(
    "textOriginal",
    option.None,
    decode.optional(decode.string),
  )
  use parent_id <- decode.optional_field(
    "parentId",
    option.None,
    decode.optional(decode.string),
  )
  use can_rate <- decode.optional_field(
    "canRate",
    option.None,
    decode.optional(decode.bool),
  )
  use viewer_rating <- decode.optional_field(
    "viewerRating",
    option.None,
    decode.optional(decode.string),
  )
  use like_count <- decode.optional_field(
    "likeCount",
    option.None,
    decode.optional(decode.int),
  )
  use moderation_status <- decode.optional_field(
    "moderationStatus",
    option.None,
    decode.optional(decode.string),
  )
  use published_at <- decode.optional_field(
    "publishedAt",
    option.None,
    decode.optional(decode.string),
  )
  use updated_at <- decode.optional_field(
    "updatedAt",
    option.None,
    decode.optional(decode.string),
  )
  decode.success(comment.CommentSnippet(
    author_display_name:,
    author_profile_image_url:,
    author_channel_url:,
    author_channel_id:,
    channel_id:,
    video_id:,
    text_display:,
    text_original:,
    parent_id:,
    can_rate:,
    viewer_rating:,
    like_count:,
    moderation_status:,
    published_at:,
    updated_at:,
  ))
}

fn author_channel_id_decoder() -> decode.Decoder(CommentAuthorChannelId) {
  use value <- decode.optional_field(
    "value",
    option.None,
    decode.optional(decode.string),
  )
  decode.success(comment.CommentAuthorChannelId(value:))
}
