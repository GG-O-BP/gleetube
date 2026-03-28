import gleam/bit_array
import gleam/int

/// Default chunk size for resumable uploads (20 MB).
pub const default_chunk_size = 20_971_520

/// Media data for upload operations.
pub type Media {
  Media(data: BitArray, mimetype: String, chunk_size: Int)
}

/// Create a new Media from raw binary data and MIME type.
pub fn new(data: BitArray, mimetype: String) -> Media {
  Media(data:, mimetype:, chunk_size: default_chunk_size)
}

/// Create a Media from a UTF-8 string (useful for caption files).
pub fn from_string(data: String, mimetype: String) -> Media {
  Media(
    data: bit_array.from_string(data),
    mimetype:,
    chunk_size: default_chunk_size,
  )
}

/// Set a custom chunk size for resumable uploads.
pub fn with_chunk_size(media: Media, chunk_size: Int) -> Media {
  Media(..media, chunk_size:)
}

/// Get the total size of the media data in bytes.
pub fn size(media: Media) -> Int {
  bit_array.byte_size(media.data)
}

/// Extract a chunk of data starting at the given byte offset.
/// Returns the chunk and its actual size (may be smaller than chunk_size at end of data).
pub fn get_chunk(media: Media, offset: Int) -> BitArray {
  let total = size(media)
  let remaining = int.max(total - offset, 0)
  let length = int.min(media.chunk_size, remaining)
  bit_array.slice(media.data, offset, length)
  |> unwrap_or_empty()
}

fn unwrap_or_empty(result: Result(BitArray, Nil)) -> BitArray {
  case result {
    Ok(data) -> data
    Error(_) -> <<>>
  }
}

/// Progress of a media upload.
pub type MediaUploadProgress {
  MediaUploadProgress(bytes_sent: Int, total_size: Int)
}

/// Get the upload progress as a float between 0.0 and 1.0.
pub fn progress(p: MediaUploadProgress) -> Float {
  case p.total_size {
    0 -> 0.0
    total -> int.to_float(p.bytes_sent) /. int.to_float(total)
  }
}
