import gleam/json
import gleetube/encoder/common_encoder as enc

/// Encode a subscription snippet for insert.
/// The resourceId specifies the channel to subscribe to.
pub fn encode_snippet(channel_id channel_id: String) -> json.Json {
  enc.fields([
    [
      #(
        "resourceId",
        json.object([
          #("kind", json.string("youtube#channel")),
          #("channelId", json.string(channel_id)),
        ]),
      ),
    ],
  ])
}

/// Build a complete subscription insert body.
pub fn encode_subscription(snippet snippet: json.Json) -> json.Json {
  json.object([#("snippet", snippet)])
}
