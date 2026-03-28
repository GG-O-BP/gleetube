import gleam/json
import gleam/option.{type Option}
import gleam/string
import gleetube/client.{type Client}
import gleetube/decoder/caption_decoder
import gleetube/error.{type GleeTubeError}
import gleetube/media.{type Media}
import gleetube/model/caption.{type Caption, type CaptionListResponse}
import gleetube/param
import gleetube/upload

/// List captions for a video.
pub fn list(
  client: Client,
  video_id video_id: String,
  caption_ids caption_ids: Option(List(String)),
  on_behalf_of_content_owner on_behalf_of_content_owner: Option(String),
) -> Result(CaptionListResponse, GleeTubeError) {
  let ids_param = case caption_ids {
    option.Some(ids) -> option.Some(string.join(ids, ","))
    option.None -> option.None
  }
  let params =
    []
    |> param.required("part", "snippet")
    |> param.required("videoId", video_id)
    |> param.optional_string("id", ids_param)
    |> param.optional_string(
      "onBehalfOfContentOwner",
      on_behalf_of_content_owner,
    )

  client.get(
    client,
    "captions",
    params,
    caption_decoder.caption_list_response_decoder(),
  )
}

/// Insert a new caption track.
pub fn insert(
  client: Client,
  body body: json.Json,
  on_behalf_of_content_owner on_behalf_of_content_owner: Option(String),
  sync sync: Option(Bool),
) -> Result(Caption, GleeTubeError) {
  let params =
    []
    |> param.required("part", "snippet")
    |> param.optional_string(
      "onBehalfOfContentOwner",
      on_behalf_of_content_owner,
    )
    |> param.optional_bool("sync", sync)

  client.post(
    client,
    "captions",
    params,
    body,
    caption_decoder.caption_decoder(),
  )
}

/// Update a caption track.
pub fn update(
  client: Client,
  body body: json.Json,
  on_behalf_of_content_owner on_behalf_of_content_owner: Option(String),
  sync sync: Option(Bool),
) -> Result(Caption, GleeTubeError) {
  let params =
    []
    |> param.required("part", "snippet")
    |> param.optional_string(
      "onBehalfOfContentOwner",
      on_behalf_of_content_owner,
    )
    |> param.optional_bool("sync", sync)

  client.put(
    client,
    "captions",
    params,
    body,
    caption_decoder.caption_decoder(),
  )
}

/// Insert a new caption track with media file using resumable upload.
pub fn insert_with_media(
  client: Client,
  body body: json.Json,
  media media: Media,
  on_behalf_of_content_owner on_behalf_of_content_owner: Option(String),
  sync sync: Option(Bool),
) -> Result(Caption, GleeTubeError) {
  let params =
    []
    |> param.required("part", "snippet")
    |> param.optional_string(
      "onBehalfOfContentOwner",
      on_behalf_of_content_owner,
    )
    |> param.optional_bool("sync", sync)

  upload.upload_all(
    client,
    "captions",
    params,
    body,
    media,
    caption_decoder.caption_decoder(),
  )
}

/// Update a caption track with new media file using resumable upload.
pub fn update_with_media(
  client: Client,
  body body: json.Json,
  media media: Media,
  on_behalf_of_content_owner on_behalf_of_content_owner: Option(String),
  sync sync: Option(Bool),
) -> Result(Caption, GleeTubeError) {
  let params =
    []
    |> param.required("part", "snippet")
    |> param.optional_string(
      "onBehalfOfContentOwner",
      on_behalf_of_content_owner,
    )
    |> param.optional_bool("sync", sync)

  upload.upload_all(
    client,
    "captions",
    params,
    body,
    media,
    caption_decoder.caption_decoder(),
  )
}

/// Download a caption track. Returns the raw caption content.
pub fn download(
  client: Client,
  caption_id caption_id: String,
  on_behalf_of_content_owner on_behalf_of_content_owner: Option(String),
  tfmt tfmt: Option(String),
  tlang tlang: Option(String),
) -> Result(String, GleeTubeError) {
  let params =
    []
    |> param.optional_string(
      "onBehalfOfContentOwner",
      on_behalf_of_content_owner,
    )
    |> param.optional_string("tfmt", tfmt)
    |> param.optional_string("tlang", tlang)

  client.get_raw(client, "captions/" <> caption_id, params)
}

/// Delete a caption track.
pub fn delete(
  client: Client,
  caption_id caption_id: String,
  on_behalf_of_content_owner on_behalf_of_content_owner: Option(String),
) -> Result(Nil, GleeTubeError) {
  let params =
    []
    |> param.required("id", caption_id)
    |> param.optional_string(
      "onBehalfOfContentOwner",
      on_behalf_of_content_owner,
    )

  client.delete(client, "captions", params)
}
