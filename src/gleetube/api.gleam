/// Convenience API methods matching python-youtube's legacy Api class.
/// Each function wraps the corresponding resource module with sensible defaults.
import gleam/option.{None, Some}
import gleetube/client.{type Client}
import gleetube/error.{type GleeTubeError}
import gleetube/model/activity.{type ActivityListResponse}
import gleetube/model/caption.{type CaptionListResponse}
import gleetube/model/channel.{type ChannelListResponse}
import gleetube/model/channel_section.{type ChannelSectionListResponse}
import gleetube/model/comment.{type CommentListResponse}
import gleetube/model/comment_thread.{type CommentThreadListResponse}
import gleetube/model/i18n.{
  type I18nLanguageListResponse, type I18nRegionListResponse,
}
import gleetube/model/member.{type MemberListResponse}
import gleetube/model/memberships_level.{type MembershipsLevelListResponse}
import gleetube/model/playlist.{type PlaylistListResponse}
import gleetube/model/playlist_item.{type PlaylistItemListResponse}
import gleetube/model/search_result.{type SearchListResponse}
import gleetube/model/subscription.{type SubscriptionListResponse}
import gleetube/model/video.{type VideoListResponse}
import gleetube/model/video_abuse_report_reason.{
  type VideoAbuseReportReasonListResponse,
}
import gleetube/model/video_category.{type VideoCategoryListResponse}
import gleetube/resource/activities
import gleetube/resource/captions
import gleetube/resource/channel_sections
import gleetube/resource/channels
import gleetube/resource/comment_threads
import gleetube/resource/comments
import gleetube/resource/i18n_languages
import gleetube/resource/i18n_regions
import gleetube/resource/members
import gleetube/resource/memberships_levels
import gleetube/resource/playlist_items
import gleetube/resource/playlists
import gleetube/resource/search
import gleetube/resource/subscriptions
import gleetube/resource/video_abuse_report_reasons
import gleetube/resource/video_categories
import gleetube/resource/videos

// --- Channels ---

/// Get channel information by channel IDs.
pub fn get_channel_info(
  client: Client,
  channel_ids: List(String),
) -> Result(ChannelListResponse, GleeTubeError) {
  channels.list(
    client,
    parts: [channels.Snippet, channels.Statistics, channels.ContentDetails],
    filter: channels.ById(channel_ids),
    max_results: None,
    page_token: None,
    hl: None,
  )
}

// --- Videos ---

/// Get video information by video IDs.
pub fn get_video_by_id(
  client: Client,
  video_ids: List(String),
) -> Result(VideoListResponse, GleeTubeError) {
  videos.list(
    client,
    parts: [videos.Snippet, videos.Statistics, videos.ContentDetails],
    filter: videos.ById(video_ids),
    hl: None,
    max_height: None,
    max_results: None,
    max_width: None,
    on_behalf_of_content_owner: None,
    page_token: None,
    region_code: None,
    video_category_id: None,
  )
}

/// Get most popular videos by chart.
pub fn get_videos_by_chart(
  client: Client,
  region_code: String,
) -> Result(VideoListResponse, GleeTubeError) {
  videos.list(
    client,
    parts: [videos.Snippet, videos.Statistics],
    filter: videos.ByChart(videos.MostPopular),
    hl: None,
    max_height: None,
    max_results: Some(10),
    max_width: None,
    on_behalf_of_content_owner: None,
    page_token: None,
    region_code: Some(region_code),
    video_category_id: None,
  )
}

// --- Playlists ---

/// Get playlist information by playlist IDs.
pub fn get_playlist_by_id(
  client: Client,
  playlist_ids: List(String),
) -> Result(PlaylistListResponse, GleeTubeError) {
  playlists.list(
    client,
    parts: [playlists.Snippet, playlists.ContentDetails],
    filter: playlists.ById(playlist_ids),
    hl: None,
    max_results: None,
    on_behalf_of_content_owner: None,
    on_behalf_of_content_owner_channel: None,
    page_token: None,
  )
}

/// Get playlists for a channel.
pub fn get_playlists(
  client: Client,
  channel_id: String,
) -> Result(PlaylistListResponse, GleeTubeError) {
  playlists.list(
    client,
    parts: [playlists.Snippet, playlists.ContentDetails],
    filter: playlists.ByChannelId(channel_id),
    hl: None,
    max_results: Some(25),
    on_behalf_of_content_owner: None,
    on_behalf_of_content_owner_channel: None,
    page_token: None,
  )
}

// --- Playlist Items ---

/// Get items in a playlist by playlist item IDs.
pub fn get_playlist_item_by_id(
  client: Client,
  playlist_item_ids: List(String),
) -> Result(PlaylistItemListResponse, GleeTubeError) {
  playlist_items.list(
    client,
    parts: [playlist_items.Snippet, playlist_items.ContentDetails],
    filter: playlist_items.ById(playlist_item_ids),
    max_results: None,
    on_behalf_of_content_owner: None,
    page_token: None,
    video_id: None,
  )
}

/// Get all items in a playlist.
pub fn get_playlist_items(
  client: Client,
  playlist_id: String,
) -> Result(PlaylistItemListResponse, GleeTubeError) {
  playlist_items.list(
    client,
    parts: [playlist_items.Snippet, playlist_items.ContentDetails],
    filter: playlist_items.ByPlaylistId(playlist_id),
    max_results: Some(50),
    on_behalf_of_content_owner: None,
    page_token: None,
    video_id: None,
  )
}

// --- Search ---

/// Search YouTube by keywords.
pub fn search_by_keywords(
  client: Client,
  q: String,
  max_results: Int,
) -> Result(SearchListResponse, GleeTubeError) {
  search.list(
    client,
    filter: search.NoFilter,
    q: Some(q),
    channel_id: None,
    channel_type: None,
    event_type: None,
    location: None,
    location_radius: None,
    max_results: Some(max_results),
    on_behalf_of_content_owner: None,
    order: None,
    page_token: None,
    published_after: None,
    published_before: None,
    region_code: None,
    relevance_language: None,
    safe_search: None,
    topic_id: None,
    type_: None,
    video_caption: None,
    video_category_id: None,
    video_definition: None,
    video_dimension: None,
    video_duration: None,
    video_embeddable: None,
    video_license: None,
    video_paid_product_placement: None,
    video_syndicated: None,
    video_type: None,
  )
}

/// Search by developer.
pub fn search_by_developer(
  client: Client,
  q: String,
) -> Result(SearchListResponse, GleeTubeError) {
  search.list(
    client,
    filter: search.ForDeveloper,
    q: Some(q),
    channel_id: None,
    channel_type: None,
    event_type: None,
    location: None,
    location_radius: None,
    max_results: Some(10),
    on_behalf_of_content_owner: None,
    order: None,
    page_token: None,
    published_after: None,
    published_before: None,
    region_code: None,
    relevance_language: None,
    safe_search: None,
    topic_id: None,
    type_: None,
    video_caption: None,
    video_category_id: None,
    video_definition: None,
    video_dimension: None,
    video_duration: None,
    video_embeddable: None,
    video_license: None,
    video_paid_product_placement: None,
    video_syndicated: None,
    video_type: None,
  )
}

/// Search the authenticated user's own videos.
pub fn search_by_mine(
  client: Client,
  q: String,
) -> Result(SearchListResponse, GleeTubeError) {
  search.list(
    client,
    filter: search.ForMine,
    q: Some(q),
    channel_id: None,
    channel_type: None,
    event_type: None,
    location: None,
    location_radius: None,
    max_results: Some(10),
    on_behalf_of_content_owner: None,
    order: None,
    page_token: None,
    published_after: None,
    published_before: None,
    region_code: None,
    relevance_language: None,
    safe_search: None,
    topic_id: None,
    type_: None,
    video_caption: None,
    video_category_id: None,
    video_definition: None,
    video_dimension: None,
    video_duration: None,
    video_embeddable: None,
    video_license: None,
    video_paid_product_placement: None,
    video_syndicated: None,
    video_type: None,
  )
}

// --- Comments ---

/// Get comments by IDs.
pub fn get_comment_by_id(
  client: Client,
  comment_ids: List(String),
) -> Result(CommentListResponse, GleeTubeError) {
  comments.list(
    client,
    parts: [comments.Snippet],
    filter: comments.ById(comment_ids),
    max_results: None,
    text_format: None,
    page_token: None,
  )
}

/// Get replies to a comment.
pub fn get_comments(
  client: Client,
  parent_id: String,
) -> Result(CommentListResponse, GleeTubeError) {
  comments.list(
    client,
    parts: [comments.Snippet],
    filter: comments.ByParentId(parent_id),
    max_results: Some(20),
    text_format: None,
    page_token: None,
  )
}

/// Get comment threads by IDs.
pub fn get_comment_thread_by_id(
  client: Client,
  thread_ids: List(String),
) -> Result(CommentThreadListResponse, GleeTubeError) {
  comment_threads.list(
    client,
    parts: [comment_threads.Snippet, comment_threads.Replies],
    filter: comment_threads.ById(thread_ids),
    max_results: None,
    moderation_status: None,
    order: None,
    page_token: None,
    search_terms: None,
    text_format: None,
  )
}

/// Get comment threads for a video.
pub fn get_comment_threads(
  client: Client,
  video_id: String,
) -> Result(CommentThreadListResponse, GleeTubeError) {
  comment_threads.list(
    client,
    parts: [comment_threads.Snippet, comment_threads.Replies],
    filter: comment_threads.ByVideoId(video_id),
    max_results: Some(20),
    moderation_status: None,
    order: None,
    page_token: None,
    search_terms: None,
    text_format: None,
  )
}

// --- Subscriptions ---

/// Get subscriptions by IDs.
pub fn get_subscription_by_id(
  client: Client,
  subscription_ids: List(String),
) -> Result(SubscriptionListResponse, GleeTubeError) {
  subscriptions.list(
    client,
    parts: [subscriptions.Snippet, subscriptions.ContentDetails],
    filter: subscriptions.ById(subscription_ids),
    for_channel_id: None,
    max_results: None,
    on_behalf_of_content_owner: None,
    on_behalf_of_content_owner_channel: None,
    order: None,
    page_token: None,
  )
}

/// Get subscriptions for a channel.
pub fn get_subscription_by_channel(
  client: Client,
  channel_id: String,
) -> Result(SubscriptionListResponse, GleeTubeError) {
  subscriptions.list(
    client,
    parts: [subscriptions.Snippet, subscriptions.ContentDetails],
    filter: subscriptions.ByChannelId(channel_id),
    for_channel_id: None,
    max_results: Some(25),
    on_behalf_of_content_owner: None,
    on_behalf_of_content_owner_channel: None,
    order: None,
    page_token: None,
  )
}

/// Get the authenticated user's subscriptions.
pub fn get_subscription_by_me(
  client: Client,
) -> Result(SubscriptionListResponse, GleeTubeError) {
  subscriptions.list(
    client,
    parts: [subscriptions.Snippet, subscriptions.ContentDetails],
    filter: subscriptions.Mine,
    for_channel_id: None,
    max_results: Some(25),
    on_behalf_of_content_owner: None,
    on_behalf_of_content_owner_channel: None,
    order: None,
    page_token: None,
  )
}

// --- Activities ---

/// Get activities for a channel.
pub fn get_activities_by_channel(
  client: Client,
  channel_id: String,
) -> Result(ActivityListResponse, GleeTubeError) {
  activities.list(
    client,
    parts: [activities.Snippet, activities.ContentDetails],
    filter: activities.ByChannelId(channel_id),
    max_results: Some(25),
    page_token: None,
    published_after: None,
    published_before: None,
    region_code: None,
  )
}

/// Get the authenticated user's activities.
pub fn get_activities_by_me(
  client: Client,
) -> Result(ActivityListResponse, GleeTubeError) {
  activities.list(
    client,
    parts: [activities.Snippet, activities.ContentDetails],
    filter: activities.Mine,
    max_results: Some(25),
    page_token: None,
    published_after: None,
    published_before: None,
    region_code: None,
  )
}

// --- Captions ---

/// Get captions for a video.
pub fn get_captions_by_video(
  client: Client,
  video_id: String,
) -> Result(CaptionListResponse, GleeTubeError) {
  captions.list(
    client,
    video_id:,
    caption_ids: None,
    on_behalf_of_content_owner: None,
  )
}

// --- Channel Sections ---

/// Get channel sections by IDs.
pub fn get_channel_sections_by_id(
  client: Client,
  section_ids: List(String),
) -> Result(ChannelSectionListResponse, GleeTubeError) {
  channel_sections.list(
    client,
    parts: [channel_sections.Snippet, channel_sections.ContentDetails],
    filter: channel_sections.ById(section_ids),
    hl: None,
    on_behalf_of_content_owner: None,
  )
}

/// Get channel sections for a channel.
pub fn get_channel_sections_by_channel(
  client: Client,
  channel_id: String,
) -> Result(ChannelSectionListResponse, GleeTubeError) {
  channel_sections.list(
    client,
    parts: [channel_sections.Snippet, channel_sections.ContentDetails],
    filter: channel_sections.ByChannelId(channel_id),
    hl: None,
    on_behalf_of_content_owner: None,
  )
}

// --- Simple resources ---

/// Get available i18n languages.
pub fn get_i18n_languages(
  client: Client,
) -> Result(I18nLanguageListResponse, GleeTubeError) {
  i18n_languages.list(client, hl: None)
}

/// Get available i18n regions.
pub fn get_i18n_regions(
  client: Client,
) -> Result(I18nRegionListResponse, GleeTubeError) {
  i18n_regions.list(client, hl: None)
}

/// Get video categories for a region.
pub fn get_video_categories(
  client: Client,
  region_code: String,
) -> Result(VideoCategoryListResponse, GleeTubeError) {
  video_categories.list(
    client,
    filter: video_categories.ByRegionCode(region_code),
    hl: None,
  )
}

/// Get video abuse report reasons.
pub fn get_video_abuse_report_reasons(
  client: Client,
) -> Result(VideoAbuseReportReasonListResponse, GleeTubeError) {
  video_abuse_report_reasons.list(client, hl: None)
}

/// Get channel members.
pub fn get_members(client: Client) -> Result(MemberListResponse, GleeTubeError) {
  members.list(
    client,
    mode: None,
    max_results: None,
    page_token: None,
    has_access_to_level: None,
    filter_by_member_channel_id: None,
  )
}

/// Get membership levels.
pub fn get_membership_levels(
  client: Client,
) -> Result(MembershipsLevelListResponse, GleeTubeError) {
  memberships_levels.list(client)
}
