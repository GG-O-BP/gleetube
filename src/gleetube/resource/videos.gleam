import gleam/json
import gleam/list
import gleam/option.{type Option}
import gleam/result
import gleam/string
import gleetube/client.{type Client}
import gleetube/decoder/video_decoder
import gleetube/error.{type GleeTubeError}
import gleetube/media.{type Media}
import gleetube/model/video.{
  type Video, type VideoGetRatingResponse, type VideoListResponse,
}
import gleetube/pagination
import gleetube/param
import gleetube/upload

/// Valid part values for the videos resource.
pub type VideoPart {
  ContentDetails
  FileDetails
  Id
  LiveStreamingDetails
  Localizations
  Player
  ProcessingDetails
  RecordingDetails
  Snippet
  Statistics
  Status
  Suggestions
  TopicDetails
}

/// Chart type for videos.list.
pub type VideoChart {
  MostPopular
}

/// Rating value for videos.rate.
pub type VideoRating {
  Like
  Dislike
  RatingNone
}

/// Filter for videos.list — exactly one filter must be specified.
pub type VideoFilter {
  /// Filter by chart (e.g., most popular).
  ByChart(chart: VideoChart)
  /// Filter by one or more video IDs.
  ById(ids: List(String))
  /// Filter by user's rating (liked/disliked videos, requires OAuth2).
  ByMyRating(rating: VideoRating)
}

/// List videos matching the given filter.
pub fn list(
  client: Client,
  parts parts: List(VideoPart),
  filter filter: VideoFilter,
  hl hl: Option(String),
  max_height max_height: Option(Int),
  max_results max_results: Option(Int),
  max_width max_width: Option(Int),
  on_behalf_of_content_owner on_behalf_of_content_owner: Option(String),
  page_token page_token: Option(String),
  region_code region_code: Option(String),
  video_category_id video_category_id: Option(String),
) -> Result(VideoListResponse, GleeTubeError) {
  let params =
    []
    |> param.required("part", parts_to_string(parts))
    |> apply_filter(filter)
    |> param.optional_string("hl", hl)
    |> param.optional_int("maxHeight", max_height)
    |> param.optional_int("maxResults", max_results)
    |> param.optional_int("maxWidth", max_width)
    |> param.optional_string(
      "onBehalfOfContentOwner",
      on_behalf_of_content_owner,
    )
    |> param.optional_string("pageToken", page_token)
    |> param.optional_string("regionCode", region_code)
    |> param.optional_string("videoCategoryId", video_category_id)

  client.get(
    client,
    "videos",
    params,
    video_decoder.video_list_response_decoder(),
  )
}

/// Fetch all videos across all pages.
pub fn list_all(
  client: Client,
  parts parts: List(VideoPart),
  filter filter: VideoFilter,
  hl hl: Option(String),
  max_height max_height: Option(Int),
  max_width max_width: Option(Int),
  on_behalf_of_content_owner on_behalf_of_content_owner: Option(String),
  region_code region_code: Option(String),
  video_category_id video_category_id: Option(String),
) -> Result(List(Video), GleeTubeError) {
  let fetch = fn(token) {
    use resp <- result.try(list(
      client,
      parts:,
      filter:,
      hl:,
      max_height:,
      max_results: option.Some(50),
      max_width:,
      on_behalf_of_content_owner:,
      page_token: token,
      region_code:,
      video_category_id:,
    ))
    Ok(pagination.Page(items: resp.items, next_page_token: resp.next_page_token))
  }
  pagination.list_all(fetch)
}

/// Insert (upload) a new video.
pub fn insert(
  client: Client,
  parts parts: List(VideoPart),
  body body: json.Json,
  notify_subscribers notify_subscribers: Option(Bool),
  on_behalf_of_content_owner on_behalf_of_content_owner: Option(String),
  on_behalf_of_content_owner_channel on_behalf_of_content_owner_channel: Option(
    String,
  ),
) -> Result(Video, GleeTubeError) {
  let params =
    []
    |> param.required("part", parts_to_string(parts))
    |> param.optional_bool("notifySubscribers", notify_subscribers)
    |> param.optional_string(
      "onBehalfOfContentOwner",
      on_behalf_of_content_owner,
    )
    |> param.optional_string(
      "onBehalfOfContentOwnerChannel",
      on_behalf_of_content_owner_channel,
    )

  client.post(client, "videos", params, body, video_decoder.video_decoder())
}

/// Insert (upload) a new video with media file using resumable upload.
pub fn insert_with_media(
  client: Client,
  parts parts: List(VideoPart),
  body body: json.Json,
  media media: Media,
  notify_subscribers notify_subscribers: Option(Bool),
  on_behalf_of_content_owner on_behalf_of_content_owner: Option(String),
  on_behalf_of_content_owner_channel on_behalf_of_content_owner_channel: Option(
    String,
  ),
) -> Result(Video, GleeTubeError) {
  let params =
    []
    |> param.required("part", parts_to_string(parts))
    |> param.optional_bool("notifySubscribers", notify_subscribers)
    |> param.optional_string(
      "onBehalfOfContentOwner",
      on_behalf_of_content_owner,
    )
    |> param.optional_string(
      "onBehalfOfContentOwnerChannel",
      on_behalf_of_content_owner_channel,
    )

  upload.upload_all(
    client,
    "videos",
    params,
    body,
    media,
    video_decoder.video_decoder(),
  )
}

/// Update a video's metadata.
pub fn update(
  client: Client,
  parts parts: List(VideoPart),
  body body: json.Json,
  on_behalf_of_content_owner on_behalf_of_content_owner: Option(String),
) -> Result(Video, GleeTubeError) {
  let params =
    []
    |> param.required("part", parts_to_string(parts))
    |> param.optional_string(
      "onBehalfOfContentOwner",
      on_behalf_of_content_owner,
    )

  client.put(client, "videos", params, body, video_decoder.video_decoder())
}

/// Rate a video (like, dislike, or remove rating).
pub fn rate(
  client: Client,
  video_id video_id: String,
  rating rating: VideoRating,
) -> Result(Nil, GleeTubeError) {
  let params =
    []
    |> param.required("id", video_id)
    |> param.required("rating", rating_to_string(rating))

  client.post_no_content(client, "videos/rate", params, json.object([]))
}

/// Get the rating that the authorized user gave to a list of videos.
pub fn get_rating(
  client: Client,
  video_ids video_ids: List(String),
  on_behalf_of_content_owner on_behalf_of_content_owner: Option(String),
) -> Result(VideoGetRatingResponse, GleeTubeError) {
  let params =
    []
    |> param.required("id", string.join(video_ids, ","))
    |> param.optional_string(
      "onBehalfOfContentOwner",
      on_behalf_of_content_owner,
    )

  client.get(
    client,
    "videos/getRating",
    params,
    video_decoder.video_get_rating_response_decoder(),
  )
}

/// Report a video for containing abusive content.
pub fn report_abuse(
  client: Client,
  body body: json.Json,
  on_behalf_of_content_owner on_behalf_of_content_owner: Option(String),
) -> Result(Nil, GleeTubeError) {
  let params =
    []
    |> param.optional_string(
      "onBehalfOfContentOwner",
      on_behalf_of_content_owner,
    )

  client.post_no_content(client, "videos/reportAbuse", params, body)
}

/// Delete a video.
pub fn delete(
  client: Client,
  video_id video_id: String,
  on_behalf_of_content_owner on_behalf_of_content_owner: Option(String),
) -> Result(Nil, GleeTubeError) {
  let params =
    []
    |> param.required("id", video_id)
    |> param.optional_string(
      "onBehalfOfContentOwner",
      on_behalf_of_content_owner,
    )

  client.delete(client, "videos", params)
}

fn parts_to_string(parts: List(VideoPart)) -> String {
  list.map(parts, part_to_string) |> string.join(",")
}

fn part_to_string(part: VideoPart) -> String {
  case part {
    ContentDetails -> "contentDetails"
    FileDetails -> "fileDetails"
    Id -> "id"
    LiveStreamingDetails -> "liveStreamingDetails"
    Localizations -> "localizations"
    Player -> "player"
    ProcessingDetails -> "processingDetails"
    RecordingDetails -> "recordingDetails"
    Snippet -> "snippet"
    Statistics -> "statistics"
    Status -> "status"
    Suggestions -> "suggestions"
    TopicDetails -> "topicDetails"
  }
}

fn apply_filter(
  params: List(#(String, String)),
  filter: VideoFilter,
) -> List(#(String, String)) {
  case filter {
    ByChart(chart) -> param.required(params, "chart", chart_to_string(chart))
    ById(ids) -> param.required(params, "id", string.join(ids, ","))
    ByMyRating(rating) ->
      param.required(params, "myRating", rating_to_string(rating))
  }
}

fn chart_to_string(chart: VideoChart) -> String {
  case chart {
    MostPopular -> "mostPopular"
  }
}

fn rating_to_string(rating: VideoRating) -> String {
  case rating {
    Like -> "like"
    Dislike -> "dislike"
    RatingNone -> "none"
  }
}
