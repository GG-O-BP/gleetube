import gleam/option.{type Option}
import gleetube/model/common.{type PageInfo, type ResourceId, type Thumbnails}

/// Activity content details — upload sub-type.
pub type ActivityContentDetailsUpload {
  ActivityContentDetailsUpload(video_id: Option(String))
}

/// Activity content details — like sub-type.
pub type ActivityContentDetailsLike {
  ActivityContentDetailsLike(resource_id: Option(ResourceId))
}

/// Activity content details — favorite sub-type.
pub type ActivityContentDetailsFavorite {
  ActivityContentDetailsFavorite(resource_id: Option(ResourceId))
}

/// Activity content details — comment sub-type.
pub type ActivityContentDetailsComment {
  ActivityContentDetailsComment(resource_id: Option(ResourceId))
}

/// Activity content details — subscription sub-type.
pub type ActivityContentDetailsSubscription {
  ActivityContentDetailsSubscription(resource_id: Option(ResourceId))
}

/// Activity content details — playlist item sub-type.
pub type ActivityContentDetailsPlaylistItem {
  ActivityContentDetailsPlaylistItem(
    resource_id: Option(ResourceId),
    playlist_id: Option(String),
    playlist_item_id: Option(String),
  )
}

/// Activity content details — recommendation sub-type.
pub type ActivityContentDetailsRecommendation {
  ActivityContentDetailsRecommendation(
    resource_id: Option(ResourceId),
    reason: Option(String),
    seed_resource_id: Option(ResourceId),
  )
}

/// Activity content details — bulletin sub-type.
pub type ActivityContentDetailsBulletin {
  ActivityContentDetailsBulletin(resource_id: Option(ResourceId))
}

/// Activity content details — social sub-type.
pub type ActivityContentDetailsSocial {
  ActivityContentDetailsSocial(
    type_: Option(String),
    resource_id: Option(ResourceId),
    author: Option(String),
    reference_url: Option(String),
    image_url: Option(String),
  )
}

/// Activity content details — channel item sub-type.
pub type ActivityContentDetailsChannelItem {
  ActivityContentDetailsChannelItem(resource_id: Option(ResourceId))
}

/// Activity snippet.
pub type ActivitySnippet {
  ActivitySnippet(
    published_at: Option(String),
    channel_id: Option(String),
    title: Option(String),
    description: Option(String),
    thumbnails: Option(Thumbnails),
    channel_title: Option(String),
    type_: Option(String),
    group_id: Option(String),
  )
}

/// Activity content details containing one of the sub-types.
pub type ActivityContentDetails {
  ActivityContentDetails(
    upload: Option(ActivityContentDetailsUpload),
    like: Option(ActivityContentDetailsLike),
    favorite: Option(ActivityContentDetailsFavorite),
    comment: Option(ActivityContentDetailsComment),
    subscription: Option(ActivityContentDetailsSubscription),
    playlist_item: Option(ActivityContentDetailsPlaylistItem),
    recommendation: Option(ActivityContentDetailsRecommendation),
    bulletin: Option(ActivityContentDetailsBulletin),
    social: Option(ActivityContentDetailsSocial),
    channel_item: Option(ActivityContentDetailsChannelItem),
  )
}

/// A YouTube activity resource.
pub type Activity {
  Activity(
    kind: Option(String),
    etag: Option(String),
    id: Option(String),
    snippet: Option(ActivitySnippet),
    content_details: Option(ActivityContentDetails),
  )
}

/// Response from activities.list API call.
pub type ActivityListResponse {
  ActivityListResponse(
    kind: Option(String),
    etag: Option(String),
    next_page_token: Option(String),
    prev_page_token: Option(String),
    page_info: Option(PageInfo),
    items: List(Activity),
  )
}
