import gleam/dynamic/decode
import gleam/option
import gleetube/model/common.{
  type Localized, type PageInfo, type Player, type ResourceId, type Thumbnail,
  type Thumbnails,
}

/// Decoder for a Thumbnail.
pub fn thumbnail_decoder() -> decode.Decoder(Thumbnail) {
  use url <- decode.field("url", decode.string)
  use width <- decode.optional_field(
    "width",
    option.None,
    decode.optional(decode.int),
  )
  use height <- decode.optional_field(
    "height",
    option.None,
    decode.optional(decode.int),
  )
  decode.success(common.Thumbnail(url:, width:, height:))
}

/// Decoder for a Thumbnails set.
pub fn thumbnails_decoder() -> decode.Decoder(Thumbnails) {
  use default <- decode.optional_field(
    "default",
    option.None,
    decode.optional(thumbnail_decoder()),
  )
  use medium <- decode.optional_field(
    "medium",
    option.None,
    decode.optional(thumbnail_decoder()),
  )
  use high <- decode.optional_field(
    "high",
    option.None,
    decode.optional(thumbnail_decoder()),
  )
  use standard <- decode.optional_field(
    "standard",
    option.None,
    decode.optional(thumbnail_decoder()),
  )
  use maxres <- decode.optional_field(
    "maxres",
    option.None,
    decode.optional(thumbnail_decoder()),
  )
  decode.success(common.Thumbnails(default:, medium:, high:, standard:, maxres:))
}

/// Decoder for Localized text.
pub fn localized_decoder() -> decode.Decoder(Localized) {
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
  decode.success(common.Localized(title:, description:))
}

/// Decoder for PageInfo.
pub fn page_info_decoder() -> decode.Decoder(PageInfo) {
  use total_results <- decode.field("totalResults", decode.int)
  use results_per_page <- decode.field("resultsPerPage", decode.int)
  decode.success(common.PageInfo(total_results:, results_per_page:))
}

/// Decoder for ResourceId.
pub fn resource_id_decoder() -> decode.Decoder(ResourceId) {
  use kind <- decode.optional_field(
    "kind",
    option.None,
    decode.optional(decode.string),
  )
  use video_id <- decode.optional_field(
    "videoId",
    option.None,
    decode.optional(decode.string),
  )
  use channel_id <- decode.optional_field(
    "channelId",
    option.None,
    decode.optional(decode.string),
  )
  use playlist_id <- decode.optional_field(
    "playlistId",
    option.None,
    decode.optional(decode.string),
  )
  decode.success(common.ResourceId(kind:, video_id:, channel_id:, playlist_id:))
}

/// Decoder for Player.
pub fn player_decoder() -> decode.Decoder(Player) {
  use embed_html <- decode.optional_field(
    "embedHtml",
    option.None,
    decode.optional(decode.string),
  )
  use embed_height <- decode.optional_field(
    "embedHeight",
    option.None,
    decode.optional(decode.int),
  )
  use embed_width <- decode.optional_field(
    "embedWidth",
    option.None,
    decode.optional(decode.int),
  )
  decode.success(common.Player(embed_html:, embed_height:, embed_width:))
}
