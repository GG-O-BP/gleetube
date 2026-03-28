import gleam/dict.{type Dict}
import gleam/option.{type Option}
import gleetube/model/common.{type Localized, type PageInfo, type Thumbnails}

/// A YouTube channel resource.
pub type Channel {
  Channel(
    kind: Option(String),
    etag: Option(String),
    id: Option(String),
    snippet: Option(ChannelSnippet),
    content_details: Option(ChannelContentDetails),
    statistics: Option(ChannelStatistics),
    topic_details: Option(ChannelTopicDetails),
    status: Option(ChannelStatus),
    branding_settings: Option(ChannelBrandingSettings),
    content_owner_details: Option(ChannelContentOwnerDetails),
    localizations: Option(Dict(String, Localized)),
  )
}

/// Channel snippet containing basic metadata.
pub type ChannelSnippet {
  ChannelSnippet(
    title: Option(String),
    description: Option(String),
    custom_url: Option(String),
    published_at: Option(String),
    thumbnails: Option(Thumbnails),
    default_language: Option(String),
    localized: Option(Localized),
    country: Option(String),
  )
}

/// Channel content details with related playlists.
pub type ChannelContentDetails {
  ChannelContentDetails(related_playlists: Option(RelatedPlaylists))
}

/// Related playlists for a channel (uploads, likes).
pub type RelatedPlaylists {
  RelatedPlaylists(likes: Option(String), uploads: Option(String))
}

/// Channel statistics (counts returned as strings by the API).
pub type ChannelStatistics {
  ChannelStatistics(
    view_count: Option(String),
    subscriber_count: Option(String),
    hidden_subscriber_count: Option(Bool),
    video_count: Option(String),
  )
}

/// Channel topic details with topic IDs and categories.
pub type ChannelTopicDetails {
  ChannelTopicDetails(
    topic_ids: Option(List(String)),
    topic_categories: Option(List(String)),
  )
}

/// Channel status information.
pub type ChannelStatus {
  ChannelStatus(
    privacy_status: Option(String),
    is_linked: Option(Bool),
    long_uploads_status: Option(String),
    made_for_kids: Option(Bool),
    self_declared_made_for_kids: Option(Bool),
  )
}

/// Channel branding settings.
pub type ChannelBrandingSettings {
  ChannelBrandingSettings(
    channel: Option(BrandingChannel),
    image: Option(BrandingImage),
  )
}

/// Branding settings for the channel page.
pub type BrandingChannel {
  BrandingChannel(
    title: Option(String),
    description: Option(String),
    keywords: Option(String),
    default_tab: Option(String),
    tracking_analytics_account_id: Option(String),
    unsubscribed_trailer: Option(String),
    default_language: Option(String),
    country: Option(String),
  )
}

/// Branding image settings.
pub type BrandingImage {
  BrandingImage(banner_external_url: Option(String))
}

/// Content owner details for multi-channel networks.
pub type ChannelContentOwnerDetails {
  ChannelContentOwnerDetails(
    content_owner: Option(String),
    time_linked: Option(String),
  )
}

/// Response from channels.list API call.
pub type ChannelListResponse {
  ChannelListResponse(
    kind: Option(String),
    etag: Option(String),
    next_page_token: Option(String),
    prev_page_token: Option(String),
    page_info: Option(PageInfo),
    items: List(Channel),
  )
}
