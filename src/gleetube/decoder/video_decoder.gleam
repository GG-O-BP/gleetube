import gleam/dynamic/decode
import gleam/option
import gleetube/decoder/common_decoder
import gleetube/model/video.{
  type RegionRestriction, type Video, type VideoContentDetails,
  type VideoGetRatingResponse, type VideoListResponse,
  type VideoLiveStreamingDetails, type VideoRatingItem,
  type VideoRecordingDetails, type VideoSnippet, type VideoStatistics,
  type VideoStatus, type VideoTopicDetails,
}

/// Decoder for a VideoListResponse.
pub fn video_list_response_decoder() -> decode.Decoder(VideoListResponse) {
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
  use items <- decode.optional_field("items", [], decode.list(video_decoder()))
  decode.success(video.VideoListResponse(
    kind:,
    etag:,
    next_page_token:,
    prev_page_token:,
    page_info:,
    items:,
  ))
}

/// Decoder for a single Video resource.
pub fn video_decoder() -> decode.Decoder(Video) {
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
    decode.optional(video_snippet_decoder()),
  )
  use content_details <- decode.optional_field(
    "contentDetails",
    option.None,
    decode.optional(video_content_details_decoder()),
  )
  use status <- decode.optional_field(
    "status",
    option.None,
    decode.optional(video_status_decoder()),
  )
  use statistics <- decode.optional_field(
    "statistics",
    option.None,
    decode.optional(video_statistics_decoder()),
  )
  use topic_details <- decode.optional_field(
    "topicDetails",
    option.None,
    decode.optional(video_topic_details_decoder()),
  )
  use player <- decode.optional_field(
    "player",
    option.None,
    decode.optional(common_decoder.player_decoder()),
  )
  use recording_details <- decode.optional_field(
    "recordingDetails",
    option.None,
    decode.optional(video_recording_details_decoder()),
  )
  use live_streaming_details <- decode.optional_field(
    "liveStreamingDetails",
    option.None,
    decode.optional(video_live_streaming_details_decoder()),
  )
  decode.success(video.Video(
    kind:,
    etag:,
    id:,
    snippet:,
    content_details:,
    status:,
    statistics:,
    topic_details:,
    player:,
    recording_details:,
    live_streaming_details:,
  ))
}

fn video_snippet_decoder() -> decode.Decoder(VideoSnippet) {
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
  use tags <- decode.optional_field(
    "tags",
    option.None,
    decode.optional(decode.list(decode.string)),
  )
  use category_id <- decode.optional_field(
    "categoryId",
    option.None,
    decode.optional(decode.string),
  )
  use live_broadcast_content <- decode.optional_field(
    "liveBroadcastContent",
    option.None,
    decode.optional(decode.string),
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
  use default_audio_language <- decode.optional_field(
    "defaultAudioLanguage",
    option.None,
    decode.optional(decode.string),
  )
  decode.success(video.VideoSnippet(
    published_at:,
    channel_id:,
    title:,
    description:,
    thumbnails:,
    channel_title:,
    tags:,
    category_id:,
    live_broadcast_content:,
    default_language:,
    localized:,
    default_audio_language:,
  ))
}

fn video_content_details_decoder() -> decode.Decoder(VideoContentDetails) {
  use duration <- decode.optional_field(
    "duration",
    option.None,
    decode.optional(decode.string),
  )
  use dimension <- decode.optional_field(
    "dimension",
    option.None,
    decode.optional(decode.string),
  )
  use definition <- decode.optional_field(
    "definition",
    option.None,
    decode.optional(decode.string),
  )
  use caption <- decode.optional_field(
    "caption",
    option.None,
    decode.optional(decode.string),
  )
  use licensed_content <- decode.optional_field(
    "licensedContent",
    option.None,
    decode.optional(decode.bool),
  )
  use region_restriction <- decode.optional_field(
    "regionRestriction",
    option.None,
    decode.optional(region_restriction_decoder()),
  )
  use content_rating <- decode.optional_field(
    "contentRating",
    option.None,
    decode.optional(decode.dict(decode.string, decode.string)),
  )
  use projection <- decode.optional_field(
    "projection",
    option.None,
    decode.optional(decode.string),
  )
  use has_custom_thumbnail <- decode.optional_field(
    "hasCustomThumbnail",
    option.None,
    decode.optional(decode.bool),
  )
  decode.success(video.VideoContentDetails(
    duration:,
    dimension:,
    definition:,
    caption:,
    licensed_content:,
    region_restriction:,
    content_rating:,
    projection:,
    has_custom_thumbnail:,
  ))
}

fn region_restriction_decoder() -> decode.Decoder(RegionRestriction) {
  use allowed <- decode.optional_field(
    "allowed",
    option.None,
    decode.optional(decode.list(decode.string)),
  )
  use blocked <- decode.optional_field(
    "blocked",
    option.None,
    decode.optional(decode.list(decode.string)),
  )
  decode.success(video.RegionRestriction(allowed:, blocked:))
}

fn video_statistics_decoder() -> decode.Decoder(VideoStatistics) {
  use view_count <- decode.optional_field(
    "viewCount",
    option.None,
    decode.optional(decode.string),
  )
  use like_count <- decode.optional_field(
    "likeCount",
    option.None,
    decode.optional(decode.string),
  )
  use dislike_count <- decode.optional_field(
    "dislikeCount",
    option.None,
    decode.optional(decode.string),
  )
  use comment_count <- decode.optional_field(
    "commentCount",
    option.None,
    decode.optional(decode.string),
  )
  decode.success(video.VideoStatistics(
    view_count:,
    like_count:,
    dislike_count:,
    comment_count:,
  ))
}

fn video_status_decoder() -> decode.Decoder(VideoStatus) {
  use upload_status <- decode.optional_field(
    "uploadStatus",
    option.None,
    decode.optional(decode.string),
  )
  use failure_reason <- decode.optional_field(
    "failureReason",
    option.None,
    decode.optional(decode.string),
  )
  use rejection_reason <- decode.optional_field(
    "rejectionReason",
    option.None,
    decode.optional(decode.string),
  )
  use privacy_status <- decode.optional_field(
    "privacyStatus",
    option.None,
    decode.optional(decode.string),
  )
  use publish_at <- decode.optional_field(
    "publishAt",
    option.None,
    decode.optional(decode.string),
  )
  use license <- decode.optional_field(
    "license",
    option.None,
    decode.optional(decode.string),
  )
  use embeddable <- decode.optional_field(
    "embeddable",
    option.None,
    decode.optional(decode.bool),
  )
  use public_stats_viewable <- decode.optional_field(
    "publicStatsViewable",
    option.None,
    decode.optional(decode.bool),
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
  decode.success(video.VideoStatus(
    upload_status:,
    failure_reason:,
    rejection_reason:,
    privacy_status:,
    publish_at:,
    license:,
    embeddable:,
    public_stats_viewable:,
    made_for_kids:,
    self_declared_made_for_kids:,
  ))
}

fn video_topic_details_decoder() -> decode.Decoder(VideoTopicDetails) {
  use topic_ids <- decode.optional_field(
    "topicIds",
    option.None,
    decode.optional(decode.list(decode.string)),
  )
  use relevant_topic_ids <- decode.optional_field(
    "relevantTopicIds",
    option.None,
    decode.optional(decode.list(decode.string)),
  )
  use topic_categories <- decode.optional_field(
    "topicCategories",
    option.None,
    decode.optional(decode.list(decode.string)),
  )
  decode.success(video.VideoTopicDetails(
    topic_ids:,
    relevant_topic_ids:,
    topic_categories:,
  ))
}

fn video_recording_details_decoder() -> decode.Decoder(VideoRecordingDetails) {
  use recording_date <- decode.optional_field(
    "recordingDate",
    option.None,
    decode.optional(decode.string),
  )
  decode.success(video.VideoRecordingDetails(recording_date:))
}

fn video_live_streaming_details_decoder() -> decode.Decoder(
  VideoLiveStreamingDetails,
) {
  use actual_start_time <- decode.optional_field(
    "actualStartTime",
    option.None,
    decode.optional(decode.string),
  )
  use actual_end_time <- decode.optional_field(
    "actualEndTime",
    option.None,
    decode.optional(decode.string),
  )
  use scheduled_start_time <- decode.optional_field(
    "scheduledStartTime",
    option.None,
    decode.optional(decode.string),
  )
  use scheduled_end_time <- decode.optional_field(
    "scheduledEndTime",
    option.None,
    decode.optional(decode.string),
  )
  use concurrent_viewers <- decode.optional_field(
    "concurrentViewers",
    option.None,
    decode.optional(decode.string),
  )
  use active_live_chat_id <- decode.optional_field(
    "activeLiveChatId",
    option.None,
    decode.optional(decode.string),
  )
  decode.success(video.VideoLiveStreamingDetails(
    actual_start_time:,
    actual_end_time:,
    scheduled_start_time:,
    scheduled_end_time:,
    concurrent_viewers:,
    active_live_chat_id:,
  ))
}

/// Decoder for VideoGetRatingResponse.
pub fn video_get_rating_response_decoder() -> decode.Decoder(
  VideoGetRatingResponse,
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
  use items <- decode.optional_field(
    "items",
    [],
    decode.list(video_rating_item_decoder()),
  )
  decode.success(video.VideoGetRatingResponse(kind:, etag:, items:))
}

fn video_rating_item_decoder() -> decode.Decoder(VideoRatingItem) {
  use video_id <- decode.optional_field(
    "videoId",
    option.None,
    decode.optional(decode.string),
  )
  use rating <- decode.optional_field(
    "rating",
    option.None,
    decode.optional(decode.string),
  )
  decode.success(video.VideoRatingItem(video_id:, rating:))
}
