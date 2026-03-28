import gleam/dynamic/decode
import gleam/option
import gleetube/decoder/common_decoder
import gleetube/model/activity.{
  type Activity, type ActivityContentDetails,
  type ActivityContentDetailsBulletin, type ActivityContentDetailsChannelItem,
  type ActivityContentDetailsComment, type ActivityContentDetailsFavorite,
  type ActivityContentDetailsLike, type ActivityContentDetailsPlaylistItem,
  type ActivityContentDetailsRecommendation, type ActivityContentDetailsSocial,
  type ActivityContentDetailsSubscription, type ActivityContentDetailsUpload,
  type ActivityListResponse, type ActivitySnippet,
}

/// Decoder for an ActivityListResponse.
pub fn activity_list_response_decoder() -> decode.Decoder(ActivityListResponse) {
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
    decode.list(activity_decoder()),
  )
  decode.success(activity.ActivityListResponse(
    kind:,
    etag:,
    next_page_token:,
    prev_page_token:,
    page_info:,
    items:,
  ))
}

/// Decoder for a single Activity resource.
pub fn activity_decoder() -> decode.Decoder(Activity) {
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
    decode.optional(activity_snippet_decoder()),
  )
  use content_details <- decode.optional_field(
    "contentDetails",
    option.None,
    decode.optional(activity_content_details_decoder()),
  )
  decode.success(activity.Activity(
    kind:,
    etag:,
    id:,
    snippet:,
    content_details:,
  ))
}

fn activity_snippet_decoder() -> decode.Decoder(ActivitySnippet) {
  use published_at <- decode.optional_field(
    "publishedAt",
    option.None,
    decode.optional(decode.string),
  )
  use channel_id <- decode.optional_field(
    "channelId",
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
  use thumbnails <- decode.optional_field(
    "thumbnails",
    option.None,
    decode.optional(common_decoder.thumbnails_decoder()),
  )
  use channel_title <- decode.optional_field(
    "channelTitle",
    option.None,
    decode.optional(decode.string),
  )
  use type_ <- decode.optional_field(
    "type",
    option.None,
    decode.optional(decode.string),
  )
  use group_id <- decode.optional_field(
    "groupId",
    option.None,
    decode.optional(decode.string),
  )
  decode.success(activity.ActivitySnippet(
    published_at:,
    channel_id:,
    title:,
    description:,
    thumbnails:,
    channel_title:,
    type_:,
    group_id:,
  ))
}

fn activity_content_details_decoder() -> decode.Decoder(ActivityContentDetails) {
  use upload <- decode.optional_field(
    "upload",
    option.None,
    decode.optional(upload_decoder()),
  )
  use like <- decode.optional_field(
    "like",
    option.None,
    decode.optional(like_decoder()),
  )
  use favorite <- decode.optional_field(
    "favorite",
    option.None,
    decode.optional(favorite_decoder()),
  )
  use comment <- decode.optional_field(
    "comment",
    option.None,
    decode.optional(comment_decoder()),
  )
  use subscription <- decode.optional_field(
    "subscription",
    option.None,
    decode.optional(subscription_decoder()),
  )
  use playlist_item <- decode.optional_field(
    "playlistItem",
    option.None,
    decode.optional(playlist_item_decoder()),
  )
  use recommendation <- decode.optional_field(
    "recommendation",
    option.None,
    decode.optional(recommendation_decoder()),
  )
  use bulletin <- decode.optional_field(
    "bulletin",
    option.None,
    decode.optional(bulletin_decoder()),
  )
  use social <- decode.optional_field(
    "social",
    option.None,
    decode.optional(social_decoder()),
  )
  use channel_item <- decode.optional_field(
    "channelItem",
    option.None,
    decode.optional(channel_item_decoder()),
  )
  decode.success(activity.ActivityContentDetails(
    upload:,
    like:,
    favorite:,
    comment:,
    subscription:,
    playlist_item:,
    recommendation:,
    bulletin:,
    social:,
    channel_item:,
  ))
}

fn upload_decoder() -> decode.Decoder(ActivityContentDetailsUpload) {
  use video_id <- decode.optional_field(
    "videoId",
    option.None,
    decode.optional(decode.string),
  )
  decode.success(activity.ActivityContentDetailsUpload(video_id:))
}

fn like_decoder() -> decode.Decoder(ActivityContentDetailsLike) {
  use resource_id <- decode.optional_field(
    "resourceId",
    option.None,
    decode.optional(common_decoder.resource_id_decoder()),
  )
  decode.success(activity.ActivityContentDetailsLike(resource_id:))
}

fn favorite_decoder() -> decode.Decoder(ActivityContentDetailsFavorite) {
  use resource_id <- decode.optional_field(
    "resourceId",
    option.None,
    decode.optional(common_decoder.resource_id_decoder()),
  )
  decode.success(activity.ActivityContentDetailsFavorite(resource_id:))
}

fn comment_decoder() -> decode.Decoder(ActivityContentDetailsComment) {
  use resource_id <- decode.optional_field(
    "resourceId",
    option.None,
    decode.optional(common_decoder.resource_id_decoder()),
  )
  decode.success(activity.ActivityContentDetailsComment(resource_id:))
}

fn subscription_decoder() -> decode.Decoder(ActivityContentDetailsSubscription) {
  use resource_id <- decode.optional_field(
    "resourceId",
    option.None,
    decode.optional(common_decoder.resource_id_decoder()),
  )
  decode.success(activity.ActivityContentDetailsSubscription(resource_id:))
}

fn playlist_item_decoder() -> decode.Decoder(ActivityContentDetailsPlaylistItem) {
  use resource_id <- decode.optional_field(
    "resourceId",
    option.None,
    decode.optional(common_decoder.resource_id_decoder()),
  )
  use playlist_id <- decode.optional_field(
    "playlistId",
    option.None,
    decode.optional(decode.string),
  )
  use playlist_item_id <- decode.optional_field(
    "playlistItemId",
    option.None,
    decode.optional(decode.string),
  )
  decode.success(activity.ActivityContentDetailsPlaylistItem(
    resource_id:,
    playlist_id:,
    playlist_item_id:,
  ))
}

fn recommendation_decoder() -> decode.Decoder(
  ActivityContentDetailsRecommendation,
) {
  use resource_id <- decode.optional_field(
    "resourceId",
    option.None,
    decode.optional(common_decoder.resource_id_decoder()),
  )
  use reason <- decode.optional_field(
    "reason",
    option.None,
    decode.optional(decode.string),
  )
  use seed_resource_id <- decode.optional_field(
    "seedResourceId",
    option.None,
    decode.optional(common_decoder.resource_id_decoder()),
  )
  decode.success(activity.ActivityContentDetailsRecommendation(
    resource_id:,
    reason:,
    seed_resource_id:,
  ))
}

fn bulletin_decoder() -> decode.Decoder(ActivityContentDetailsBulletin) {
  use resource_id <- decode.optional_field(
    "resourceId",
    option.None,
    decode.optional(common_decoder.resource_id_decoder()),
  )
  decode.success(activity.ActivityContentDetailsBulletin(resource_id:))
}

fn social_decoder() -> decode.Decoder(ActivityContentDetailsSocial) {
  use type_ <- decode.optional_field(
    "type",
    option.None,
    decode.optional(decode.string),
  )
  use resource_id <- decode.optional_field(
    "resourceId",
    option.None,
    decode.optional(common_decoder.resource_id_decoder()),
  )
  use author <- decode.optional_field(
    "author",
    option.None,
    decode.optional(decode.string),
  )
  use reference_url <- decode.optional_field(
    "referenceUrl",
    option.None,
    decode.optional(decode.string),
  )
  use image_url <- decode.optional_field(
    "imageUrl",
    option.None,
    decode.optional(decode.string),
  )
  decode.success(activity.ActivityContentDetailsSocial(
    type_:,
    resource_id:,
    author:,
    reference_url:,
    image_url:,
  ))
}

fn channel_item_decoder() -> decode.Decoder(ActivityContentDetailsChannelItem) {
  use resource_id <- decode.optional_field(
    "resourceId",
    option.None,
    decode.optional(common_decoder.resource_id_decoder()),
  )
  decode.success(activity.ActivityContentDetailsChannelItem(resource_id:))
}
