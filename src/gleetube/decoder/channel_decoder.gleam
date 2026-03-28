import gleam/dynamic/decode
import gleam/option
import gleetube/decoder/common_decoder
import gleetube/model/channel.{
  type BrandingChannel, type BrandingImage, type Channel,
  type ChannelBrandingSettings, type ChannelContentDetails,
  type ChannelContentOwnerDetails, type ChannelListResponse, type ChannelSnippet,
  type ChannelStatistics, type ChannelStatus, type ChannelTopicDetails,
  type RelatedPlaylists,
}

/// Decoder for a ChannelListResponse.
pub fn channel_list_response_decoder() -> decode.Decoder(ChannelListResponse) {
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
    decode.list(channel_decoder()),
  )
  decode.success(channel.ChannelListResponse(
    kind:,
    etag:,
    next_page_token:,
    prev_page_token:,
    page_info:,
    items:,
  ))
}

/// Decoder for a single Channel resource.
pub fn channel_decoder() -> decode.Decoder(Channel) {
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
    decode.optional(channel_snippet_decoder()),
  )
  use content_details <- decode.optional_field(
    "contentDetails",
    option.None,
    decode.optional(channel_content_details_decoder()),
  )
  use statistics <- decode.optional_field(
    "statistics",
    option.None,
    decode.optional(channel_statistics_decoder()),
  )
  use topic_details <- decode.optional_field(
    "topicDetails",
    option.None,
    decode.optional(channel_topic_details_decoder()),
  )
  use status <- decode.optional_field(
    "status",
    option.None,
    decode.optional(channel_status_decoder()),
  )
  use branding_settings <- decode.optional_field(
    "brandingSettings",
    option.None,
    decode.optional(channel_branding_settings_decoder()),
  )
  use content_owner_details <- decode.optional_field(
    "contentOwnerDetails",
    option.None,
    decode.optional(channel_content_owner_details_decoder()),
  )
  use localizations <- decode.optional_field(
    "localizations",
    option.None,
    decode.optional(decode.dict(
      decode.string,
      common_decoder.localized_decoder(),
    )),
  )
  decode.success(channel.Channel(
    kind:,
    etag:,
    id:,
    snippet:,
    content_details:,
    statistics:,
    topic_details:,
    status:,
    branding_settings:,
    content_owner_details:,
    localizations:,
  ))
}

fn channel_snippet_decoder() -> decode.Decoder(ChannelSnippet) {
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
  use custom_url <- decode.optional_field(
    "customUrl",
    option.None,
    decode.optional(decode.string),
  )
  use published_at <- decode.optional_field(
    "publishedAt",
    option.None,
    decode.optional(decode.string),
  )
  use thumbnails <- decode.optional_field(
    "thumbnails",
    option.None,
    decode.optional(common_decoder.thumbnails_decoder()),
  )
  use default_language <- decode.optional_field(
    "defaultLanguage",
    option.None,
    decode.optional(decode.string),
  )
  use localized <- decode.optional_field(
    "localized",
    option.None,
    decode.optional(common_decoder.localized_decoder()),
  )
  use country <- decode.optional_field(
    "country",
    option.None,
    decode.optional(decode.string),
  )
  decode.success(channel.ChannelSnippet(
    title:,
    description:,
    custom_url:,
    published_at:,
    thumbnails:,
    default_language:,
    localized:,
    country:,
  ))
}

fn channel_content_details_decoder() -> decode.Decoder(ChannelContentDetails) {
  use related_playlists <- decode.optional_field(
    "relatedPlaylists",
    option.None,
    decode.optional(related_playlists_decoder()),
  )
  decode.success(channel.ChannelContentDetails(related_playlists:))
}

fn related_playlists_decoder() -> decode.Decoder(RelatedPlaylists) {
  use likes <- decode.optional_field(
    "likes",
    option.None,
    decode.optional(decode.string),
  )
  use uploads <- decode.optional_field(
    "uploads",
    option.None,
    decode.optional(decode.string),
  )
  decode.success(channel.RelatedPlaylists(likes:, uploads:))
}

fn channel_statistics_decoder() -> decode.Decoder(ChannelStatistics) {
  use view_count <- decode.optional_field(
    "viewCount",
    option.None,
    decode.optional(decode.string),
  )
  use subscriber_count <- decode.optional_field(
    "subscriberCount",
    option.None,
    decode.optional(decode.string),
  )
  use hidden_subscriber_count <- decode.optional_field(
    "hiddenSubscriberCount",
    option.None,
    decode.optional(decode.bool),
  )
  use video_count <- decode.optional_field(
    "videoCount",
    option.None,
    decode.optional(decode.string),
  )
  decode.success(channel.ChannelStatistics(
    view_count:,
    subscriber_count:,
    hidden_subscriber_count:,
    video_count:,
  ))
}

fn channel_topic_details_decoder() -> decode.Decoder(ChannelTopicDetails) {
  use topic_ids <- decode.optional_field(
    "topicIds",
    option.None,
    decode.optional(decode.list(decode.string)),
  )
  use topic_categories <- decode.optional_field(
    "topicCategories",
    option.None,
    decode.optional(decode.list(decode.string)),
  )
  decode.success(channel.ChannelTopicDetails(topic_ids:, topic_categories:))
}

fn channel_status_decoder() -> decode.Decoder(ChannelStatus) {
  use privacy_status <- decode.optional_field(
    "privacyStatus",
    option.None,
    decode.optional(decode.string),
  )
  use is_linked <- decode.optional_field(
    "isLinked",
    option.None,
    decode.optional(decode.bool),
  )
  use long_uploads_status <- decode.optional_field(
    "longUploadsStatus",
    option.None,
    decode.optional(decode.string),
  )
  use made_for_kids <- decode.optional_field(
    "madeForKids",
    option.None,
    decode.optional(decode.bool),
  )
  use self_declared_made_for_kids <- decode.optional_field(
    "selfDeclaredMadeForKids",
    option.None,
    decode.optional(decode.bool),
  )
  decode.success(channel.ChannelStatus(
    privacy_status:,
    is_linked:,
    long_uploads_status:,
    made_for_kids:,
    self_declared_made_for_kids:,
  ))
}

fn channel_branding_settings_decoder() -> decode.Decoder(
  ChannelBrandingSettings,
) {
  use ch <- decode.optional_field(
    "channel",
    option.None,
    decode.optional(branding_channel_decoder()),
  )
  use image <- decode.optional_field(
    "image",
    option.None,
    decode.optional(branding_image_decoder()),
  )
  decode.success(channel.ChannelBrandingSettings(channel: ch, image:))
}

fn branding_channel_decoder() -> decode.Decoder(BrandingChannel) {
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
  use keywords <- decode.optional_field(
    "keywords",
    option.None,
    decode.optional(decode.string),
  )
  use default_tab <- decode.optional_field(
    "defaultTab",
    option.None,
    decode.optional(decode.string),
  )
  use tracking_analytics_account_id <- decode.optional_field(
    "trackingAnalyticsAccountId",
    option.None,
    decode.optional(decode.string),
  )
  use unsubscribed_trailer <- decode.optional_field(
    "unsubscribedTrailer",
    option.None,
    decode.optional(decode.string),
  )
  use default_language <- decode.optional_field(
    "defaultLanguage",
    option.None,
    decode.optional(decode.string),
  )
  use country <- decode.optional_field(
    "country",
    option.None,
    decode.optional(decode.string),
  )
  decode.success(channel.BrandingChannel(
    title:,
    description:,
    keywords:,
    default_tab:,
    tracking_analytics_account_id:,
    unsubscribed_trailer:,
    default_language:,
    country:,
  ))
}

fn branding_image_decoder() -> decode.Decoder(BrandingImage) {
  use banner_external_url <- decode.optional_field(
    "bannerExternalUrl",
    option.None,
    decode.optional(decode.string),
  )
  decode.success(channel.BrandingImage(banner_external_url:))
}

fn channel_content_owner_details_decoder() -> decode.Decoder(
  ChannelContentOwnerDetails,
) {
  use content_owner <- decode.optional_field(
    "contentOwner",
    option.None,
    decode.optional(decode.string),
  )
  use time_linked <- decode.optional_field(
    "timeLinked",
    option.None,
    decode.optional(decode.string),
  )
  decode.success(channel.ChannelContentOwnerDetails(
    content_owner:,
    time_linked:,
  ))
}
