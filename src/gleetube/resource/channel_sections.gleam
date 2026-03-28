import gleam/json
import gleam/option.{type Option}
import gleam/string
import gleetube/client.{type Client}
import gleetube/decoder/channel_section_decoder
import gleetube/error.{type GleeTubeError}
import gleetube/model/channel_section.{
  type ChannelSection, type ChannelSectionListResponse,
}
import gleetube/param

pub type ChannelSectionPart {
  ContentDetails
  Id
  Snippet
}

pub type ChannelSectionFilter {
  ByChannelId(channel_id: String)
  ById(ids: List(String))
  Mine
}

pub fn list(
  client: Client,
  parts parts: List(ChannelSectionPart),
  filter filter: ChannelSectionFilter,
  hl hl: Option(String),
  on_behalf_of_content_owner on_behalf_of_content_owner: Option(String),
) -> Result(ChannelSectionListResponse, GleeTubeError) {
  let params =
    []
    |> param.required("part", parts |> map_parts([]) |> string.join(","))
    |> apply_filter(filter)
    |> param.optional_string("hl", hl)
    |> param.optional_string(
      "onBehalfOfContentOwner",
      on_behalf_of_content_owner,
    )

  client.get(
    client,
    "channelSections",
    params,
    channel_section_decoder.channel_section_list_response_decoder(),
  )
}

pub fn insert(
  client: Client,
  parts parts: List(ChannelSectionPart),
  body body: json.Json,
  on_behalf_of_content_owner on_behalf_of_content_owner: Option(String),
  on_behalf_of_content_owner_channel on_behalf_of_content_owner_channel: Option(
    String,
  ),
) -> Result(ChannelSection, GleeTubeError) {
  let params =
    []
    |> param.required("part", parts |> map_parts([]) |> string.join(","))
    |> param.optional_string(
      "onBehalfOfContentOwner",
      on_behalf_of_content_owner,
    )
    |> param.optional_string(
      "onBehalfOfContentOwnerChannel",
      on_behalf_of_content_owner_channel,
    )

  client.post(
    client,
    "channelSections",
    params,
    body,
    channel_section_decoder.channel_section_decoder(),
  )
}

pub fn update(
  client: Client,
  parts parts: List(ChannelSectionPart),
  body body: json.Json,
  on_behalf_of_content_owner on_behalf_of_content_owner: Option(String),
) -> Result(ChannelSection, GleeTubeError) {
  let params =
    []
    |> param.required("part", parts |> map_parts([]) |> string.join(","))
    |> param.optional_string(
      "onBehalfOfContentOwner",
      on_behalf_of_content_owner,
    )

  client.put(
    client,
    "channelSections",
    params,
    body,
    channel_section_decoder.channel_section_decoder(),
  )
}

pub fn delete(
  client: Client,
  section_id section_id: String,
  on_behalf_of_content_owner on_behalf_of_content_owner: Option(String),
) -> Result(Nil, GleeTubeError) {
  let params =
    []
    |> param.required("id", section_id)
    |> param.optional_string(
      "onBehalfOfContentOwner",
      on_behalf_of_content_owner,
    )

  client.delete(client, "channelSections", params)
}

fn map_parts(parts: List(ChannelSectionPart), acc: List(String)) -> List(String) {
  case parts {
    [] -> acc
    [f, ..r] -> map_parts(r, [part_to_string(f), ..acc])
  }
}

fn part_to_string(p: ChannelSectionPart) -> String {
  case p {
    ContentDetails -> "contentDetails"
    Id -> "id"
    Snippet -> "snippet"
  }
}

fn apply_filter(
  params: List(#(String, String)),
  f: ChannelSectionFilter,
) -> List(#(String, String)) {
  case f {
    ByChannelId(id) -> param.required(params, "channelId", id)
    ById(ids) -> param.required(params, "id", string.join(ids, ","))
    Mine -> param.required(params, "mine", "true")
  }
}
