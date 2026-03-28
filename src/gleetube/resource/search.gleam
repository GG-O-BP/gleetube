import gleam/option.{type Option}
import gleam/result
import gleetube/client.{type Client}
import gleetube/decoder/search_decoder
import gleetube/error.{type GleeTubeError}
import gleetube/model/search_result.{type SearchListResponse, type SearchResult}
import gleetube/pagination
import gleetube/param

/// Channel type filter for search.
pub type ChannelType {
  ChannelTypeAny
  ChannelTypeShow
}

/// Event type filter for search (live broadcasts).
pub type EventType {
  Completed
  Live
  Upcoming
}

/// Search result ordering.
pub type Order {
  Date
  Rating
  Relevance
  Title
  VideoCount
  ViewCount
}

/// Safe search setting.
pub type SafeSearch {
  Moderate
  SafeSearchNone
  Strict
}

/// Video caption filter.
pub type VideoCaption {
  Any
  ClosedCaption
  CaptionNone
}

/// Video definition filter.
pub type VideoDefinition {
  DefinitionAny
  High
  Standard
}

/// Video dimension filter.
pub type VideoDimension {
  DimensionAny
  TwoD
  ThreeD
}

/// Video duration filter.
pub type VideoDuration {
  DurationAny
  Long
  Medium
  Short
}

/// Video embeddable filter.
pub type VideoEmbeddable {
  EmbeddableAny
  EmbeddableTrue
}

/// Video license filter.
pub type VideoLicense {
  CreativeCommon
  YouTube
}

/// Video syndicated filter.
pub type VideoSyndicated {
  SyndicatedAny
  SyndicatedTrue
}

/// Video type filter.
pub type VideoType {
  TypeAny
  Episode
  Movie
}

/// Optional filter for search.list. Search allows zero or one filter.
pub type SearchFilter {
  ForContentOwner
  ForDeveloper
  ForMine
  RelatedToVideoId(video_id: String)
  NoFilter
}

/// List search results.
pub fn list(
  client: Client,
  filter filter: SearchFilter,
  q q: Option(String),
  channel_id channel_id: Option(String),
  channel_type channel_type: Option(ChannelType),
  event_type event_type: Option(EventType),
  location location: Option(String),
  location_radius location_radius: Option(String),
  max_results max_results: Option(Int),
  on_behalf_of_content_owner on_behalf_of_content_owner: Option(String),
  order order: Option(Order),
  page_token page_token: Option(String),
  published_after published_after: Option(String),
  published_before published_before: Option(String),
  region_code region_code: Option(String),
  relevance_language relevance_language: Option(String),
  safe_search safe_search: Option(SafeSearch),
  topic_id topic_id: Option(String),
  type_ type_: Option(String),
  video_caption video_caption: Option(VideoCaption),
  video_category_id video_category_id: Option(String),
  video_definition video_definition: Option(VideoDefinition),
  video_dimension video_dimension: Option(VideoDimension),
  video_duration video_duration: Option(VideoDuration),
  video_embeddable video_embeddable: Option(VideoEmbeddable),
  video_license video_license: Option(VideoLicense),
  video_paid_product_placement video_paid_product_placement: Option(Bool),
  video_syndicated video_syndicated: Option(VideoSyndicated),
  video_type video_type: Option(VideoType),
) -> Result(SearchListResponse, GleeTubeError) {
  let params =
    []
    |> param.required("part", "snippet")
    |> apply_filter(filter)
    |> param.optional_string("q", q)
    |> param.optional_string("channelId", channel_id)
    |> apply_optional_enum("channelType", channel_type, channel_type_to_string)
    |> apply_optional_enum("eventType", event_type, event_type_to_string)
    |> param.optional_string("location", location)
    |> param.optional_string("locationRadius", location_radius)
    |> param.optional_int("maxResults", max_results)
    |> param.optional_string(
      "onBehalfOfContentOwner",
      on_behalf_of_content_owner,
    )
    |> apply_optional_enum("order", order, order_to_string)
    |> param.optional_string("pageToken", page_token)
    |> param.optional_string("publishedAfter", published_after)
    |> param.optional_string("publishedBefore", published_before)
    |> param.optional_string("regionCode", region_code)
    |> param.optional_string("relevanceLanguage", relevance_language)
    |> apply_optional_enum("safeSearch", safe_search, safe_search_to_string)
    |> param.optional_string("topicId", topic_id)
    |> param.optional_string("type", type_)
    |> apply_optional_enum(
      "videoCaption",
      video_caption,
      video_caption_to_string,
    )
    |> param.optional_string("videoCategoryId", video_category_id)
    |> apply_optional_enum(
      "videoDefinition",
      video_definition,
      video_definition_to_string,
    )
    |> apply_optional_enum(
      "videoDimension",
      video_dimension,
      video_dimension_to_string,
    )
    |> apply_optional_enum(
      "videoDuration",
      video_duration,
      video_duration_to_string,
    )
    |> apply_optional_enum(
      "videoEmbeddable",
      video_embeddable,
      video_embeddable_to_string,
    )
    |> apply_optional_enum(
      "videoLicense",
      video_license,
      video_license_to_string,
    )
    |> param.optional_bool(
      "videoPaidProductPlacement",
      video_paid_product_placement,
    )
    |> apply_optional_enum(
      "videoSyndicated",
      video_syndicated,
      video_syndicated_to_string,
    )
    |> apply_optional_enum("videoType", video_type, video_type_to_string)

  client.get(
    client,
    "search",
    params,
    search_decoder.search_list_response_decoder(),
  )
}

/// Fetch all search results across all pages.
pub fn list_all(
  client: Client,
  filter filter: SearchFilter,
  q q: Option(String),
  channel_id channel_id: Option(String),
  channel_type channel_type: Option(ChannelType),
  event_type event_type: Option(EventType),
  location location: Option(String),
  location_radius location_radius: Option(String),
  on_behalf_of_content_owner on_behalf_of_content_owner: Option(String),
  order order: Option(Order),
  published_after published_after: Option(String),
  published_before published_before: Option(String),
  region_code region_code: Option(String),
  relevance_language relevance_language: Option(String),
  safe_search safe_search: Option(SafeSearch),
  topic_id topic_id: Option(String),
  type_ type_: Option(String),
  video_caption video_caption: Option(VideoCaption),
  video_category_id video_category_id: Option(String),
  video_definition video_definition: Option(VideoDefinition),
  video_dimension video_dimension: Option(VideoDimension),
  video_duration video_duration: Option(VideoDuration),
  video_embeddable video_embeddable: Option(VideoEmbeddable),
  video_license video_license: Option(VideoLicense),
  video_paid_product_placement video_paid_product_placement: Option(Bool),
  video_syndicated video_syndicated: Option(VideoSyndicated),
  video_type video_type: Option(VideoType),
) -> Result(List(SearchResult), GleeTubeError) {
  let fetch = fn(token) {
    use resp <- result.try(list(
      client,
      filter:,
      q:,
      channel_id:,
      channel_type:,
      event_type:,
      location:,
      location_radius:,
      max_results: option.Some(50),
      on_behalf_of_content_owner:,
      order:,
      page_token: token,
      published_after:,
      published_before:,
      region_code:,
      relevance_language:,
      safe_search:,
      topic_id:,
      type_:,
      video_caption:,
      video_category_id:,
      video_definition:,
      video_dimension:,
      video_duration:,
      video_embeddable:,
      video_license:,
      video_paid_product_placement:,
      video_syndicated:,
      video_type:,
    ))
    Ok(pagination.Page(items: resp.items, next_page_token: resp.next_page_token))
  }
  pagination.list_all(fetch)
}

fn apply_optional_enum(
  params: List(#(String, String)),
  key: String,
  value: Option(a),
  to_string: fn(a) -> String,
) -> List(#(String, String)) {
  case value {
    option.Some(v) -> [#(key, to_string(v)), ..params]
    option.None -> params
  }
}

fn apply_filter(
  params: List(#(String, String)),
  filter: SearchFilter,
) -> List(#(String, String)) {
  case filter {
    ForContentOwner -> param.required(params, "forContentOwner", "true")
    ForDeveloper -> param.required(params, "forDeveloper", "true")
    ForMine -> param.required(params, "forMine", "true")
    RelatedToVideoId(video_id) ->
      param.required(params, "relatedToVideoId", video_id)
    NoFilter -> params
  }
}

fn channel_type_to_string(ct: ChannelType) -> String {
  case ct {
    ChannelTypeAny -> "any"
    ChannelTypeShow -> "show"
  }
}

fn event_type_to_string(et: EventType) -> String {
  case et {
    Completed -> "completed"
    Live -> "live"
    Upcoming -> "upcoming"
  }
}

fn order_to_string(o: Order) -> String {
  case o {
    Date -> "date"
    Rating -> "rating"
    Relevance -> "relevance"
    Title -> "title"
    VideoCount -> "videoCount"
    ViewCount -> "viewCount"
  }
}

fn safe_search_to_string(ss: SafeSearch) -> String {
  case ss {
    Moderate -> "moderate"
    SafeSearchNone -> "none"
    Strict -> "strict"
  }
}

fn video_caption_to_string(vc: VideoCaption) -> String {
  case vc {
    Any -> "any"
    ClosedCaption -> "closedCaption"
    CaptionNone -> "none"
  }
}

fn video_definition_to_string(vd: VideoDefinition) -> String {
  case vd {
    DefinitionAny -> "any"
    High -> "high"
    Standard -> "standard"
  }
}

fn video_dimension_to_string(vd: VideoDimension) -> String {
  case vd {
    DimensionAny -> "any"
    TwoD -> "2d"
    ThreeD -> "3d"
  }
}

fn video_duration_to_string(vd: VideoDuration) -> String {
  case vd {
    DurationAny -> "any"
    Long -> "long"
    Medium -> "medium"
    Short -> "short"
  }
}

fn video_embeddable_to_string(ve: VideoEmbeddable) -> String {
  case ve {
    EmbeddableAny -> "any"
    EmbeddableTrue -> "true"
  }
}

fn video_license_to_string(vl: VideoLicense) -> String {
  case vl {
    CreativeCommon -> "creativeCommon"
    YouTube -> "youtube"
  }
}

fn video_syndicated_to_string(vs: VideoSyndicated) -> String {
  case vs {
    SyndicatedAny -> "any"
    SyndicatedTrue -> "true"
  }
}

fn video_type_to_string(vt: VideoType) -> String {
  case vt {
    TypeAny -> "any"
    Episode -> "episode"
    Movie -> "movie"
  }
}
