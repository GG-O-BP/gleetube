import gleam/bit_array
import gleam/dynamic/decode
import gleam/http/response
import gleam/int
import gleam/json
import gleam/result
import gleam/string
import gleetube/client.{type Client}
import gleetube/error.{type GleeTubeError}
import gleetube/media.{type Media}

/// Result of a single upload chunk operation.
pub type UploadResult(a) {
  /// Upload is still in progress. Contains bytes uploaded so far.
  Progress(bytes_sent: Int, total: Int)
  /// Upload is complete. Contains the decoded API response.
  Done(result: a)
}

/// Initiate a resumable upload and return the resumable session URI.
pub fn init(
  client: Client,
  path: String,
  params: List(#(String, String)),
  metadata: json.Json,
  media: Media,
) -> Result(String, GleeTubeError) {
  client.post_upload_init(
    client,
    path,
    params,
    metadata,
    media.mimetype,
    media.size(media),
  )
}

/// Upload the next chunk to the resumable URI.
/// Returns Progress if more chunks remain, or Done with the decoded result.
pub fn next_chunk(
  client: Client,
  resumable_uri: String,
  media: Media,
  offset: Int,
  decoder: decode.Decoder(a),
) -> Result(UploadResult(a), GleeTubeError) {
  let total = media.size(media)
  let chunk = media.get_chunk(media, offset)
  let chunk_size = bit_array.byte_size(chunk)

  case chunk_size {
    0 -> Error(error.HttpError(message: "No data to upload"))
    _ -> {
      use resp <- result.try(client.put_chunk(
        client,
        resumable_uri,
        chunk,
        offset,
        total,
        media.mimetype,
      ))

      process_response(resp, offset, chunk_size, total, decoder)
    }
  }
}

/// Upload all chunks in a single call (convenience function).
/// Handles the full resumable upload flow: init -> loop chunks -> return result.
pub fn upload_all(
  client: Client,
  path: String,
  params: List(#(String, String)),
  metadata: json.Json,
  media: Media,
  decoder: decode.Decoder(a),
) -> Result(a, GleeTubeError) {
  use uri <- result.try(init(client, path, params, metadata, media))
  upload_loop(client, uri, media, 0, decoder)
}

fn upload_loop(
  client: Client,
  uri: String,
  media: Media,
  offset: Int,
  decoder: decode.Decoder(a),
) -> Result(a, GleeTubeError) {
  use upload_result <- result.try(next_chunk(
    client,
    uri,
    media,
    offset,
    decoder,
  ))
  case upload_result {
    Done(value) -> Ok(value)
    Progress(bytes_sent, _) ->
      upload_loop(client, uri, media, bytes_sent, decoder)
  }
}

fn process_response(
  resp: response.Response(String),
  offset: Int,
  chunk_size: Int,
  total: Int,
  decoder: decode.Decoder(a),
) -> Result(UploadResult(a), GleeTubeError) {
  case resp.status {
    200 | 201 -> {
      use decoded <- result.try(
        json.parse(resp.body, decoder)
        |> result.map_error(fn(_) {
          error.DecodeError(message: "Failed to decode upload response")
        }),
      )
      Ok(Done(decoded))
    }
    308 -> {
      let bytes_sent = case response.get_header(resp, "range") {
        Ok(range) -> parse_range_end(range)
        Error(_) -> offset + chunk_size
      }
      Ok(Progress(bytes_sent:, total:))
    }
    status -> Error(error.decode_api_error(status, resp.body))
  }
}

/// Parse the end value from a Range header like "bytes=0-12345".
fn parse_range_end(range: String) -> Int {
  case string.split(range, "-") {
    [_, end_str] ->
      case int.parse(end_str) {
        Ok(n) -> n + 1
        Error(_) -> 0
      }
    _ -> 0
  }
}
