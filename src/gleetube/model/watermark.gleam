import gleam/option.{type Option}

pub type WatermarkTiming {
  WatermarkTiming(
    type_: Option(String),
    offset_ms: Option(String),
    duration_ms: Option(String),
  )
}

pub type WatermarkPosition {
  WatermarkPosition(type_: Option(String), corner_position: Option(String))
}

pub type Watermark {
  Watermark(
    target_channel_id: Option(String),
    timing: Option(WatermarkTiming),
    position: Option(WatermarkPosition),
  )
}
