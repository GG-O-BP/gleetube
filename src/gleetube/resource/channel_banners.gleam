import gleam/dynamic/decode
import gleam/option.{type Option}
import gleetube/client.{type Client}
import gleetube/error.{type GleeTubeError}
import gleetube/param

/// Response from channelBanners.insert.
pub type ChannelBannerInsertResponse {
  ChannelBannerInsertResponse(
    kind: Option(String),
    etag: Option(String),
    url: Option(String),
  )
}

/// Insert (upload) a channel banner image.
pub fn insert(
  client: Client,
  image_data image_data: String,
  content_type content_type: String,
  on_behalf_of_content_owner on_behalf_of_content_owner: Option(String),
) -> Result(ChannelBannerInsertResponse, GleeTubeError) {
  let params =
    []
    |> param.optional_string(
      "onBehalfOfContentOwner",
      on_behalf_of_content_owner,
    )

  client.post_raw(
    client,
    "channelBanners/insert",
    params,
    image_data,
    content_type,
    channel_banner_response_decoder(),
  )
}

fn channel_banner_response_decoder() -> decode.Decoder(
  ChannelBannerInsertResponse,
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
  use url <- decode.optional_field(
    "url",
    option.None,
    decode.optional(decode.string),
  )
  decode.success(ChannelBannerInsertResponse(kind:, etag:, url:))
}
