import gleam/json
import gleam/option.{type Option}
import gleetube/client.{type Client}
import gleetube/error.{type GleeTubeError}
import gleetube/param

/// Set a watermark image for a channel.
/// Uses the image data directly as the request body.
pub fn set(
  client: Client,
  channel_id channel_id: String,
  image_data image_data: String,
  content_type content_type: String,
  on_behalf_of_content_owner on_behalf_of_content_owner: Option(String),
) -> Result(Nil, GleeTubeError) {
  let params =
    []
    |> param.required("channelId", channel_id)
    |> param.optional_string(
      "onBehalfOfContentOwner",
      on_behalf_of_content_owner,
    )

  client.post_raw_no_content(
    client,
    "watermarks/set",
    params,
    image_data,
    content_type,
  )
}

/// Unset (remove) a watermark from a channel.
pub fn unset(
  client: Client,
  channel_id channel_id: String,
  on_behalf_of_content_owner on_behalf_of_content_owner: Option(String),
) -> Result(Nil, GleeTubeError) {
  let params =
    []
    |> param.required("channelId", channel_id)
    |> param.optional_string(
      "onBehalfOfContentOwner",
      on_behalf_of_content_owner,
    )

  client.post_no_content(client, "watermarks/unset", params, json.object([]))
}
