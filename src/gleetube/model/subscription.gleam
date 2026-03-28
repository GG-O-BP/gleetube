import gleam/option.{type Option}
import gleetube/model/common.{type PageInfo, type ResourceId, type Thumbnails}

/// Subscription snippet.
pub type SubscriptionSnippet {
  SubscriptionSnippet(
    published_at: Option(String),
    channel_title: Option(String),
    title: Option(String),
    description: Option(String),
    resource_id: Option(ResourceId),
    channel_id: Option(String),
    thumbnails: Option(Thumbnails),
  )
}

/// Subscription content details.
pub type SubscriptionContentDetails {
  SubscriptionContentDetails(
    total_item_count: Option(Int),
    new_item_count: Option(Int),
    activity_type: Option(String),
  )
}

/// Subscription subscriber snippet.
pub type SubscriptionSubscriberSnippet {
  SubscriptionSubscriberSnippet(
    title: Option(String),
    description: Option(String),
    channel_id: Option(String),
    thumbnails: Option(Thumbnails),
  )
}

/// A YouTube subscription resource.
pub type Subscription {
  Subscription(
    kind: Option(String),
    etag: Option(String),
    id: Option(String),
    snippet: Option(SubscriptionSnippet),
    content_details: Option(SubscriptionContentDetails),
    subscriber_snippet: Option(SubscriptionSubscriberSnippet),
  )
}

/// Response from subscriptions.list API call.
pub type SubscriptionListResponse {
  SubscriptionListResponse(
    kind: Option(String),
    etag: Option(String),
    next_page_token: Option(String),
    prev_page_token: Option(String),
    page_info: Option(PageInfo),
    items: List(Subscription),
  )
}
