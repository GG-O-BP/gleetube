import gleam/option.{type Option}
import gleetube/client.{type Client}
import gleetube/decoder/common_decoder
import gleetube/error.{type GleeTubeError}
import gleetube/model/common.{type Thumbnails}
import gleetube/param

/// Set (upload) a custom thumbnail for a video.
/// The image_data should be the raw image content as a string.
pub fn set(
  client: Client,
  video_id video_id: String,
  image_data image_data: String,
  content_type content_type: String,
  on_behalf_of_content_owner on_behalf_of_content_owner: Option(String),
) -> Result(Thumbnails, GleeTubeError) {
  let params =
    []
    |> param.required("videoId", video_id)
    |> param.optional_string(
      "onBehalfOfContentOwner",
      on_behalf_of_content_owner,
    )

  client.post_raw(
    client,
    "thumbnails/set",
    params,
    image_data,
    content_type,
    common_decoder.thumbnails_decoder(),
  )
}
