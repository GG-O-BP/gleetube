import gleam/json
import gleam/list
import gleam/option.{type Option}
import gleam/result
import gleam/string
import gleetube/client.{type Client}
import gleetube/decoder/comment_thread_decoder
import gleetube/error.{type GleeTubeError}
import gleetube/model/comment_thread.{
  type CommentThread, type CommentThreadListResponse,
}
import gleetube/pagination
import gleetube/param

/// Valid part values for the commentThreads resource.
pub type CommentThreadPart {
  Id
  Snippet
  Replies
}

/// Filter for commentThreads.list.
pub type CommentThreadFilter {
  ByAllThreadsRelatedToChannelId(channel_id: String)
  ByChannelId(channel_id: String)
  ById(ids: List(String))
  ByVideoId(video_id: String)
}

/// Order for comment threads.
pub type CommentThreadOrder {
  Time
  Relevance
}

/// List comment threads matching the given filter.
pub fn list(
  client: Client,
  parts parts: List(CommentThreadPart),
  filter filter: CommentThreadFilter,
  max_results max_results: Option(Int),
  moderation_status moderation_status: Option(String),
  order order: Option(CommentThreadOrder),
  page_token page_token: Option(String),
  search_terms search_terms: Option(String),
  text_format text_format: Option(String),
) -> Result(CommentThreadListResponse, GleeTubeError) {
  let params =
    []
    |> param.required("part", parts_to_string(parts))
    |> apply_filter(filter)
    |> param.optional_int("maxResults", max_results)
    |> param.optional_string("moderationStatus", moderation_status)
    |> apply_optional_order(order)
    |> param.optional_string("pageToken", page_token)
    |> param.optional_string("searchTerms", search_terms)
    |> param.optional_string("textFormat", text_format)

  client.get(
    client,
    "commentThreads",
    params,
    comment_thread_decoder.comment_thread_list_response_decoder(),
  )
}

/// Fetch all comment threads across all pages.
pub fn list_all(
  client: Client,
  parts parts: List(CommentThreadPart),
  filter filter: CommentThreadFilter,
  moderation_status moderation_status: Option(String),
  order order: Option(CommentThreadOrder),
  search_terms search_terms: Option(String),
  text_format text_format: Option(String),
) -> Result(List(CommentThread), GleeTubeError) {
  let fetch = fn(token) {
    use resp <- result.try(list(
      client,
      parts:,
      filter:,
      max_results: option.Some(50),
      moderation_status:,
      order:,
      page_token: token,
      search_terms:,
      text_format:,
    ))
    Ok(pagination.Page(items: resp.items, next_page_token: resp.next_page_token))
  }
  pagination.list_all(fetch)
}

/// Insert a new comment thread (top-level comment on a video).
pub fn insert(
  client: Client,
  parts parts: List(CommentThreadPart),
  body body: json.Json,
) -> Result(CommentThread, GleeTubeError) {
  let params =
    []
    |> param.required("part", parts_to_string(parts))

  client.post(
    client,
    "commentThreads",
    params,
    body,
    comment_thread_decoder.comment_thread_decoder(),
  )
}

fn parts_to_string(parts: List(CommentThreadPart)) -> String {
  list.map(parts, part_to_string) |> string.join(",")
}

fn part_to_string(part: CommentThreadPart) -> String {
  case part {
    Id -> "id"
    Snippet -> "snippet"
    Replies -> "replies"
  }
}

fn apply_filter(
  params: List(#(String, String)),
  filter: CommentThreadFilter,
) -> List(#(String, String)) {
  case filter {
    ByAllThreadsRelatedToChannelId(channel_id) ->
      param.required(params, "allThreadsRelatedToChannelId", channel_id)
    ByChannelId(channel_id) -> param.required(params, "channelId", channel_id)
    ById(ids) -> param.required(params, "id", string.join(ids, ","))
    ByVideoId(video_id) -> param.required(params, "videoId", video_id)
  }
}

fn apply_optional_order(
  params: List(#(String, String)),
  order: Option(CommentThreadOrder),
) -> List(#(String, String)) {
  case order {
    option.Some(Time) -> [#("order", "time"), ..params]
    option.Some(Relevance) -> [#("order", "relevance"), ..params]
    option.None -> params
  }
}
