import gleam/list
import gleam/option.{type Option}
import gleam/result
import gleam/string
import gleetube/client.{type Client}
import gleetube/decoder/activity_decoder
import gleetube/error.{type GleeTubeError}
import gleetube/model/activity.{type Activity, type ActivityListResponse}
import gleetube/pagination
import gleetube/param

pub type ActivityPart {
  Snippet
  ContentDetails
}

pub type ActivityFilter {
  ByChannelId(channel_id: String)
  Mine
}

pub fn list(
  client: Client,
  parts parts: List(ActivityPart),
  filter filter: ActivityFilter,
  max_results max_results: Option(Int),
  page_token page_token: Option(String),
  published_after published_after: Option(String),
  published_before published_before: Option(String),
  region_code region_code: Option(String),
) -> Result(ActivityListResponse, GleeTubeError) {
  let params =
    []
    |> param.required("part", parts_to_string(parts))
    |> apply_filter(filter)
    |> param.optional_int("maxResults", max_results)
    |> param.optional_string("pageToken", page_token)
    |> param.optional_string("publishedAfter", published_after)
    |> param.optional_string("publishedBefore", published_before)
    |> param.optional_string("regionCode", region_code)

  client.get(
    client,
    "activities",
    params,
    activity_decoder.activity_list_response_decoder(),
  )
}

/// Fetch all activities across all pages.
pub fn list_all(
  client: Client,
  parts parts: List(ActivityPart),
  filter filter: ActivityFilter,
  published_after published_after: Option(String),
  published_before published_before: Option(String),
  region_code region_code: Option(String),
) -> Result(List(Activity), GleeTubeError) {
  let fetch = fn(token) {
    use resp <- result.try(list(
      client,
      parts:,
      filter:,
      max_results: option.Some(50),
      page_token: token,
      published_after:,
      published_before:,
      region_code:,
    ))
    Ok(pagination.Page(items: resp.items, next_page_token: resp.next_page_token))
  }
  pagination.list_all(fetch)
}

fn parts_to_string(parts: List(ActivityPart)) -> String {
  list.map(parts, part_to_string) |> string.join(",")
}

fn part_to_string(p: ActivityPart) -> String {
  case p {
    Snippet -> "snippet"
    ContentDetails -> "contentDetails"
  }
}

fn apply_filter(
  params: List(#(String, String)),
  f: ActivityFilter,
) -> List(#(String, String)) {
  case f {
    ByChannelId(id) -> param.required(params, "channelId", id)
    Mine -> param.required(params, "mine", "true")
  }
}
