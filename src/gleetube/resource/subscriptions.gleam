import gleam/json
import gleam/list
import gleam/option.{type Option}
import gleam/result
import gleam/string
import gleetube/client.{type Client}
import gleetube/decoder/subscription_decoder
import gleetube/error.{type GleeTubeError}
import gleetube/model/subscription.{
  type Subscription, type SubscriptionListResponse,
}
import gleetube/pagination
import gleetube/param

/// Valid part values for the subscriptions resource.
pub type SubscriptionPart {
  ContentDetails
  Id
  Snippet
  SubscriberSnippet
}

/// Filter for subscriptions.list.
pub type SubscriptionFilter {
  ByChannelId(channel_id: String)
  ById(ids: List(String))
  Mine
  MyRecentSubscribers
  MySubscribers
}

/// Order for subscription list results.
pub type SubscriptionOrder {
  Alphabetical
  Relevance
  Unread
}

/// List subscriptions matching the given filter.
pub fn list(
  client: Client,
  parts parts: List(SubscriptionPart),
  filter filter: SubscriptionFilter,
  for_channel_id for_channel_id: Option(String),
  max_results max_results: Option(Int),
  on_behalf_of_content_owner on_behalf_of_content_owner: Option(String),
  on_behalf_of_content_owner_channel on_behalf_of_content_owner_channel: Option(
    String,
  ),
  order order: Option(SubscriptionOrder),
  page_token page_token: Option(String),
) -> Result(SubscriptionListResponse, GleeTubeError) {
  let params =
    []
    |> param.required("part", parts_to_string(parts))
    |> apply_filter(filter)
    |> param.optional_string("forChannelId", for_channel_id)
    |> param.optional_int("maxResults", max_results)
    |> param.optional_string(
      "onBehalfOfContentOwner",
      on_behalf_of_content_owner,
    )
    |> param.optional_string(
      "onBehalfOfContentOwnerChannel",
      on_behalf_of_content_owner_channel,
    )
    |> apply_optional_order(order)
    |> param.optional_string("pageToken", page_token)

  client.get(
    client,
    "subscriptions",
    params,
    subscription_decoder.subscription_list_response_decoder(),
  )
}

/// Fetch all subscriptions across all pages.
pub fn list_all(
  client: Client,
  parts parts: List(SubscriptionPart),
  filter filter: SubscriptionFilter,
  for_channel_id for_channel_id: Option(String),
  on_behalf_of_content_owner on_behalf_of_content_owner: Option(String),
  on_behalf_of_content_owner_channel on_behalf_of_content_owner_channel: Option(
    String,
  ),
  order order: Option(SubscriptionOrder),
) -> Result(List(Subscription), GleeTubeError) {
  let fetch = fn(token) {
    use resp <- result.try(list(
      client,
      parts:,
      filter:,
      for_channel_id:,
      max_results: option.Some(50),
      on_behalf_of_content_owner:,
      on_behalf_of_content_owner_channel:,
      order:,
      page_token: token,
    ))
    Ok(pagination.Page(items: resp.items, next_page_token: resp.next_page_token))
  }
  pagination.list_all(fetch)
}

/// Insert a new subscription.
pub fn insert(
  client: Client,
  parts parts: List(SubscriptionPart),
  body body: json.Json,
) -> Result(Subscription, GleeTubeError) {
  let params =
    []
    |> param.required("part", parts_to_string(parts))

  client.post(
    client,
    "subscriptions",
    params,
    body,
    subscription_decoder.subscription_decoder(),
  )
}

/// Delete a subscription.
pub fn delete(
  client: Client,
  subscription_id subscription_id: String,
) -> Result(Nil, GleeTubeError) {
  let params =
    []
    |> param.required("id", subscription_id)

  client.delete(client, "subscriptions", params)
}

fn parts_to_string(parts: List(SubscriptionPart)) -> String {
  list.map(parts, part_to_string) |> string.join(",")
}

fn part_to_string(part: SubscriptionPart) -> String {
  case part {
    ContentDetails -> "contentDetails"
    Id -> "id"
    Snippet -> "snippet"
    SubscriberSnippet -> "subscriberSnippet"
  }
}

fn apply_filter(
  params: List(#(String, String)),
  filter: SubscriptionFilter,
) -> List(#(String, String)) {
  case filter {
    ByChannelId(channel_id) -> param.required(params, "channelId", channel_id)
    ById(ids) -> param.required(params, "id", string.join(ids, ","))
    Mine -> param.required(params, "mine", "true")
    MyRecentSubscribers -> param.required(params, "myRecentSubscribers", "true")
    MySubscribers -> param.required(params, "mySubscribers", "true")
  }
}

fn apply_optional_order(
  params: List(#(String, String)),
  order: Option(SubscriptionOrder),
) -> List(#(String, String)) {
  case order {
    option.Some(Alphabetical) -> [#("order", "alphabetical"), ..params]
    option.Some(Relevance) -> [#("order", "relevance"), ..params]
    option.Some(Unread) -> [#("order", "unread"), ..params]
    option.None -> params
  }
}
