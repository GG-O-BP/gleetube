import gleam/option.{type Option}
import gleetube/model/common.{type PageInfo}

pub type ChannelSectionSnippet {
  ChannelSectionSnippet(
    type_: Option(String),
    channel_id: Option(String),
    title: Option(String),
    position: Option(Int),
  )
}

pub type ChannelSectionContentDetails {
  ChannelSectionContentDetails(
    playlists: Option(List(String)),
    channels: Option(List(String)),
  )
}

pub type ChannelSection {
  ChannelSection(
    kind: Option(String),
    etag: Option(String),
    id: Option(String),
    snippet: Option(ChannelSectionSnippet),
    content_details: Option(ChannelSectionContentDetails),
  )
}

pub type ChannelSectionListResponse {
  ChannelSectionListResponse(
    kind: Option(String),
    etag: Option(String),
    page_info: Option(PageInfo),
    items: List(ChannelSection),
  )
}
