import gleam/dynamic/decode
import gleam/option
import gleetube/decoder/common_decoder
import gleetube/model/subscription.{
  type Subscription, type SubscriptionContentDetails,
  type SubscriptionListResponse, type SubscriptionSnippet,
  type SubscriptionSubscriberSnippet,
}

/// Decoder for a SubscriptionListResponse.
pub fn subscription_list_response_decoder() -> decode.Decoder(
  SubscriptionListResponse,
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
    decode.list(subscription_decoder()),
  )
  decode.success(subscription.SubscriptionListResponse(
    kind:,
    etag:,
    next_page_token:,
    prev_page_token:,
    page_info:,
    items:,
  ))
}

/// Decoder for a single Subscription resource.
pub fn subscription_decoder() -> decode.Decoder(Subscription) {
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
    decode.optional(subscription_snippet_decoder()),
  )
  use content_details <- decode.optional_field(
    "contentDetails",
    option.None,
    decode.optional(subscription_content_details_decoder()),
  )
  use subscriber_snippet <- decode.optional_field(
    "subscriberSnippet",
    option.None,
    decode.optional(subscription_subscriber_snippet_decoder()),
  )
  decode.success(subscription.Subscription(
    kind:,
    etag:,
    id:,
    snippet:,
    content_details:,
    subscriber_snippet:,
  ))
}

fn subscription_snippet_decoder() -> decode.Decoder(SubscriptionSnippet) {
  use published_at <- decode.optional_field(
    "publishedAt",
    option.None,
    decode.optional(decode.string),
  )
  use channel_title <- decode.optional_field(
    "channelTitle",
    option.None,
    decode.optional(decode.string),
  )
  use title <- decode.optional_field(
    "title",
    option.None,
    decode.optional(decode.string),
  )
  use description <- decode.optional_field(
    "description",
    option.None,
    decode.optional(decode.string),
  )
  use resource_id <- decode.optional_field(
    "resourceId",
    option.None,
    decode.optional(common_decoder.resource_id_decoder()),
  )
  use channel_id <- decode.optional_field(
    "channelId",
    option.None,
    decode.optional(decode.string),
  )
  use thumbnails <- decode.optional_field(
    "thumbnails",
    option.None,
    decode.optional(common_decoder.thumbnails_decoder()),
  )
  decode.success(subscription.SubscriptionSnippet(
    published_at:,
    channel_title:,
    title:,
    description:,
    resource_id:,
    channel_id:,
    thumbnails:,
  ))
}

fn subscription_content_details_decoder() -> decode.Decoder(
  SubscriptionContentDetails,
) {
  use total_item_count <- decode.optional_field(
    "totalItemCount",
    option.None,
    decode.optional(decode.int),
  )
  use new_item_count <- decode.optional_field(
    "newItemCount",
    option.None,
    decode.optional(decode.int),
  )
  use activity_type <- decode.optional_field(
    "activityType",
    option.None,
    decode.optional(decode.string),
  )
  decode.success(subscription.SubscriptionContentDetails(
    total_item_count:,
    new_item_count:,
    activity_type:,
  ))
}

fn subscription_subscriber_snippet_decoder() -> decode.Decoder(
  SubscriptionSubscriberSnippet,
) {
  use title <- decode.optional_field(
    "title",
    option.None,
    decode.optional(decode.string),
  )
  use description <- decode.optional_field(
    "description",
    option.None,
    decode.optional(decode.string),
  )
  use channel_id <- decode.optional_field(
    "channelId",
    option.None,
    decode.optional(decode.string),
  )
  use thumbnails <- decode.optional_field(
    "thumbnails",
    option.None,
    decode.optional(common_decoder.thumbnails_decoder()),
  )
  decode.success(subscription.SubscriptionSubscriberSnippet(
    title:,
    description:,
    channel_id:,
    thumbnails:,
  ))
}
