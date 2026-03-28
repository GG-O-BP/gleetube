import gleam/json
import gleam/list
import gleam/option.{type Option}
import gleam/result
import gleam/string
import gleetube/client.{type Client}
import gleetube/decoder/comment_decoder
import gleetube/error.{type GleeTubeError}
import gleetube/model/comment.{type Comment, type CommentListResponse}
import gleetube/pagination
import gleetube/param

/// Valid part values for the comments resource.
pub type CommentPart {
  Id
  Snippet
}

/// Filter for comments.list.
pub type CommentFilter {
  ById(ids: List(String))
  ByParentId(parent_id: String)
}

/// Moderation status for comments.
pub type ModerationStatus {
  HeldForReview
  Published
  Rejected
}

/// Text format for comment display.
pub type TextFormat {
  Html
  PlainText
}

/// List comments matching the given filter.
pub fn list(
  client: Client,
  parts parts: List(CommentPart),
  filter filter: CommentFilter,
  max_results max_results: Option(Int),
  text_format text_format: Option(TextFormat),
  page_token page_token: Option(String),
) -> Result(CommentListResponse, GleeTubeError) {
  let params =
    []
    |> param.required("part", parts_to_string(parts))
    |> apply_filter(filter)
    |> param.optional_int("maxResults", max_results)
    |> apply_optional_text_format(text_format)
    |> param.optional_string("pageToken", page_token)

  client.get(
    client,
    "comments",
    params,
    comment_decoder.comment_list_response_decoder(),
  )
}

/// Fetch all comments across all pages.
pub fn list_all(
  client: Client,
  parts parts: List(CommentPart),
  filter filter: CommentFilter,
  text_format text_format: Option(TextFormat),
) -> Result(List(Comment), GleeTubeError) {
  let fetch = fn(token) {
    use resp <- result.try(list(
      client,
      parts:,
      filter:,
      max_results: option.Some(50),
      text_format:,
      page_token: token,
    ))
    Ok(pagination.Page(items: resp.items, next_page_token: resp.next_page_token))
  }
  pagination.list_all(fetch)
}

/// Insert a new comment (reply to an existing comment).
pub fn insert(
  client: Client,
  parts parts: List(CommentPart),
  body body: json.Json,
) -> Result(Comment, GleeTubeError) {
  let params =
    []
    |> param.required("part", parts_to_string(parts))

  client.post(
    client,
    "comments",
    params,
    body,
    comment_decoder.comment_decoder(),
  )
}

/// Update a comment.
pub fn update(
  client: Client,
  parts parts: List(CommentPart),
  body body: json.Json,
) -> Result(Comment, GleeTubeError) {
  let params =
    []
    |> param.required("part", parts_to_string(parts))

  client.put(
    client,
    "comments",
    params,
    body,
    comment_decoder.comment_decoder(),
  )
}

/// Mark a comment as spam (deprecated as of 2023-09-12).
pub fn mark_as_spam(
  client: Client,
  comment_id comment_id: String,
) -> Result(Nil, GleeTubeError) {
  let params =
    []
    |> param.required("id", comment_id)

  client.post_no_content(client, "comments/markAsSpam", params, json.object([]))
}

/// Set the moderation status of one or more comments.
pub fn set_moderation_status(
  client: Client,
  comment_ids comment_ids: List(String),
  moderation_status moderation_status: ModerationStatus,
  ban_author ban_author: Option(Bool),
) -> Result(Nil, GleeTubeError) {
  let params =
    []
    |> param.required("id", string.join(comment_ids, ","))
    |> param.required(
      "moderationStatus",
      moderation_status_to_string(moderation_status),
    )
    |> param.optional_bool("banAuthor", ban_author)

  client.post_no_content(
    client,
    "comments/setModerationStatus",
    params,
    json.object([]),
  )
}

/// Delete a comment.
pub fn delete(
  client: Client,
  comment_id comment_id: String,
) -> Result(Nil, GleeTubeError) {
  let params =
    []
    |> param.required("id", comment_id)

  client.delete(client, "comments", params)
}

fn parts_to_string(parts: List(CommentPart)) -> String {
  list.map(parts, part_to_string) |> string.join(",")
}

fn part_to_string(part: CommentPart) -> String {
  case part {
    Id -> "id"
    Snippet -> "snippet"
  }
}

fn apply_filter(
  params: List(#(String, String)),
  filter: CommentFilter,
) -> List(#(String, String)) {
  case filter {
    ById(ids) -> param.required(params, "id", string.join(ids, ","))
    ByParentId(parent_id) -> param.required(params, "parentId", parent_id)
  }
}

fn moderation_status_to_string(status: ModerationStatus) -> String {
  case status {
    HeldForReview -> "heldForReview"
    Published -> "published"
    Rejected -> "rejected"
  }
}

fn apply_optional_text_format(
  params: List(#(String, String)),
  tf: Option(TextFormat),
) -> List(#(String, String)) {
  case tf {
    option.Some(Html) -> [#("textFormat", "html"), ..params]
    option.Some(PlainText) -> [#("textFormat", "plainText"), ..params]
    option.None -> params
  }
}
