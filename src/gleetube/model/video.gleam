import gleam/dict.{type Dict}
import gleam/option.{type Option}
import gleetube/model/common.{
  type Localized, type PageInfo, type Player, type Thumbnails,
}

/// Region restriction for a video.
pub type RegionRestriction {
  RegionRestriction(
    allowed: Option(List(String)),
    blocked: Option(List(String)),
  )
}

/// Content rating from various rating bodies.
/// Modeled as Dict since there are 60+ country-specific rating fields.
pub type ContentRating =
  Dict(String, String)

/// Video content details.
pub type VideoContentDetails {
  VideoContentDetails(
    duration: Option(String),
    dimension: Option(String),
    definition: Option(String),
    caption: Option(String),
    licensed_content: Option(Bool),
    region_restriction: Option(RegionRestriction),
    content_rating: Option(ContentRating),
    projection: Option(String),
    has_custom_thumbnail: Option(Bool),
  )
}

/// Video topic details.
pub type VideoTopicDetails {
  VideoTopicDetails(
    topic_ids: Option(List(String)),
    relevant_topic_ids: Option(List(String)),
    topic_categories: Option(List(String)),
  )
}

/// Video snippet containing basic metadata.
pub type VideoSnippet {
  VideoSnippet(
    published_at: Option(String),
    channel_id: Option(String),
    title: Option(String),
    description: Option(String),
    thumbnails: Option(Thumbnails),
    channel_title: Option(String),
    tags: Option(List(String)),
    category_id: Option(String),
    live_broadcast_content: Option(String),
    default_language: Option(String),
    localized: Option(Localized),
    default_audio_language: Option(String),
  )
}

/// Video statistics (counts as strings from the API).
pub type VideoStatistics {
  VideoStatistics(
    view_count: Option(String),
    like_count: Option(String),
    dislike_count: Option(String),
    comment_count: Option(String),
  )
}

/// Video status information.
pub type VideoStatus {
  VideoStatus(
    upload_status: Option(String),
    failure_reason: Option(String),
    rejection_reason: Option(String),
    privacy_status: Option(String),
    publish_at: Option(String),
    license: Option(String),
    embeddable: Option(Bool),
    public_stats_viewable: Option(Bool),
    made_for_kids: Option(Bool),
    self_declared_made_for_kids: Option(Bool),
  )
}

/// Video recording details.
pub type VideoRecordingDetails {
  VideoRecordingDetails(recording_date: Option(String))
}

/// Video live streaming details.
pub type VideoLiveStreamingDetails {
  VideoLiveStreamingDetails(
    actual_start_time: Option(String),
    actual_end_time: Option(String),
    scheduled_start_time: Option(String),
    scheduled_end_time: Option(String),
    concurrent_viewers: Option(String),
    active_live_chat_id: Option(String),
  )
}

/// A YouTube video resource.
pub type Video {
  Video(
    kind: Option(String),
    etag: Option(String),
    id: Option(String),
    snippet: Option(VideoSnippet),
    content_details: Option(VideoContentDetails),
    status: Option(VideoStatus),
    statistics: Option(VideoStatistics),
    topic_details: Option(VideoTopicDetails),
    player: Option(Player),
    recording_details: Option(VideoRecordingDetails),
    live_streaming_details: Option(VideoLiveStreamingDetails),
  )
}

/// Response from videos.list API call.
pub type VideoListResponse {
  VideoListResponse(
    kind: Option(String),
    etag: Option(String),
    next_page_token: Option(String),
    prev_page_token: Option(String),
    page_info: Option(PageInfo),
    items: List(Video),
  )
}

/// A single video rating item.
pub type VideoRatingItem {
  VideoRatingItem(video_id: Option(String), rating: Option(String))
}

/// Response from videos.getRating API call.
pub type VideoGetRatingResponse {
  VideoGetRatingResponse(
    kind: Option(String),
    etag: Option(String),
    items: List(VideoRatingItem),
  )
}
