import gleam/option.{type Option}

pub type CaptionSnippet {
  CaptionSnippet(
    video_id: Option(String),
    last_updated: Option(String),
    track_kind: Option(String),
    language: Option(String),
    name: Option(String),
    audio_track_type: Option(String),
    is_cc: Option(Bool),
    is_large: Option(Bool),
    is_easy_reader: Option(Bool),
    is_draft: Option(Bool),
    is_auto_synced: Option(Bool),
    status: Option(String),
    failure_reason: Option(String),
  )
}

pub type Caption {
  Caption(
    kind: Option(String),
    etag: Option(String),
    id: Option(String),
    snippet: Option(CaptionSnippet),
  )
}

pub type CaptionListResponse {
  CaptionListResponse(
    kind: Option(String),
    etag: Option(String),
    items: List(Caption),
  )
}
